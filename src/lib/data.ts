import seed from '../../supabase/seed/ideas.seed.json'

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
  body: string
  explanation: string | null
  original_excerpt: string | null
  reference: string | null
  topics: string[]
  thread_key: string | null
  thread_order: number | null
  status: string
}

export const ideas: Idea[] = seed.map((idea, index) => ({
  ...idea,
  id: String(index + 1),
}))

export const ideaById = new Map(ideas.map(idea => [idea.id, idea]))

export function topicName(slug: string) {
  return topics.find(topic => topic.slug === slug)?.name ?? slug
}

export function sourceLabel(idea: Idea) {
  return [idea.source.author || (idea.card_type === 'curiosidade' ? 'Curiosidade' : null), idea.source.title]
    .filter(Boolean)
    .join(' · ')
}

export function getThread(idea: Idea) {
  if (!idea.thread_key) return []
  const thread = ideas
    .filter(item => item.thread_key === idea.thread_key)
    .sort((a, b) => (a.thread_order ?? 0) - (b.thread_order ?? 0))
  return thread.length >= 3 ? thread : []
}
