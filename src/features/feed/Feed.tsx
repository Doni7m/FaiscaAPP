import { useDrag } from '@use-gesture/react'
import {
  useEffect, useLayoutEffect, useRef, useState,
  type KeyboardEvent, type PointerEvent,
} from 'react'
import { IdeaCard } from '../../components/IdeaCard'
import { Brand, Icon, type IconName } from '../../components/Icons'
import { getThread, ideaById, ideas, sourceLabel, type Idea } from '../../lib/data'
import {
  closeSession, pauseSessionClock, readLocal, readSession, rememberIdea, startSession, touchSession,
  track, useLocal, type SessionSummary,
} from '../../lib/local'
import '../../styles/feed.css'

interface FeedProps {
  navVisible: boolean
  onToggleNav: () => void
  onHideNav?: () => void
  onSessionLimit?: (summary: SessionSummary) => void
}

let lastFeedId: string | undefined
let lastOrder: Idea[] | undefined
let lastInterests: string[] | undefined
const batchSize = 10

function orderFeed(prefix: Idea[] = []) {
  const { weights } = readLocal()
  const score = (idea: Idea) => {
    return idea.topics.reduce((total, slug) => total + (weights[slug] ?? 0), 0) / Math.max(1, idea.topics.length)
  }
  const present = new Set(prefix.map(idea => idea.id))
  const pending = ideas.filter(idea => !present.has(idea.id)).sort((a, b) => score(b) - score(a))
  const ordered = [...prefix]
  let lastQuestion = prefix.map(idea => idea.card_type).lastIndexOf('pergunta')
  if (lastQuestion < 0) lastQuestion = -10
  while (pending.length && ordered.length < prefix.length + batchSize) {
    const allowed = (idea: Idea) => idea.card_type !== 'pergunta' || ordered.length - lastQuestion >= 10
    const previous = ordered.at(-1)
    const distinct = pending.findIndex(idea => allowed(idea) && (!previous || sourceLabel(idea) !== sourceLabel(previous)))
    const index = distinct === -1 ? pending.findIndex(allowed) : distinct
    if (index === -1) break
    const [idea] = pending.splice(index, 1)
    if (idea.card_type === 'pergunta') lastQuestion = ordered.length
    ordered.push(idea)
  }
  return ordered.length === prefix.length ? prefix : ordered
}

function currentDeck() {
  const { interests, recent } = readLocal()
  if (lastInterests !== interests) {
    lastInterests = interests
    lastFeedId = recent[0]
    lastOrder = undefined
  }
  if (!navigator.onLine) return recent.flatMap(id => ideaById.get(id) ?? [])
  if (!lastOrder) {
    lastOrder = orderFeed()
    while (lastFeedId && !lastOrder.some(idea => idea.id === lastFeedId)) {
      const next = orderFeed(lastOrder)
      if (next === lastOrder) break
      lastOrder = next
    }
  }
  return lastOrder
}

function motionBehavior(): ScrollBehavior {
  return window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth'
}

interface ActionProps {
  icon: IconName
  label: string
  pressed?: boolean
  disabled?: boolean
  onClick?: () => void
}

function Action({ icon, label, pressed, disabled, onClick }: ActionProps) {
  return (
    <button
      type="button" className={`fa-btn fa-btn-icon ${pressed ? 'is-brasa' : ''}`}
      aria-label={label} aria-pressed={pressed} title={label} disabled={disabled} onClick={onClick}
    >
      <Icon name={icon} size={21}/>
    </button>
  )
}

interface FeedSlideProps {
  idea: Idea
  active: boolean
  onTap: () => void
  onLike: (toggle: boolean) => void
  onSave: (toggle: boolean) => void
  onShare: () => void
  onThread: () => void
}

