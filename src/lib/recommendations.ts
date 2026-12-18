import type { Idea } from './data'
import type { LocalState } from './local'
import { questionnaireVersion } from './personality'

export interface Recommendation {
  idea: Idea
  discovery?: { relatedTopic: string | null }
}

type ReadingSignals = Pick<LocalState, 'interests' | 'onboardingDone' | 'personalization' | 'views' | 'liked' | 'saved' | 'engagements' | 'recent' | 'seen'>

const dayMs = 86400000
const halfLifeDays = 21
const discoveryInterval = 4
const questionSpacing = 10

function topicCredits(idea: Idea) {
  const topics = [...new Set(idea.topics)]
  return topics.map((slug, index) => ({ slug, weight: (index === 0 ? 2 : 1) / (topics.length + 1) }))
}

function buildTopicGraph(catalog: readonly Idea[]) {
  const counts = new Map<string, number>()
  const pairs = new Map<string, Map<string, number>>()
  for (const idea of catalog) {
    const tags = [...new Set(idea.topics)]
    for (const slug of tags) {
      counts.set(slug, (counts.get(slug) ?? 0) + 1)
      const neighbors = pairs.get(slug) ?? new Map<string, number>()
      for (const other of tags) {
        if (slug !== other) neighbors.set(other, (neighbors.get(other) ?? 0) + 1)
      }
      pairs.set(slug, neighbors)
    }
  }
  return (slug: string, other: string) => (pairs.get(slug)?.get(other) ?? 0)
    / Math.sqrt(((counts.get(slug) ?? 0) + 4) * ((counts.get(other) ?? 0) + 4))
}

function readingEvidence(state: ReadingSignals, catalog: ReadonlyMap<string, Idea>, now: number) {
  const evidence = new Map<string, { positive: number; negative: number }>()
  function observe(ideaId: string, positive: number, negative = 0) {
    const idea = catalog.get(ideaId)
    if (!idea) return
    for (const { slug, weight } of topicCredits(idea)) {
      const total = evidence.get(slug) ?? { positive: 0, negative: 0 }
      total.positive += weight * positive
      total.negative += weight * negative
      evidence.set(slug, total)
    }
  }

  const decay = (date: string) => 2 ** (-Math.max(0, (now - Date.parse(date)) / dayMs) / halfLifeDays)
  const lastViews = [...state.views].reverse()
  const viewed = new Set<string>()
  for (const { ideaId, date, dwellMs } of lastViews) {
    if (viewed.has(ideaId) || dwellMs < 350 || !Number.isFinite(Date.parse(date))) continue
    viewed.add(ideaId)
    if (dwellMs >= 6000) observe(ideaId, Math.min(dwellMs / 16000, 1) * decay(date))
    if (dwellMs <= 1500) observe(ideaId, 0, 0.45 * decay(date))
  }
  for (const [index, ideaId] of state.liked.slice(0, 100).entries()) observe(ideaId, 2.5 / (1 + index / 30))
  for (const [index, ideaId] of state.saved.slice(0, 100).entries()) observe(ideaId, 3.5 / (1 + index / 30))
  for (const { ideaId, date, type } of state.engagements) {
    if (Number.isFinite(Date.parse(date))) observe(ideaId, (type === 'share' ? 3 : 1.5) * decay(date))
  }
  return evidence
}

function formatAffinity(idea: Idea, profile: ReadingSignals['personalization']) {
  if (profile?.version !== questionnaireVersion || !profile.scores) return 0
  const imagination = (profile.scores[4] - 8) / 8
  const organization = (profile.scores[2] - 8) / 8
  const reflective = idea.card_type === 'pergunta' ? 1 : idea.card_type === 'curiosidade' ? -0.4 : 0.3
  const practical = idea.practice ? 0.6 : -0.6
  return 0.07 * imagination * reflective + 0.05 * organization * practical
}

function sourceKey(idea: Idea) {
  return idea.source.author || idea.source.title
}

function topicOverlap(left: Idea, right: Idea) {
  const union = new Set([...left.topics, ...right.topics])
  if (!union.size) return 0
  return left.topics.filter(topic => right.topics.includes(topic)).length / union.size
}

