import { useSyncExternalStore } from 'react'
import { cardTypeLabel, type Idea } from './data'

/**
 * Narração com a voz do próprio aparelho (Web Speech API).
 * Não envia nada para servidores do Faísca, não grava cookies e funciona offline
 * quando o sistema tem uma voz local em português.
 */

const synth = typeof window !== 'undefined' && 'speechSynthesis' in window ? window.speechSynthesis : null
export const speechSupported = Boolean(synth && typeof SpeechSynthesisUtterance !== 'undefined')

let speakingKey: string | null = null
let session = 0
const listeners = new Set<() => void>()

function emit() {
  for (const listener of listeners) listener()
}

function subscribe(listener: () => void) {
  listeners.add(listener)
  return () => { listeners.delete(listener) }
}

/** The key of what is being read aloud, or null. */
export function useSpeaking() {
  return useSyncExternalStore(subscribe, () => speakingKey, () => null)
}

function pickVoice() {
  const voices = synth?.getVoices() ?? []
  const pt = voices.filter(voice => voice.lang.toLowerCase().replace('_', '-').startsWith('pt'))
  return pt.find(voice => /pt-br/i.test(voice.lang.replace('_', '-')) && voice.localService)
    ?? pt.find(voice => /pt-br/i.test(voice.lang.replace('_', '-')))
    ?? pt.find(voice => voice.localService)
    ?? pt[0]
    ?? null
}

// Some browsers cut long utterances; reading sentence by sentence avoids it.
function chunks(text: string) {
  const sentences = text.replace(/\s+/g, ' ').trim().match(/[^.!?…]+[.!?…]*["”’)]*\s*/g) ?? [text]
  const out: string[] = []
  let current = ''
  for (const sentence of sentences) {
    if ((current + sentence).length > 220 && current) { out.push(current.trim()); current = '' }
    current += sentence
  }
  if (current.trim()) out.push(current.trim())
  return out
}

export function isSpeaking(key: string) {
  return speakingKey === key
}

export function stopSpeaking() {
  session++
  synth?.cancel()
  if (speakingKey !== null) { speakingKey = null; emit() }
}

export function speak(key: string, text: string) {
  if (!synth) return
  stopSpeaking()
  const mine = session
  const parts = chunks(text)
  const voice = pickVoice()
  speakingKey = key
  emit()
  parts.forEach((part, index) => {
    const utterance = new SpeechSynthesisUtterance(part)
    utterance.lang = voice?.lang ?? 'pt-BR'
    if (voice) utterance.voice = voice
    utterance.rate = 1
    if (index === parts.length - 1) {
      utterance.onend = () => { if (mine === session) { speakingKey = null; emit() } }
    }
    utterance.onerror = () => { if (mine === session) { speakingKey = null; emit() } }
    synth.speak(utterance)
  })
}

export function toggleSpeaking(key: string, text: string) {
  if (speakingKey === key) stopSpeaking()
  else speak(key, text)
}

/** What the feed card says: the type, the idea, the summary and what to do with it. */
export function cardNarration(idea: Idea) {
  return [`${cardTypeLabel(idea)}.`, end(idea.title), idea.body, idea.practice && `Na prática: ${idea.practice}`]
    .filter(Boolean).join(' ')
}

/** The whole lesson, in the order of the reading view. */
export function readingNarration(idea: Idea) {
  return [
    end(idea.title), idea.body, idea.explanation,
    idea.original_excerpt && `No texto original: ${idea.original_excerpt}`,
    idea.example && `Exemplo: ${idea.example}`,
    idea.practice && `Na prática: ${idea.practice}`,
    idea.question && `Para pensar: ${idea.question}`,
  ].filter(Boolean).join(' ')
}

function end(text: string) {
  return /[.!?…]$/.test(text.trim()) ? text : `${text}.`
}

if (synth) {
  // Chrome loads voices late; asking once warms the list. Leaving the page stops the voice.
  synth.getVoices()
  window.addEventListener('pagehide', stopSpeaking)
}