function FeedSlide({ idea, active, onTap, onLike, onSave, onShare, onThread }: FeedSlideProps) {
  const { liked, saved } = useLocal()
  const cardGesture = useRef<HTMLDivElement>(null)
  const contact = useRef<{ x: number; y: number; timer: number; held: boolean } | null>(null)
  const tap = useRef<{ x: number; y: number; time: number } | null>(null)
  const tapTimer = useRef<number | undefined>(undefined)
  const [pulse, setPulse] = useState(0)
  const threaded = getThread(idea).length > 0

  function endContact() {
    if (contact.current) window.clearTimeout(contact.current.timer)
    contact.current = null
  }

  useEffect(() => () => {
    endContact()
    window.clearTimeout(tapTimer.current)
  }, [])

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
      window.clearTimeout(tapTimer.current)
      tap.current = null
      onLike(false)
      setPulse(value => value + 1)
      return
    }
    window.clearTimeout(tapTimer.current)
    tap.current = { time: now, x: event.clientX, y: event.clientY }
    tapTimer.current = window.setTimeout(() => {
      tap.current = null
      onTap()
    }, 300)
  }

  return (
    <section className="fa-feed-slide" data-idea-id={idea.id} aria-hidden={!active}>
      <div className="fa-feed-card-gesture" ref={cardGesture}>
        <IdeaCard idea={idea} className="fa-feed-card" onPointerDown={begin} onPointerMove={move}
          onPointerUp={release} onPointerCancel={endContact} onPointerLeave={endContact}
          onContextMenu={event => event.preventDefault()} />
        {pulse > 0 && <span key={pulse} className="fa-feed-spark" aria-hidden="true"><Icon name="curtir" size={48}/></span>}
      </div>
      {active && (
        <div className="fa-feed-actions" role="group" aria-label="Ações da ideia">
          <Action icon="curtir" label="Acender" pressed={liked.includes(idea.id)} onClick={() => {
            onLike(true)
            if (!liked.includes(idea.id)) setPulse(value => value + 1)
          }}/>
          <Action icon="biblioteca" label="Guardar" pressed={saved.includes(idea.id)} onClick={() => onSave(true)}/>
          <Action icon="compartilhar" label="Passar a faísca" onClick={onShare}/>
          <Action icon="aprofundar" label="Aprofundar" disabled={!threaded} onClick={onThread}/>
          <Action icon="ouvir" label="Ouvir" disabled/>
        </div>
      )}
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
          <Action icon="fechar" label="Fechar fio" onClick={onExit}/>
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
          <Action icon="voltar" label={index ? 'Ideia anterior' : 'Voltar ao feed'} onClick={previous}/>
          <button className="fa-btn fa-btn-outline" type="button" onClick={next}>
            {index + 1 === cards.length ? 'Voltar ao feed' : 'Próxima ideia'} <Icon name="avancar" size={17}/>
          </button>
        </div>
      </div>
    </dialog>
  )
}

async function shareIdea(idea: Idea) {
  const text = `${idea.body}\n\n${sourceLabel(idea)}`
  if (navigator.share) {
    await navigator.share({ title: 'Faísca', text })
    return 'Compartilhada'
  }
  await navigator.clipboard.writeText(text)
  return 'Copiada para compartilhar'
}

