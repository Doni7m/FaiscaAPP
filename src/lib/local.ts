import { useSyncExternalStore } from 'react'
import { ideaById, topics, type Idea } from './data'
import type { Personalization } from './personality'

const guestKey = 'faisca:local:v1'
let storageKey = guestKey
const listeners = new Set<() => void>()

type Goal = 3 | 5 | 10
type Theme = 'dark' | 'light'
type Interaction = 'view' | 'like' | 'unlike' | 'save' | 'unsave' | 'share' | 'deepen'
type PreferenceGroup = 'settings' | 'topics' | 'personalization'
type PendingChanges = Partial<Record<PreferenceGroup, string>>

interface View {
  ideaId: string
  date: string
  dwellMs: number
}

export interface LocalState {
  onboardingDone: boolean
  theme: Theme
  dailyGoal: Goal
  interests: string[]
  personalization: Personalization | null
  accountLoaded: boolean
  pending: PendingChanges
  saved: string[]
  liked: string[]
  recent: string[]
  seen: string[]
  views: View[]
  engagements: { ideaId: string; date: string; type: 'share' | 'deepen' }[]
}

function initialState(): LocalState {
  return {
    onboardingDone: false,
    theme: 'dark',
    dailyGoal: 5,
    interests: [],
    personalization: null,
    accountLoaded: false,
    pending: {},
    saved: [],
    liked: [],
    recent: [],
    seen: [],
    views: [],
    engagements: [],
  }
}

function loadLocal(): LocalState {
  try {
    const stored = localStorage.getItem(storageKey)
    if (stored) {
      const state: LocalState = { ...initialState(), ...JSON.parse(stored) }
      state.seen = [...new Set([...state.seen, ...state.recent, ...state.views.map(view => view.ideaId)])]
      return state
    }
  } catch {
    // The app can still run for this visit if browser storage is unavailable.
  }
  return initialState()
}

let local = loadLocal()

function notifyLocal() {
  listeners.forEach(listener => listener())
}

window.addEventListener('storage', event => {
  if (event.key !== storageKey && event.key !== null) return
  local = loadLocal()
  notifyLocal()
})

export function readLocal() {
  return local
}

export function readLocalScope() {
  return storageKey
}

export function activateLocalAccount(userId: string | null) {
  const key = userId ? `${guestKey}:account:${userId}` : guestKey
  if (key === storageKey) return
  closeSession()
  storageKey = key
  local = loadLocal()
  notifyLocal()
}

export function subscribeLocal(listener: () => void) {
  listeners.add(listener)
  return () => { listeners.delete(listener) }
}

export function useLocal() {
  return useSyncExternalStore(subscribeLocal, readLocal)
}

function writeLocal(next: LocalState, reset = false) {
  try {
    // Outras abas podem ter gravado cards vistos antes de recebermos o evento storage.
    const stored = reset ? null : localStorage.getItem(storageKey)
    if (stored) {
      const { seen } = JSON.parse(stored) as Partial<LocalState>
      if (Array.isArray(seen)) {
        const merged = [...new Set([...next.seen, ...seen])]
        if (merged.length !== next.seen.length) next = { ...next, seen: merged }
      }
    }
    localStorage.setItem(storageKey, JSON.stringify(next))
  } catch {
    // Reading and interactions remain available in memory.
  }
  local = next
  notifyLocal()
}

export function resetLocal(userId?: string) {
  const key = userId ? `${guestKey}:account:${userId}` : guestKey
  if (key !== storageKey) {
    localStorage.removeItem(key)
    return
  }
  closeSession()
  writeLocal(initialState(), true)
}

export function finishOnboarding(choices: Record<string, boolean>) {
  changePreferences({
    onboardingDone: true,
    interests: topics.map(topic => topic.slug).filter(slug => choices[slug]),
  }, 'topics')
}

export function setPersonalization(personalization: Personalization) {
  changePreferences({ personalization }, 'personalization')
}

export function restoreAccount(saved: Pick<LocalState, 'theme' | 'dailyGoal' | 'interests' | 'onboardingDone' | 'personalization'>) {
  const { settings, topics, personalization } = local.pending
  writeLocal({
    ...local,
    ...(settings ? {} : { theme: saved.theme, dailyGoal: saved.dailyGoal }),
    ...(topics ? {} : { interests: saved.interests, onboardingDone: saved.onboardingDone }),
    ...(personalization ? {} : { personalization: saved.personalization }),
    accountLoaded: true,
  })
}

export function acknowledgePreferences(sent: PendingChanges) {
  const pending = { ...local.pending }
  for (const group of Object.keys(sent) as PreferenceGroup[]) {
    if (sent[group] === pending[group]) delete pending[group]
  }
  writeLocal({ ...local, pending })
}

function changePreferences(update: Partial<LocalState>, group: PreferenceGroup) {
  const pending = storageKey === guestKey
    ? local.pending
    : { ...local.pending, [group]: crypto.getRandomValues(new Uint32Array(4)).join('-') }
  writeLocal({ ...local, ...update, pending })
}

