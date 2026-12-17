import type { Session } from '@supabase/supabase-js'
import { useSyncExternalStore } from 'react'
import { acknowledgePreferences, activateLocalAccount, readLocal, restoreAccount, subscribeLocal } from './local'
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
  const next = session ? { userId: session.user.id, saving: false } : null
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
  } catch {
    if (connection !== current) return
    setAccount({ status: readLocal().accountLoaded ? 'ready' : 'unavailable' })
    scheduleSave()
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

export function retryAccount() {
  if (connection && account.status === 'unavailable') {
    setAccount({ status: 'loading' })
    void hydrate(connection)
    return
  }
  scheduleSave()
}

let pending = readLocal().pending
subscribeLocal(() => {
  if (pending === readLocal().pending) return
  pending = readLocal().pending
  scheduleSave()
})
window.addEventListener('online', retryAccount)