export default function Feed({ navVisible, onToggleNav, onHideNav, onSessionLimit }: FeedProps) {
  const [deck, setDeck] = useState(currentDeck)
  const [offline, setOffline] = useState(!navigator.onLine)
  const [activeId, setActiveId] = useState(() => deck.find(idea => idea.id === lastFeedId)?.id ?? deck[0]?.id)
  const [thread, setThread] = useState<Idea | null>(null)
  const [message, setMessage] = useState('')
  const [shared, setShared] = useState<Idea | null>(null)
  const toastTimer = useRef<number | undefined>(undefined)
  const viewport = useRef<HTMLDivElement>(null)
  const openedFrom = useRef<HTMLElement | null>(null)
  const active = useRef<string | undefined>(activeId)
  const reading = useRef<{ idea: Idea; started: number } | null>(null)
  const pauseReading = useRef(false)
  const initialScroll = useRef(false)
  const onHide = useRef(onHideNav)
  const onLimit = useRef(onSessionLimit)
  onHide.current = onHideNav
  onLimit.current = onSessionLimit

  function endReading() {
    if (!reading.current) return
    const { idea, started } = reading.current
    reading.current = null
    track(idea, 'view', Math.round(performance.now() - started))
  }

  function beginReading(id: string | undefined) {
    if (!id || document.hidden || pauseReading.current || reading.current?.idea.id === id) return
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

  useLayoutEffect(() => {
    const index = deck.findIndex(idea => idea.id === lastFeedId)
    slideTo(Math.max(0, index), 'auto')
  }, [offline])

  useEffect(() => {
    function syncConnection() {
      endReading()
      setOffline(!navigator.onLine)
      setDeck(currentDeck())
    }
    window.addEventListener('online', syncConnection)
    window.addEventListener('offline', syncConnection)
    return () => {
      window.removeEventListener('online', syncConnection)
      window.removeEventListener('offline', syncConnection)
    }
  }, [])

  useEffect(() => {
    const lane = viewport.current
    if (!lane) return
    const io = new IntersectionObserver(entries => {
      const visible = entries.find(entry => entry.intersectionRatio >= 0.6)
      if (visible) {
        const id = (visible.target as HTMLElement).dataset.ideaId
        if (!id) return
        const changed = Boolean(active.current) && active.current !== id
        if (changed && initialScroll.current) {
          touchSession()
          onHide.current?.()
        }
        initialScroll.current = true
        active.current = id
        lastFeedId = id
        setActiveId(id)
        beginReading(id)
        const index = deck.findIndex(idea => idea.id === id)
        if (navigator.onLine && index >= deck.length - 4 && index >= 0) {
          const next = orderFeed(deck)
          if (next !== deck) {
            lastOrder = next
            setDeck(next)
          }
        }
      } else if (entries.some(entry => (entry.target as HTMLElement).dataset.ideaId === reading.current?.idea.id)) {
        endReading()
      }
    }, { root: lane, threshold: 0.6 })

    for (const slide of Array.from(lane.querySelectorAll('[data-idea-id]'))) io.observe(slide)
    return () => io.disconnect()
  }, [deck])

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

  function toast(text: string) {
    setMessage(text)
    window.clearTimeout(toastTimer.current)
    toastTimer.current = window.setTimeout(() => setMessage(''), 1800)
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
      toast('Removida da biblioteca')
      return
    }
    track(idea, 'save')
    toast('Guardada')
  }

  async function share(idea: Idea) {
    touchSession()
    try {
      const result = await shareIdea(idea)
      track(idea, 'share')
      toast(result)
    } catch (error) {
      if (!(error instanceof DOMException && error.name === 'AbortError')) setShared(idea)
    }
  }

  function openThread(idea: Idea) {
    touchSession()
    openedFrom.current = document.activeElement instanceof HTMLElement ? document.activeElement : null
    pauseReading.current = true
    endReading()
    track(idea, 'thread_open')
    setThread(idea)
  }

  function closeThread() {
    touchSession()
    pauseReading.current = false
    setThread(null)
    beginReading(active.current)
    window.requestAnimationFrame(() => openedFrom.current?.focus({ preventScroll: true }))
  }

  const index = deck.findIndex(idea => idea.id === activeId)

  function onFeedKeyDown(event: KeyboardEvent) {
    if (event.key === 'ArrowDown' || event.key === 'ArrowUp') {
      event.preventDefault()
      slideTo(index + (event.key === 'ArrowDown' ? 1 : -1))
    }
  }

  return (
    <main className="fa-feed">
      <header className="fa-feed-header">
        <div className="fa-feed-header-row">
          <Brand/>
          <button type="button" className="fa-btn fa-btn-icon fa-feed-menu" aria-pressed={navVisible}
            aria-label={navVisible ? 'Ocultar navegação' : 'Mostrar navegação'} onClick={onToggleNav}>
            <Icon name="menu" size={21}/>
          </button>
        </div>
        {offline && <p className="fa-feed-offline" role="status">Sem conexão: mostrando ideias recentes.</p>}
      </header>
      <div ref={viewport} className="fa-feed-viewport" aria-label="Feed de ideias" tabIndex={0} onKeyDown={onFeedKeyDown}>
        {deck.map(idea => (
          <FeedSlide key={idea.id} idea={idea} active={idea.id === activeId}
            onTap={() => { if (!navVisible) onToggleNav() }} onLike={toggle => like(idea, toggle)}
            onSave={toggle => save(idea, toggle)} onShare={() => void share(idea)} onThread={() => openThread(idea)}/>
        ))}
        {!deck.length && <p className="fa-feed-empty">As ideias que você abrir ficam disponíveis aqui quando estiver sem conexão.</p>}
      </div>
      {deck.length > 1 && (
        <div className="fa-feed-foot">
          {index < deck.length - 1 ? (
            <button className="fa-btn fa-btn-ghost" type="button" onClick={() => slideTo(index + 1)}>
              Próxima ideia <Icon name="seta-baixo" size={17}/>
            </button>
          ) : (
            <button className="fa-btn fa-btn-ghost" type="button" onClick={() => slideTo(0, 'auto')}>Voltar ao início</button>
          )}
        </div>
      )}
      <div className="fa-feed-toast-region" role="status">
        {message && <span className="fa-feed-toast"><Icon name="check" size={18}/>{message}</span>}
      </div>
      {thread && <Thread initial={thread} onExit={closeThread}/>}
      {shared && <ShareFallback idea={shared} onExit={() => setShared(null)}/>}
    </main>
  )
}

function ShareFallback({ idea, onExit }: { idea: Idea; onExit: () => void }) {
  const dialog = useRef<HTMLDialogElement>(null)
  useLayoutEffect(() => { dialog.current?.showModal() }, [])
  return (
    <dialog ref={dialog} className="fa-share-fallback" aria-labelledby="fa-share-title" onClose={onExit}>
      <h2 id="fa-share-title">Passar a faísca</h2>
      <label htmlFor="fa-share-text">Copie a ideia para compartilhar.</label>
      <textarea id="fa-share-text" readOnly value={`${idea.body}\n\n${sourceLabel(idea)}`}
        onFocus={event => event.currentTarget.select()}/>
      <button className="fa-btn fa-btn-outline" type="button" onClick={onExit}>Fechar</button>
    </dialog>
  )
}
