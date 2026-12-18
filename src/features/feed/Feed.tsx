import { useDrag } from '@use-gesture/react'
import {
  useEffect, useLayoutEffect, useRef, useState,
  type KeyboardEvent, type PointerEvent,
} from 'react'
import { Button } from '../../components/Button'
import { IdeaCard } from '../../components/IdeaCard'
import { Icon } from '../../components/Icons'
import { cacheCardAudio, cardAudioUrl, stopCardAudio } from '../../lib/cardAudio'
import { getThread, ideaById, ideas, sourceLabel, topicName, type Idea } from '../../lib/data'
import {
  closeSession, pauseSessionClock, readLocal, readLocalScope, readSession, rememberIdea, startSession, touchSession,
  track, useLocal, type SessionSummary,
} from '../../lib/local'
import { recommend, type Recommendation } from '../../lib/recommendations'
import { sharedIdeaUrl } from '../../lib/share'
import { cardNarration, isSpeaking, speechSupported, stopSpeaking, toggleSpeaking, useSpeaking } from '../../lib/speech'
import '../../styles/feed.css'

interface FeedProps {
  onSessionLimit?: (summary: SessionSummary) => void
}

function feedDeck(reviewing = false, prefix: Recommendation[] = [], count = 8): Recommendation[] {
  const state = readLocal()
  if (!navigator.onLine) return state.recent.flatMap(id => {
    const idea = ideaById.get(id)
    return idea ? [{ idea }] : []
  })
  return recommend(ideas, reviewing ? { ...state, seen: [] } : state, prefix, count)
}

function motionBehavior(): ScrollBehavior {
  return window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth'
}

interface FeedSlideProps {
  idea: Idea
  discoveryLabel?: string
  active: boolean
  shareFeedback?: string
  onLike: (toggle: boolean) => void
  onSave: (toggle: boolean) => void
  onShare: () => void
  onThread: () => void
  onRestart?: () => void
}

