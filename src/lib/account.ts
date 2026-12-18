import type { Session } from '@supabase/supabase-js'
import { useSyncExternalStore } from 'react'
import { catalogSource, ideaById } from './data'
import { acknowledgePreferences, activateLocalAccount, readLocal, restoreAccount, restoreSeen, subscribeLocal } from './local'
import { isTraitScores, type GenderIdentity, type SexAtBirth } from './personality'
import { supabase } from './supabase'

interface AccountState {
  session: Session | null
  status: 'loading' | 'ready' | 'unavailable'
  syncError: boolean
}

interface AccountConnection {
  userId: string
  timer?: number
  saving: boolean
  historyTimer?: number
  syncingHistory: boolean
  refreshHistory: boolean
  remoteSeen: Set<string> | null
}

interface RemoteProfile {
  id: string
  theme: 'dark' | 'light'
  daily_goal: 3 | 5 | 10
  onboarding_done: boolean
  personality_version: number | null
  personality_scores: unknown
  gender_identity: GenderIdentity | null
  sex_at_birth: SexAtBirth | null
}

let account: AccountState = { session: null, status: supabase ? 'loading' : 'ready', syncError: false }
let connection: AccountConnection | null = null
const listeners = new Set<() => void>()

function setAccount(update: Partial<AccountState>) {
  account = { ...account, ...update }
  listeners.forEach(listener => listener())
}

export function useAccount() {
  return useSyncExternalStore(
    listener => { listeners.add(listener); return () => { listeners.delete(listener) } },
    () => account,
  )
}

export async function initAccount() {
  if (!supabase) return
  supabase.auth.onAuthStateChange((_event, session) => acceptSession(session))
  const { data } = await supabase.auth.getSession()
  acceptSession(data.session)
}

function acceptSession(session: Session | null) {
  if (session && connection?.userId === session.user.id) {
    if (session !== account.session) setAccount({ session })
    return
  }
  window.clearTimeout(connection?.timer)
  window.clearTimeout(connection?.historyTimer)
  const next: AccountConnection | null = session ? {
    userId: session.user.id, saving: false, syncingHistory: false, refreshHistory: false, remoteSeen: null,
  } : null
  connection = next
  setAccount({ session, status: next ? 'loading' : 'ready', syncError: false })
  activateLocalAccount(next?.userId ?? null)
  // Defer API calls until Supabase has released its auth lock.
  if (next) window.setTimeout(() => void hydrate(next), 0)
}

async function hydrate(current: AccountConnection) {
  if (!supabase || connection !== current) return
  try {
    const signal = AbortSignal.timeout(6000)
    const [visit, topics] = await Promise.all([
      supabase.rpc('register_visit').abortSignal(signal).single().overrideTypes<RemoteProfile, { merge: false }>(),
      supabase.from('user_topic_weights').select('topic_slug').eq('user_id', current.userId).eq('selected', true).abortSignal(signal),
      refreshSeen(current, signal).catch(() => undefined),
    ])
    if (connection !== current) return
    const profile = visit.data
    if (visit.error || topics.error || profile?.id !== current.userId) throw new Error('Perfil indisponível')
    restoreAccount({
      theme: profile.theme,
      dailyGoal: profile.daily_goal,
      onboardingDone: profile.onboarding_done,
      interests: topics.data.map(row => row.topic_slug),
      personalization: profile.personality_version ? {
        version: profile.personality_version,
        scores: isTraitScores(profile.personality_scores) ? profile.personality_scores : null,
        gender: profile.gender_identity,
        sex: profile.sex_at_birth,
      } : null,
    })
    setAccount({ status: 'ready' })
    scheduleSave()
    scheduleHistory()
  } catch {
    if (connection !== current) return
    setAccount({ status: readLocal().accountLoaded ? 'ready' : 'unavailable' })
    scheduleSave()
    scheduleHistory()
  }
}

