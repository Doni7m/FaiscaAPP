import type { Session } from '@supabase/supabase-js'
import { useSyncExternalStore } from 'react'
import { topics } from './data'
import { readLocal, restoreAccount, subscribeLocal, type LocalState } from './local'
import { supabase } from './supabase'

/** undefined while Supabase is still reading the session (e.g. finishing the Google redirect). */
let session: Session | null | undefined = supabase ? undefined : null
const listeners = new Set<() => void>()
const notify = () => listeners.forEach(listener => listener())

export function useSession() {
  return useSyncExternalStore(
    listener => { listeners.add(listener); return () => { listeners.delete(listener) } },
    () => session,
  )
}

let syncedUser: string | null = null

/** Resolves once the session is known, so the first screen is already the right one. */
export async function initAccount() {
  if (!supabase) return
  supabase.auth.onAuthStateChange((_event, next) => {
    session = next
    notify()
    // Supabase recommends not awaiting other calls inside this callback.
    if (next && syncedUser !== next.user.id) window.setTimeout(() => void onSignedIn(next), 0)
    if (!next) syncedUser = null
  })
  const { data } = await supabase.auth.getSession()
  session = data.session
  notify()
}

async function onSignedIn(current: Session) {
  if (!supabase) return
  syncedUser = current.user.id
  try {
    const { data: profile, error } = await supabase.rpc('register_visit')
    if (error) throw error
    const local = readLocal()
    if (profile?.onboarding_done && !local.onboardingDone) {
      // Signed in on a new device: bring back the choices made elsewhere.
      const { data: weights } = await supabase.from('user_topic_weights').select('topic_slug, selected, weight')
      restoreAccount({
        theme: profile.theme,
        dailyGoal: profile.daily_goal,
        interests: (weights ?? []).filter(row => row.selected).map(row => row.topic_slug as string),
        weights: Object.fromEntries((weights ?? []).map(row => [row.topic_slug as string, Number(row.weight)])),
      })
    } else {
      await pushPreferences(readLocal())
    }
  } catch (error) {
    console.warn('[faisca] não foi possível sincronizar a conta', error)
  }
}

async function pushPreferences(state: LocalState) {
  const user = session?.user
  if (!supabase || !user) return
  await supabase.from('profiles').update({
    theme: state.theme,
    daily_goal: state.dailyGoal,
    onboarding_done: state.onboardingDone,
    updated_at: new Date().toISOString(),
  }).eq('id', user.id)
  if (!state.onboardingDone) return
  const rows = topics.map(({ slug }) => ({
    user_id: user.id,
    topic_slug: slug,
    selected: state.interests.includes(slug),
    weight: state.weights[slug] ?? 0,
  }))
  await supabase.from('user_topic_weights').upsert(rows)
}

// Keep the account in step with local changes (onboarding, themes, goal), at most every few seconds.
let pending: number | undefined
let lastPushed = ''
subscribeLocal(() => {
  if (!session) return
  const { theme, dailyGoal, onboardingDone, interests } = readLocal()
  const key = JSON.stringify([theme, dailyGoal, onboardingDone, interests])
  if (key === lastPushed) return
  window.clearTimeout(pending)
  pending = window.setTimeout(() => {
    lastPushed = key
    void pushPreferences(readLocal()).catch(error => console.warn('[faisca] falha ao salvar preferências', error))
  }, 2000)
})
