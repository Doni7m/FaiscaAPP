import seedUrl from '../../supabase/seed/ideas.seed.json?url&no-inline'
import { supabase } from './supabase'

export const topics = [
  { slug: 'filosofia', name: 'Filosofia' },
  { slug: 'estoicismo', name: 'Estoicismo' },
  { slug: 'psicologia', name: 'Psicologia' },
  { slug: 'historia', name: 'História' },
  { slug: 'ciencia', name: 'Ciência' },
  { slug: 'mecanica', name: 'Mecânica' },
  { slug: 'carros-e-motores', name: 'Carros e motores' },
  { slug: 'dinheiro', name: 'Dinheiro' },
  { slug: 'negocios', name: 'Negócios' },
  { slug: 'comunicacao', name: 'Comunicação' },
  { slug: 'habitos', name: 'Hábitos' },
  { slug: 'fe-e-espiritualidade', name: 'Fé e espiritualidade' },
  { slug: 'saude-do-corpo', name: 'Saúde do corpo' },
  { slug: 'natureza', name: 'Natureza' },
  { slug: 'tecnologia', name: 'Tecnologia' },
  { slug: 'arte', name: 'Arte' },
  { slug: 'linguas', name: 'Línguas' },
  { slug: 'curiosidades-do-dia-a-dia', name: 'Curiosidades do dia a dia' },
]

/** A free image (public domain or open licence) from Wikimedia Commons. */
export interface IdeaImage {
  url: string
  /** Describes the picture; also shown as its caption. */
  alt: string
  /** Author or holder, as the licence asks to credit. */
  credit: string
  license: string
  /** The file's page on Wikimedia Commons. */
  page: string
  width?: number
  height?: number
}

export interface Idea {
  id: string
  source: {
    kind: string
    title: string
    author?: string | null
    url?: string | null
    public_domain: boolean
  }
  card_type: string
  /** The idea in one line. */
  title: string
  /** Short summary that already teaches something. */
  body: string
  /** What to do with it. */
  practice: string | null
  /** The full explanation, paragraphs separated by blank lines. */
  explanation: string | null
  example: string | null
  question: string | null
  original_excerpt: string | null
  reference: string | null
  topics: string[]
  thread_key: string | null
  thread_order: number | null
  status: string
  image?: IdeaImage | null
  audio?: { arquivo: string } | null
}

const cacheKey = 'faisca:ideas:v2'

/** Live catalog. Filled once by loadIdeas() before the app renders. */
export let ideas: Idea[] = []
export let ideaById = new Map(ideas.map(idea => [idea.id, idea]))
export let catalogSource: 'supabase' | 'cache' | 'local' = 'local'

function setCatalog(next: Idea[], from: typeof catalogSource) {
  ideas = next
  ideaById = new Map(next.map(idea => [idea.id, idea]))
  catalogSource = from
}

function readCache(): Idea[] | null {
  try {
    const stored = localStorage.getItem(cacheKey)
    const parsed = stored ? JSON.parse(stored) : null
    return Array.isArray(parsed) && parsed.length ? parsed : null
  } catch {
    return null
  }
}

/** Loads ideas from Supabase; falls back to the last copy fetched, then to the bundled seed. */
export async function loadIdeas(timeoutMs = 4000) {
  if (supabase && navigator.onLine) {
    try {
      const { data, error } = await supabase.from('ideas_feed').select('*')
        .order('thread_key').order('thread_order').abortSignal(AbortSignal.timeout(timeoutMs))
      if (!error && data?.length) {
        setCatalog(data as Idea[], 'supabase')
        try { localStorage.setItem(cacheKey, JSON.stringify(data)) } catch { /* storage full: keep in memory */ }
        return catalogSource
      }
    } catch { /* Try the device's copy before the bundled catalog. */ }
  }
  const cached = readCache()
  if (cached) {
    setCatalog(cached, 'cache')
  } else {
    const response = await fetch(seedUrl, { signal: AbortSignal.timeout(timeoutMs) })
    if (!response.ok) throw new Error('Catálogo local indisponível')
    setCatalog(await response.json() as Idea[], 'local')
  }
  return catalogSource
}

export function topicName(slug: string) {
  return topics.find(topic => topic.slug === slug)?.name ?? slug
}

export function sourceLabel(idea: Idea) {
  return [idea.source.author || (idea.card_type === 'curiosidade' ? 'Curiosidade' : null), idea.source.title]
    .filter(Boolean)
    .join(' · ')
}

export function cardTypeLabel(idea: Idea) {
  return idea.card_type === 'curiosidade' ? 'Curiosidade' : idea.card_type === 'pergunta' ? 'Pergunta' : 'Ideia'
}

export function getThread(idea: Idea) {
  if (!idea.thread_key) return []
  const thread = ideas
    .filter(item => item.thread_key === idea.thread_key)
    .sort((a, b) => (a.thread_order ?? 0) - (b.thread_order ?? 0))
  return thread.length >= 3 ? thread : []
}