async function save(current: AccountConnection) {
  if (!supabase || connection !== current || current.saving) return
  const { pending, theme, dailyGoal, interests, personalization } = readLocal()
  if (!Object.keys(pending).length) return
  current.saving = true
  let success = false
  try {
    const { error } = await supabase.rpc('save_feed_preferences', {
      p_user_id: current.userId,
      p_settings: pending.settings ? { theme, dailyGoal } : null,
      p_topics: pending.topics ? interests : null,
      p_personalization: pending.personalization ? personalization : null,
    }).abortSignal(AbortSignal.timeout(6000))
    if (error) throw error
    if (connection !== current) return
    acknowledgePreferences(pending)
    setAccount({ syncError: false })
    success = true
  } catch {
    if (connection === current) setAccount({ syncError: true })
  } finally {
    current.saving = false
    if (connection === current && (success || pending !== readLocal().pending)) scheduleSave()
  }
}

function scheduleSave() {
  const current = connection
  if (!current || current.saving || account.status !== 'ready' || !Object.keys(readLocal().pending).length) return
  window.clearTimeout(current.timer)
  current.timer = window.setTimeout(() => void save(current), 300)
}

async function refreshSeen(current: AccountConnection, signal: AbortSignal) {
  if (!supabase || connection !== current) return
  const pageSize = 500
  const seen = new Set<string>()
  for (let offset = 0; connection === current; offset += pageSize) {
    const { data, error } = await supabase.from('idea_views').select('idea_id').eq('user_id', current.userId)
      .order('id').range(offset, offset + pageSize - 1).abortSignal(signal)
    if (error) throw error
    for (const row of data) seen.add(row.idea_id)
    if (data.length < pageSize) break
  }
  if (connection !== current) return
  current.remoteSeen = seen
  restoreSeen(seen)
}

async function syncHistory(current: AccountConnection) {
  if (!supabase || connection !== current || current.syncingHistory || !navigator.onLine) return
  current.syncingHistory = true
  let success = false
  let synced = readLocal().seen
  try {
    if (current.refreshHistory || !current.remoteSeen) {
      current.refreshHistory = false
      await refreshSeen(current, AbortSignal.timeout(6000))
    }
    const remote = current.remoteSeen
    if (connection !== current || !remote) return

    synced = readLocal().seen
    // O catálogo ao vivo evita enviar IDs antigos que já saíram do banco.
    const missing = synced.filter(id => !remote.has(id) && (catalogSource !== 'supabase' || ideaById.has(id)))
    for (let offset = 0; offset < missing.length && connection === current; offset += 100) {
      let batch = missing.slice(offset, offset + 100)
      if (catalogSource !== 'supabase') {
        const { data, error } = await supabase.from('ideas').select('id').in('id', batch)
          .abortSignal(AbortSignal.timeout(6000))
        if (error) throw error
        if (connection !== current) return
        batch = data.map(row => row.id)
      }
      if (!batch.length) continue
      const { error } = await supabase.from('idea_views')
        .insert(batch.map(idea_id => ({ user_id: current.userId, idea_id })))
        .abortSignal(AbortSignal.timeout(6000))
      if (error) throw error
      for (const id of batch) remote.add(id)
    }
    success = true
  } catch {
    // Releia o banco depois de uma falha, inclusive se a escrita tiver sido concluída.
    current.remoteSeen = null
  } finally {
    current.syncingHistory = false
    if (connection === current && (current.refreshHistory || (success && synced !== readLocal().seen))) scheduleHistory()
  }
}

function scheduleHistory(refresh = false) {
  const current = connection
  if (!current || account.status !== 'ready' || !navigator.onLine) return
  if (refresh) current.refreshHistory = true
  if (current.syncingHistory) return
  window.clearTimeout(current.historyTimer)
  current.historyTimer = window.setTimeout(() => void syncHistory(current), 300)
}

export function retryAccount() {
  if (connection && account.status === 'unavailable') {
    setAccount({ status: 'loading' })
    void hydrate(connection)
    return
  }
  scheduleSave()
  scheduleHistory(true)
}

let pending = readLocal().pending
let seen = readLocal().seen
subscribeLocal(() => {
  const state = readLocal()
  if (pending !== state.pending) {
    pending = state.pending
    scheduleSave()
  }
  if (seen !== state.seen) {
    seen = state.seen
    scheduleHistory()
  }
})
window.addEventListener('online', retryAccount)
document.addEventListener('visibilitychange', () => {
  if (!document.hidden) scheduleHistory(true)
})