function FeedSlide({ idea, discoveryLabel, active, shareFeedback, onLike, onSave, onShare, onThread, onRestart }: FeedSlideProps) {
  const { liked, saved } = useLocal()
  const slide = useRef<HTMLElement>(null)
  const cardGesture = useRef<HTMLDivElement>(null)
  const options = useRef<HTMLDialogElement>(null)
  const contact = useRef<{ x: number; y: number; timer: number; held: boolean } | null>(null)
  const tap = useRef<{ x: number; y: number; time: number } | null>(null)
  const [pulse, setPulse] = useState(0)
  const threaded = getThread(idea).length > 0
  const isLiked = liked.includes(idea.id)
  const isSaved = saved.includes(idea.id)
  const optionsTitle = `fa-options-${idea.id}`

  function endContact() {
    if (contact.current) window.clearTimeout(contact.current.timer)
    contact.current = null
  }

  useEffect(() => endContact, [])

  useLayoutEffect(() => {
    const element = slide.current
    if (!element) return
    if (!active && element.contains(document.activeElement)) element.parentElement?.focus({ preventScroll: true })
    element.inert = !active
  }, [active])

  // The voice follows the card on screen: leaving the card stops it.
  const speechKey = `card:${idea.id}`
  const speaking = useSpeaking() === speechKey
  useEffect(() => {
    if (!active && isSpeaking(speechKey)) stopSpeaking()
  }, [active, speechKey])
  useEffect(() => () => { if (isSpeaking(speechKey)) stopSpeaking() }, [speechKey])

  useDrag(({ last, swipe: [swipeX], movement: [x], canceled }) => {
    if (!canceled && last && (swipeX === -1 || x < -45) && threaded && active) onThread()
  }, { target: cardGesture, axis: 'x', filterTaps: true, pointer: { capture: false } })

  function begin(event: PointerEvent) {
    if (event.button !== 0 || !event.isPrimary || !active) return
    if ((event.target as Element).closest('a, button, input')) return
    touchSession()
    endContact()
    contact.current = {
      x: event.clientX,
      y: event.clientY,
      held: false,
      timer: window.setTimeout(() => {
        if (!contact.current) return
        contact.current.held = true
        onSave(false)
      }, 500),
    }
  }

  function move(event: PointerEvent) {
    const start = contact.current
    if (start && Math.hypot(event.clientX - start.x, event.clientY - start.y) > 10) endContact()
  }

  function release(event: PointerEvent) {
    const start = contact.current
    endContact()
    if (!start || start.held || Math.hypot(event.clientX - start.x, event.clientY - start.y) > 10) return
    const now = performance.now()
    const previous = tap.current
    if (previous && now - previous.time < 300 && Math.hypot(event.clientX - previous.x, event.clientY - previous.y) < 30) {
      tap.current = null
      onLike(false)
      setPulse(value => value + 1)
      return
    }
    tap.current = { time: now, x: event.clientX, y: event.clientY }
  }

  function chooseOption(action: () => void) {
    options.current?.close()
    action()
  }

  return (
    <section ref={slide} className="fa-feed-slide" data-idea-id={idea.id} data-active={active}>
      <div className="fa-feed-card-gesture" ref={cardGesture}>
        <IdeaCard idea={idea} discoveryLabel={discoveryLabel} className="fa-feed-card"
          onOpenDetail={() => track(idea, 'deepen')} onPointerDown={begin} onPointerMove={move}
          onPointerUp={release} onPointerCancel={endContact} onPointerLeave={endContact}
          onContextMenu={event => event.preventDefault()}
          actions={<div className="fa-feed-actions" role="group" aria-label="Ações da ideia">
            <button type="button" className="fa-feed-action" aria-pressed={isLiked} onClick={() => {
              onLike(true)
              if (!isLiked) setPulse(value => value + 1)
            }}>
              <Icon name="curtir" size={19}/>Acender
            </button>
            <button type="button" className="fa-feed-action" aria-pressed={isSaved} onClick={() => onSave(true)}>
              <Icon name="biblioteca" size={19}/>Guardar
            </button>
            {speechSupported && <button type="button" className="fa-feed-action" aria-pressed={speaking}
              aria-label={speaking ? 'Parar narração' : 'Ouvir a ideia'}
              onClick={() => {
                stopCardAudio()
                toggleSpeaking(speechKey, cardNarration(idea))
              }}>
              <Icon name="ouvir" size={19}/>{speaking ? 'Parar' : 'Ouvir'}
            </button>}
            <button type="button" className="fa-feed-action" aria-label="Mais opções" aria-haspopup="dialog" onClick={() => options.current?.showModal()}>
              <Icon name={shareFeedback ? 'check' : 'mais'} size={19}/><span>{shareFeedback ?? 'Mais'}</span>
            </button>
          </div>}/>
        {pulse > 0 && <span key={pulse} className="fa-feed-spark" aria-hidden="true"><Icon name="curtir" size={48}/></span>}
      </div>
      {active && <dialog ref={options} className="fa-dialog fa-feed-options" aria-labelledby={optionsTitle}
        onClick={event => { if (event.target === options.current) options.current?.close() }}>
        <h2 id={optionsTitle}>Mais opções</h2>
        <div className="fa-feed-options-list">
          <button type="button" className="fa-btn fa-btn-ghost" onClick={() => chooseOption(onShare)}>
            <Icon name="compartilhar" size={21}/>Compartilhar ideia
          </button>
          {threaded && <button type="button" className="fa-btn fa-btn-ghost" onClick={() => chooseOption(onThread)}>
            <Icon name="aprofundar" size={21}/>Abrir sequência de ideias
          </button>}
          {onRestart && <button type="button" className="fa-btn fa-btn-ghost" onClick={() => chooseOption(onRestart)}>
            <Icon name="voltar" size={21}/>Voltar ao início
          </button>}
        </div>
        <button type="button" className="fa-btn fa-btn-outline fa-btn-block" onClick={() => options.current?.close()}>Fechar</button>
      </dialog>}
    </section>
  )
}

