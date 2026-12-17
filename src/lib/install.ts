import { useSyncExternalStore } from 'react'

/** Chrome/Edge/Android fire this when the app can be installed with a native prompt. */
interface BeforeInstallPromptEvent extends Event {
  prompt: () => Promise<void>
  userChoice: Promise<{ outcome: 'accepted' | 'dismissed' }>
}

export type InstallMode =
  | 'installed' // already opened from the home screen
  | 'prompt' // native install dialog available
  | 'ios-safari' // Share → Add to Home Screen
  | 'ios-other' // Chrome/Firefox on iPhone: same Share menu, slightly different place
  | 'manual' // desktop or browser without a prompt yet: browser menu

let deferred: BeforeInstallPromptEvent | null = null
let installed = false
const listeners = new Set<() => void>()
const notify = () => listeners.forEach(listener => listener())

window.addEventListener('beforeinstallprompt', event => {
  event.preventDefault() // we show our own button instead of the mini-infobar
  deferred = event as BeforeInstallPromptEvent
  notify()
})

window.addEventListener('appinstalled', () => {
  deferred = null
  installed = true
  notify()
})

export function isStandalone() {
  return installed
    || window.matchMedia('(display-mode: standalone)').matches
    || (navigator as Navigator & { standalone?: boolean }).standalone === true
}

function isIos() {
  const ua = navigator.userAgent
  // iPadOS reports itself as a Mac; touch support gives it away.
  return /iPhone|iPad|iPod/.test(ua) || (ua.includes('Macintosh') && navigator.maxTouchPoints > 1)
}

function currentMode(): InstallMode {
  if (isStandalone()) return 'installed'
  if (deferred) return 'prompt'
  if (isIos()) return /CriOS|FxiOS|EdgiOS|OPiOS/.test(navigator.userAgent) ? 'ios-other' : 'ios-safari'
  return 'manual'
}

export function useInstallMode() {
  return useSyncExternalStore(
    listener => { listeners.add(listener); return () => { listeners.delete(listener) } },
    currentMode,
  )
}

/** Opens the native dialog when the browser offers one. Returns false when the user must follow steps instead. */
export async function promptInstall() {
  if (!deferred) return false
  const event = deferred
  deferred = null
  try {
    await event.prompt()
    const { outcome } = await event.userChoice
    if (outcome === 'accepted') installed = true
    return true
  } catch {
    return false
  } finally {
    notify()
  }
}