/** Beta posterior for topic affinity, UCB for discovery, and diversity-aware re-ranking. */
export function recommend(
  catalog: readonly Idea[],
  state: ReadingSignals,
  prefix: Recommendation[] = [],
  count = 8,
  now = Date.now(),
): Recommendation[] {
  const catalogById = new Map(catalog.map(idea => [idea.id, idea]))
  const selected = new Set(state.interests)
  const evidence = readingEvidence(state, catalogById, now)
  const similarity = buildTopicGraph(catalog)
  const recent = new Map(state.recent.map((id, index) => [id, index]))
  const posteriors = new Map<string, { mean: number; uncertainty: number }>()
  const anchors = new Map(state.interests.map(slug => [slug, 1]))

  for (const slug of new Set(catalog.flatMap(idea => idea.topics))) {
    const { positive, negative } = evidence.get(slug) ?? { positive: 0, negative: 0 }
    const [priorPositive, priorNegative] = selected.has(slug) ? [3.6, 1.4]
      : state.onboardingDone ? [1.6, 2.4] : [2, 2]
    const total = priorPositive + priorNegative + positive + negative
    const mean = (priorPositive + positive) / total
    const uncertainty = Math.sqrt(mean * (1 - mean) / (total + 1))
    posteriors.set(slug, { mean, uncertainty })
    if (!selected.has(slug) && positive >= 2 && mean >= 0.59) anchors.set(slug, mean)
  }

  const placed = new Set(prefix.map(({ idea }) => idea.id))
  const seen = new Set(state.seen)
  const pending = catalog.filter(idea => !placed.has(idea.id) && !seen.has(idea.id)).map(idea => {
    let mean = 0
    let uncertainty = 0
    let relatedTopic: string | null = null
    let affinity = 0
    for (const { slug, weight } of topicCredits(idea)) {
      const posterior = posteriors.get(slug)
      mean += weight * (posterior?.mean ?? 0.5)
      uncertainty += weight * (posterior?.uncertainty ?? 0)
      for (const [anchor, strength] of anchors) {
        if (idea.topics[0] === anchor) continue
        // A card can make a connection with its own secondary tag as well as with the wider catalog.
        const connection = weight * strength * (slug === anchor ? 0.85 : similarity(slug, anchor))
        if (connection > affinity) {
          affinity = connection
          relatedTopic = anchor === slug || selected.has(anchor) ? anchor : null
        }
      }
    }
    const recentIndex = recent.get(idea.id)
    const repetition = recentIndex === undefined ? 0 : 0.30 - 0.006 * recentIndex
    return {
      idea,
      matches: selected.has(idea.topics[0]),
      base: (idea.topics.length ? mean : 0.5) + formatAffinity(idea, state.personalization) - repetition,
      exploration: affinity * 0.7 + uncertainty,
      relatedTopic,
    }
  })

  const ordered = [...prefix]
  let lastQuestion = ordered.map(({ idea }) => idea.card_type).lastIndexOf('pergunta')
  if (lastQuestion < 0) lastQuestion = -questionSpacing
  while (pending.length && ordered.length < prefix.length + count) {
    const recentCards = ordered.slice(-3)
    const wantsDiscovery = (ordered.length + 1) % discoveryInterval === 0
    const eligible = pending.filter(({ idea }) => idea.card_type !== 'pergunta' || ordered.length - lastQuestion >= questionSpacing)
    const pool = eligible.length ? eligible : pending
    const preferred = pool.filter(item => wantsDiscovery ? !item.matches : item.matches)
    const candidates = preferred.length ? preferred : pool
    const score = (item: typeof pending[number]) => {
      const diversityCost = recentCards.reduce((maximum, { idea: previous }, index) => {
        const sameSource = sourceKey(item.idea) === sourceKey(previous) ? 0.11 : 0
        const sameTopic = 0.20 * topicOverlap(item.idea, previous)
        return Math.max(maximum, (sameSource + sameTopic) / (recentCards.length - index))
      }, 0)
      return item.base + (wantsDiscovery ? item.exploration : 0) - diversityCost
    }
    let best = candidates[0]
    let bestScore = score(best)
    for (const candidate of candidates.slice(1)) {
      const candidateScore = score(candidate)
      if (candidateScore > bestScore || (candidateScore === bestScore && candidate.idea.id < best.idea.id)) {
        best = candidate
        bestScore = candidateScore
      }
    }
    if (best.idea.card_type === 'pergunta') lastQuestion = ordered.length
    const discovery = !best.matches && (selected.size > 0 || wantsDiscovery)
    ordered.push(discovery ? { idea: best.idea, discovery: { relatedTopic: best.relatedTopic } } : { idea: best.idea })
    pending.splice(pending.indexOf(best), 1)
  }
  return ordered.length === prefix.length ? prefix : ordered
}