function Thread({ initial, onExit }: { initial: Idea; onExit: () => void }) {
  const cards = getThread(initial)
  const [index, setIndex] = useState(Math.max(0, cards.findIndex(idea => idea.id === initial.id)))
  const ref = useRef<HTMLDialogElement>(null)
  const track = useRef<HTMLDivElement>(null)

  useLayoutEffect(() => {
    ref.current?.showModal()
  }, [])
  const displayed = cards[index]
  useEffect(() => {
    if (displayed) rememberIdea(displayed)
  }, [displayed])

  function next() {
    if (index + 1 === cards.length) onExit()
    else setIndex(index + 1)
  }

  function previous() {
    if (!index) onExit()
    else setIndex(index - 1)
  }

  useDrag(({ last, movement: [x], swipe: [swipeX], canceled }) => {
    if (!last || canceled) return
    if (swipeX === -1 || x < -45) next()
    if (swipeX === 1 || x > 45) previous()
  }, { target: track, axis: 'x', filterTaps: true, pointer: { capture: false } })

  function onKeyDown(event: KeyboardEvent) {
    if (event.key === 'ArrowRight') next()
    if (event.key === 'ArrowLeft') previous()
  }

  return (
    <dialog className="fa-thread" ref={ref} aria-labelledby="faisca-thread-title" onKeyDown={onKeyDown}
      onCancel={event => { event.preventDefault(); onExit() }}>
      <div className="fa-thread-shell fa-grain">
        <header className="fa-thread-header">
          <Button variant="icon" aria-label="Fechar fio" onClick={onExit}><Icon name="fechar" size={21}/></Button>
          <div>
            <h2 id="faisca-thread-title">Fio</h2>
            <p>{sourceLabel(initial)}</p>
          </div>
          <span className="fa-meta fa-thread-count" aria-live="polite">{index + 1} de {cards.length}</span>
        </header>
        <div className="fa-thread-window" ref={track}>
          <div className="fa-thread-track" style={{ transform: `translateX(-${index * 100}%)` }}>
            {cards.map((idea, position) => (
              <div className="fa-thread-slide" key={idea.id} aria-hidden={position !== index}>
                <IdeaCard idea={idea} className="fa-thread-card"/>
              </div>
            ))}
          </div>
        </div>
        <div className="fa-thread-controls">
          <Button variant="icon" aria-label={index ? 'Ideia anterior' : 'Voltar ao feed'} onClick={previous}><Icon name="voltar" size={21}/></Button>
          <button className="fa-btn fa-btn-outline" type="button" onClick={next}>
            {index + 1 === cards.length ? 'Voltar ao feed' : 'Continuar sequência'} <Icon name="avancar" size={17}/>
          </button>
        </div>
      </div>
    </dialog>
  )
}