export function setPreferences(preferences: { interests: string[] } | Partial<Pick<LocalState, 'theme' | 'dailyGoal'>>) {
  changePreferences(preferences, 'interests' in preferences ? 'topics' : 'settings')
}

export function track(idea: Idea, type: Interaction, dwellMs = 0) {
  const next = { ...local }
  if (type === 'view') {
    next.recent = [idea.id, ...local.recent.filter(id => id !== idea.id)].slice(0, 30)
    next.views = [...local.views.slice(-999), { ideaId: idea.id, date: dayKey(new Date()), dwellMs }]
    session?.ideas.add(idea.id)
  }
  if (type === 'like') {
    if (local.liked.includes(idea.id)) return
    next.liked = [idea.id, ...local.liked]
  }
  if (type === 'unlike') {
    if (!local.liked.includes(idea.id)) return
    next.liked = local.liked.filter(id => id !== idea.id)
  }
  if (type === 'save') {
    if (local.saved.includes(idea.id)) return
    next.saved = [idea.id, ...local.saved]
    session?.saved.add(idea.id)
  }
  if (type === 'unsave') {
    if (!local.saved.includes(idea.id)) return
    next.saved = local.saved.filter(id => id !== idea.id)
    session?.saved.delete(idea.id)
  }

  if (type === 'share' || type === 'deepen') {
    const previous = local.engagements.filter(item => item.ideaId !== idea.id || item.type !== type)
    next.engagements = [...previous.slice(-99), { ideaId: idea.id, type, date: dayKey(new Date()) }]
  }
  writeLocal(next)
}

export function getSaved(state: LocalState) {
  return state.saved.flatMap(id => ideaById.get(id) ?? [])
}

export function rememberIdea(idea: Idea) {
  const seen = local.seen.includes(idea.id) ? local.seen : [...local.seen, idea.id]
  if (local.recent[0] === idea.id && seen === local.seen) return
  writeLocal({ ...local, seen, recent: [idea.id, ...local.recent.filter(id => id !== idea.id)].slice(0, 30) })
}

export function restoreSeen(ids: Iterable<string>) {
  const seen = [...new Set([...local.seen, ...ids])]
  if (seen.length !== local.seen.length) writeLocal({ ...local, seen })
}

function dayKey(date: Date) {
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')
  return `${date.getFullYear()}-${month}-${day}`
}

export function getWeek(state: LocalState) {
  const qualified = new Map<string, Set<string>>()
  for (const view of state.views) {
    if (view.dwellMs < 3000) continue
    const ideas = qualified.get(view.date) ?? new Set<string>()
    ideas.add(view.ideaId)
    qualified.set(view.date, ideas)
  }
  const count = (date: Date) => qualified.get(dayKey(date))?.size ?? 0
  const now = new Date()
  const start = new Date(now.getFullYear(), now.getMonth(), now.getDate() - (now.getDay() + 6) % 7)
  const todayIndex = (now.getDay() + 6) % 7
  const days = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'].map((label, index) => {
    const date = new Date(start.getFullYear(), start.getMonth(), start.getDate() + index)
    const today = index === todayIndex
    const status: 'done' | 'today' | 'past' | 'future' = count(date) >= state.dailyGoal
      ? 'done'
      : today ? 'today' : index < todayIndex ? 'past' : 'future'
    return { key: dayKey(date), label, status, today }
  })

  const previous = new Date(now)
  if (count(previous) < state.dailyGoal) previous.setDate(previous.getDate() - 1)
  let streak = 0
  while (count(previous) >= state.dailyGoal) {
    streak++
    previous.setDate(previous.getDate() - 1)
  }
  return { streak, todayCount: count(now), days }
}

export interface SessionSummary {
  ideas: number
  minutes: number
  saved: number
}

interface Session {
  activeSince: number | null
  elapsed: number
  lastActive: number
  ideas: Set<string>
  saved: Set<string>
}

const idleMs = 5 * 60 * 1000
let session: Session | undefined

export function startSession() {
  const now = Date.now()
  if (!session || now - session.lastActive >= idleMs) {
    session = { activeSince: now, elapsed: 0, lastActive: now, ideas: new Set(), saved: new Set() }
  } else if (session.activeSince === null) {
    session.activeSince = now
  }
}

export function touchSession() {
  startSession()
  if (session) session.lastActive = Date.now()
}

export function readSession(): SessionSummary {
  if (!session) return { ideas: 0, minutes: 0, saved: 0 }
  return {
    ideas: session.ideas.size,
    minutes: (session.elapsed + foregroundTime(session)) / 60000,
    saved: session.saved.size,
  }
}

function foregroundTime(current: Session) {
  if (current.activeSince === null) return 0
  return Math.max(0, Math.min(Date.now(), current.lastActive + idleMs) - current.activeSince)
}

export function pauseSessionClock() {
  if (!session) return
  session.elapsed += foregroundTime(session)
  session.activeSince = null
}

export function closeSession() {
  const summary = readSession()
  session = undefined
  return summary
}
