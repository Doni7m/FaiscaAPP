import { useSyncExternalStore } from 'react'
import { ideaById, topics, type Idea } from './data'

const storageKey = 'faisca:local:v1'
const listeners = new Set<() => void>()

type Goal = 3 | 5 | 10
type Theme = 'dark' | 'light'
type Interaction = 'view' | 'like' | 'unlike' | 'save' | 'unsave' | 'share' | 'thread_open'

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
  weights: Record<string, number>
  saved: string[]
  liked: string[]
  recent: string[]
  views: View[]
}

function initialState(): LocalState {
  return {
    onboardingDone: false,
    theme: 'dark',
    dailyGoal: 5,
    interests: [],
    weights: {},
    saved: [],
    liked: [],
    recent: [],
    views: [],
  }
}

function loadLocal(): LocalState {
  try {
    const stored = localStorage.getItem(storageKey)
    if (stored) return { ...initialState(), ...JSON.parse(stored) }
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

export function subscribeLocal(listener: () => void) {
  listeners.add(listener)
  return () => { listeners.delete(listener) }
}

export function useLocal() {
  return useSyncExternalStore(subscribeLocal, readLocal)
}

function writeLocal(next: LocalState) {
  local = next
  try {
    localStorage.setItem(storageKey, JSON.stringify(next))
  } catch {
    // Reading and interactions remain available in memory.
  }
  notifyLocal()
}

export function resetLocal() {
  closeSession()
  writeLocal(initialState())
}

export function finishOnboarding(choices: Record<string, boolean>) {
  const weights = Object.fromEntries(Object.entries(choices).map(([slug, choice]) => [slug, choice ? 3 : -3]))
  writeLocal({
    ...local,
    onboardingDone: true,
    interests: topics.map(topic => topic.slug).filter(slug => choices[slug]),
    weights,
  })
}

/** Brings back the choices saved in the account (sign-in on a new device). */
export function restoreAccount(saved: Pick<LocalState, 'theme' | 'dailyGoal' | 'interests' | 'weights'>) {
  writeLocal({ ...local, ...saved, weights: { ...local.weights, ...saved.weights }, onboardingDone: true })
}

export function setPreferences(preferences: Partial<Pick<LocalState, 'theme' | 'dailyGoal' | 'interests'>>) {
  const weights = { ...local.weights }
  if (preferences.interests) {
    for (const { slug } of topics) {
      const wasSelected = local.interests.includes(slug)
      const isSelected = preferences.interests.includes(slug)
      if (isSelected !== wasSelected) weights[slug] = isSelected ? 3 : -3
    }
  }
  writeLocal({ ...local, ...preferences, weights })
}

const points: Partial<Record<Interaction, number>> = {
  like: 3,
  unlike: -3,
  save: 4,
  unsave: -4,
  share: 4,
  thread_open: 2,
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

  const score = type === 'view' ? readScore(dwellMs) : points[type] ?? 0
  if (score) {
    next.weights = { ...local.weights }
    for (const slug of idea.topics) next.weights[slug] = (local.weights[slug] ?? 0) + score
  }
  writeLocal(next)
}

function readScore(dwellMs: number) {
  if (dwellMs >= 6000) return 1
  if (dwellMs <= 1500) return -1
  return 0
}

export function getSaved(state: LocalState) {
  return state.saved.flatMap(id => ideaById.get(id) ?? [])
}

export function rememberIdea(idea: Idea) {
  if (local.recent[0] === idea.id) return
  writeLocal({ ...local, recent: [idea.id, ...local.recent.filter(id => id !== idea.id)].slice(0, 30) })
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