export default function Feed({ onSessionLimit }: FeedProps) {
  const { seen } = useLocal()
  const [deck, setDeck] = useState(() => feedDeck())
  const [offline, setOffline] = useState(!navigator.onLine)
  const [reviewing, setReviewing] = useState(false)
  const [activeId, setActiveId] = useState(() => deck[0]?.idea.id)
  const [thread, setThread] = useState<Idea | null>(null)
  const [message, setMessage] = useState<{ text: string; shared?: { ideaId: string; label: string } } | null>(null)
  const [shared, setShared] = useState<Idea | null>(null)
  const toastTimer = useRef<number | undefined>(undefined)
  const viewport = useRef<HTMLDivElement>(null)
  const openedFrom = useRef<HTMLElement | null>(null)
  const active = useRef<string | undefined>(activeId)
  const scope = useRef(readLocalScope())
  const reading = useRef<{ idea: Idea; started: number } | null>(null)
  const pauseReading = useRef(false)
  const onLimit = useRef(onSessionLimit)
  onLimit.current = onSessionLimit

  function endReading() {
    if (!reading.current) return
    const { idea, started } = reading.current
    reading.current = null
    if (scope.current === readLocalScope()) track(idea, 'view', Math.round(performance.now() - started))
  }

  function beginReading(id: string | undefined) {
    if (!id || document.hidden || pauseReading.current || reading.current?.idea.id === id
        || scope.current !== readLocalScope()) return
    const idea = ideaById.get(id)
    if (!idea) return
    endReading()
    reading.current = { idea, started: performance.now() }
    rememberIdea(idea)
  }

  function slideTo(index: number, behavior = motionBehavior()) {
    const lane = viewport.current
    const slide = lane?.children[index] as HTMLElement | undefined
    if (lane && slide) lane.scrollTo({ top: slide.offsetTop, behavior })
  }

  function changeDeck(next: Recommendation[]) {
    endReading()
    active.current = next[0]?.idea.id
    setActiveId(active.current)
    setDeck(next)
    viewport.current?.scrollTo({ top: 0, behavior: 'auto' })
  }

  function toggleReview() {
    setReviewing(!reviewing)
    changeDeck(feedDeck(!reviewing))
  }

  useEffect(() => {
    function syncConnection() {
      setOffline(!navigator.onLine)
      changeDeck(feedDeck(reviewing))
    }
    window.addEventListener('online', syncConnection)
    window.addEventListener('offline', syncConnection)
    return () => {
      window.removeEventListener('online', syncConnection)
      window.removeEventListener('offline', syncConnection)
    }
  }, [reviewing])

  useEffect(() => {
    if (offline || reviewing) return
    const viewed = new Set(seen)
    setDeck(current => {
      // Preserve the active card and the cards the reader can scroll back to.
      const currentIndex = current.findIndex(({ idea }) => idea.id === active.current)
      const next = current.filter(({ idea }, index) => index <= currentIndex || !viewed.has(idea.id))
      return next.length === current.length ? current : feedDeck(false, next, current.length - next.length)
    })
  }, [seen, offline, reviewing])

  useEffect(() => {
    const lane = viewport.current
    if (!lane) return
    let observer: IntersectionObserver | undefined

    function detectCard(entries: IntersectionObserverEntry[]) {
      const visible = entries.find(entry => entry.isIntersecting && entry.intersectionRect.height > 0)
      if (visible) {
        const id = (visible.target as HTMLElement).dataset.ideaId
        if (!id) return
        if (active.current && active.current !== id) touchSession()
        active.current = id
        setActiveId(id)
        beginReading(id)
        const index = deck.findIndex(({ idea }) => idea.id === id)
        if (navigator.onLine && index >= deck.length - 2 && index >= 0) {
          setDeck(current => feedDeck(reviewing, current, 4))
        }
      } else if (entries.some(entry => (entry.target as HTMLElement).dataset.ideaId === reading.current?.idea.id)) {
        endReading()
      }
    }

    const resize = new ResizeObserver(() => {
      observer?.disconnect()
      // A detecção acompanha o centro do feed, inclusive quando um card é mais alto que a tela.
      const inset = Math.max(0, Math.floor(lane.clientHeight / 2) - 1)
      observer = new IntersectionObserver(detectCard, { root: lane, rootMargin: `-${inset}px 0px` })
      for (const slide of lane.querySelectorAll('[data-idea-id]')) observer.observe(slide)
    })
    resize.observe(lane)
    return () => {
      resize.disconnect()
      observer?.disconnect()
    }
  }, [deck, reviewing])

  useEffect(() => {
    startSession()
    function onVisibility() {
      if (document.hidden) {
        endReading()
        pauseSessionClock()
      }
      else {
        startSession()
        beginReading(active.current)
      }
    }
    document.addEventListener('visibilitychange', onVisibility)
    const timer = window.setInterval(() => {
      if (!onLimit.current || readSession().minutes < 30) return
      endReading()
      onLimit.current(closeSession())
    }, 1000)
    return () => {
      endReading()
      window.clearTimeout(toastTimer.current)
      window.clearInterval(timer)
      document.removeEventListener('visibilitychange', onVisibility)
    }
  }, [])

  function announce(text: string, shared?: { ideaId: string; label: string }) {
    setMessage({ text, shared })
    window.clearTimeout(toastTimer.current)
    toastTimer.current = window.setTimeout(() => setMessage(null), 1800)
  }

  function like(idea: Idea, toggle: boolean) {
    touchSession()
    track(idea, toggle && readLocal().liked.includes(idea.id) ? 'unlike' : 'like')
  }

  function save(idea: Idea, toggle: boolean) {
    touchSession()
    const saved = readLocal().saved.includes(idea.id)
    if (saved && toggle) {
      track(idea, 'unsave')
      announce('Removida da biblioteca')
      return
    }
    track(idea, 'save')
    const audio = cardAudioUrl(idea)
    if (audio) void cacheCardAudio(audio)
    announce('Guardada')
  }

  function recordShare(idea: Idea) {
    if (scope.current === readLocalScope()) track(idea, 'share')
  }

  async function share(idea: Idea) {
    touchSession()
    if (!navigator.share) {
      setShared(idea)
      return
    }
    try {
      await navigator.share({ url: sharedIdeaUrl(idea.id) })
      recordShare(idea)
      announce('Link compartilhado', { ideaId: idea.id, label: 'Enviada' })
    } catch (error) {
      if (!(error instanceof DOMException && error.name === 'AbortError')) setShared(idea)
    }
  }

  function openThread(idea: Idea) {
    touchSession()
    openedFrom.current = document.activeElement instanceof HTMLElement ? document.activeElement : null
    pauseReading.current = true
    endReading()
    track(idea, 'deepen')
    setThread(idea)
  }

  function closeThread() {
    touchSession()
    pauseReading.current = false
    setThread(null)
    beginReading(active.current)
    window.requestAnimationFrame(() => openedFrom.current?.focus({ preventScroll: true }))
  }

  const index = deck.findIndex(({ idea }) => idea.id === activeId)
  const atEnd = deck.length > 1 && (offline || (reviewing && deck.length === ideas.length))
  const exhausted = !offline && !reviewing && ideas.length > 0 && ideas.length <= seen.length
    && ideas.every(idea => seen.includes(idea.id))

  function onFeedKeyDown(event: KeyboardEvent) {
    if ((event.target as Element).closest('dialog')) return
    const step = event.key === 'ArrowDown' || event.key === 'PageDown' ? 1
      : event.key === 'ArrowUp' || event.key === 'PageUp' ? -1 : 0
    if (!step && event.key !== 'Home') return
    event.preventDefault()
    slideTo(event.key === 'Home' ? 0 : index + step)
  }

  return (
    <main className="fa-feed">
      {offline && <p className="fa-feed-offline" role="status">Sem conexão. Mostrando ideias recentes.</p>}
      {!offline && (exhausted || reviewing) && <div className="fa-feed-review">
        <p role="status">{reviewing ? 'Revendo ideias' : 'Você viu todos os cards.'}</p>
        <Button className="fa-btn-sm" variant="outline" onClick={toggleReview}>
          {reviewing ? 'Voltar às novidades' : 'Rever cards'}
        </Button>
      </div>}
      <div ref={viewport} className="fa-feed-viewport" aria-label="Feed de ideias" tabIndex={0} onKeyDown={onFeedKeyDown}>
        {deck.map(({ idea, discovery }, position) => (
          <FeedSlide key={idea.id} idea={idea} active={idea.id === activeId}
            discoveryLabel={discovery && (discovery.relatedTopic ? `Descoberta · a partir de ${topicName(discovery.relatedTopic)}` : 'Descoberta')}
            shareFeedback={message?.shared?.ideaId === idea.id ? message.shared.label : undefined}
            onLike={toggle => like(idea, toggle)} onSave={toggle => save(idea, toggle)}
            onShare={() => void share(idea)} onThread={() => openThread(idea)}
            onRestart={atEnd && position === deck.length - 1 ? () => slideTo(0, 'auto') : undefined}/>
        ))}
        {!deck.length && !exhausted && <p className="fa-feed-empty">{offline
          ? 'As ideias que você abrir ficam disponíveis aqui quando estiver sem conexão.'
          : 'As ideias estão indisponíveis agora. Atualize o feed para tentar novamente.'}</p>}
      </div>
      <span className="fa-sr-only" role="status">{message?.text}</span>
      {thread && <Thread initial={thread} onExit={closeThread}/>}
      {shared && <ShareFallback idea={shared} onExit={() => setShared(null)} onOpenWhatsApp={() => recordShare(shared)}
        onCopied={() => {
          recordShare(shared)
          announce('Link copiado', { ideaId: shared.id, label: 'Copiada' })
        }}/>}
    </main>
  )
}

