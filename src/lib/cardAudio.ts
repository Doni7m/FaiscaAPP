import type { Idea } from './data'

const cacheName = 'faisca-audio'
const offlineLimit = 30
const downloads = new Map<string, Promise<void>>()
let activePlayer: HTMLAudioElement | undefined

export function cardAudioUrl(idea: Idea): string | undefined {
  const file = idea.audio?.arquivo
  const base = import.meta.env.VITE_SUPABASE_URL as string | undefined
  if (!file || !base) return
  return new URL(`/storage/v1/object/public/audio/${encodeURIComponent(file)}`, base).href
}

export function cacheCardAudio(url: string): Promise<void> {
  if (!('caches' in window) || !navigator.onLine) return Promise.resolve()
  const pending = downloads.get(url)
  if (pending) return pending
  const download = (async () => {
    const cache = await caches.open(cacheName)
    if (await cache.match(url)) return
    // Workbox can serve Range requests only after it has cached a full response.
    const response = await fetch(url, { mode: 'cors', credentials: 'omit' })
    if (response.status !== 200 || !response.headers.get('content-type')?.startsWith('audio/mpeg')) return
    // Keep the full response even on the first visit, before the worker takes control.
    await cache.put(url, response)
    const entries = await cache.keys()
    await Promise.all(entries.slice(0, Math.max(0, entries.length - offlineLimit)).map(entry => cache.delete(entry)))
  })().catch(() => undefined).finally(() => { downloads.delete(url) })
  downloads.set(url, download)
  return download
}

function mediaPlayback(state: MediaSessionPlaybackState) {
  if ('mediaSession' in navigator) navigator.mediaSession.playbackState = state
}

export function stopCardAudio(player = activePlayer) {
  if (!player) return
  player.pause()
  player.removeAttribute('src')
  player.load()
  if (activePlayer !== player) return
  activePlayer = undefined
  if ('mediaSession' in navigator) {
    navigator.mediaSession.metadata = null
    for (const action of ['play', 'pause', 'stop'] as const) {
      try { navigator.mediaSession.setActionHandler(action, null) } catch { /* Optional media controls. */ }
    }
  }
  mediaPlayback('none')
}

export async function playCardAudio(player: HTMLAudioElement, url: string, title: string) {
  if (activePlayer && activePlayer !== player) stopCardAudio(activePlayer)
  activePlayer = player
  if (player.src !== url) player.src = url
  if ('mediaSession' in navigator && typeof MediaMetadata === 'function') {
    const session = navigator.mediaSession
    session.metadata = new MediaMetadata({ title, artist: 'Faísca' })
    const handlers = {
      play: () => { void player.play().catch(() => undefined) },
      pause: () => player.pause(),
      stop: () => stopCardAudio(player),
    }
    for (const action of ['play', 'pause', 'stop'] as const) {
      try { session.setActionHandler(action, handlers[action]) } catch { /* Optional media controls. */ }
    }
  }
  await player.play()
}

export function setCardPlaybackState(player: HTMLAudioElement, playing: boolean) {
  if (activePlayer === player) mediaPlayback(playing ? 'playing' : 'paused')
}