function ShareFallback({ idea, onExit, onCopied, onOpenWhatsApp }: {
  idea: Idea
  onExit: () => void
  onCopied: () => void
  onOpenWhatsApp: () => void
}) {
  const dialog = useRef<HTMLDialogElement>(null)
  const field = useRef<HTMLInputElement>(null)
  const [copyHelp, setCopyHelp] = useState(false)
  const url = sharedIdeaUrl(idea.id)

  useLayoutEffect(() => { dialog.current?.showModal() }, [])

  async function copyLink() {
    try {
      await navigator.clipboard.writeText(url)
      onCopied()
      dialog.current?.close()
    } catch {
      field.current?.focus()
      field.current?.select()
      setCopyHelp(true)
    }
  }

  return (
    <dialog ref={dialog} className="fa-dialog fa-share-fallback" aria-labelledby="fa-share-title" onClose={onExit}>
      <h2 id="fa-share-title">Compartilhar ideia</h2>
      <label htmlFor="fa-share-link">Link público do card</label>
      <input ref={field} id="fa-share-link" type="url" readOnly value={url} onFocus={event => event.currentTarget.select()}/>
      {copyHelp && <p className="fa-help" role="status">Link selecionado. Use a opção de copiar do seu aparelho.</p>}
      <div className="fa-share-links">
        <a className="fa-btn fa-btn-primary" href={`https://wa.me/?text=${encodeURIComponent(url)}`}
          target="_blank" rel="noreferrer" onClick={onOpenWhatsApp}>Abrir no WhatsApp</a>
        <Button variant="outline" onClick={() => void copyLink()}>Copiar link</Button>
        <Button variant="ghost" onClick={() => dialog.current?.close()}>Fechar</Button>
      </div>
    </dialog>
  )
}
