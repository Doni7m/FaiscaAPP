import { useEffect, useLayoutEffect, useRef, useState, type HTMLAttributes, type ReactNode } from 'react'
import { createPortal } from 'react-dom'
import { cacheCardAudio, cardAudioUrl, playCardAudio, setCardPlaybackState, stopCardAudio } from '../lib/cardAudio'
import { cardTypeLabel, type Idea, type IdeaImage, sourceLabel, topicName } from '../lib/data'
import { rememberIdea } from '../lib/local'
import { stopSpeaking } from '../lib/speech'
import { Icon } from './Icons'

type IdeaCardProps = HTMLAttributes<HTMLElement> & {
  idea: Idea
  variant?: 'papel' | 'dark' | 'brasa'
  /** Only the headline, for decorative previews. */
  compact?: boolean
  onOpenDetail?: () => void
  discoveryLabel?: string
  actions?: ReactNode
}

export function cardTone(idea: Idea) {
  return idea.card_type === 'curiosidade' ? 'dark' : idea.card_type === 'pergunta' ? 'brasa' : 'papel'
}

export function IdeaCard({ idea, variant, compact, onOpenDetail, discoveryLabel, actions, className = '', ...props }: IdeaCardProps) {
  const [detail, setDetail] = useState(false)
  const tone = variant ?? cardTone(idea)
  const source = sourceLabel(idea)
  const hasDetail = !compact && Boolean(idea.explanation || idea.example || idea.original_excerpt || idea.practice)
  return (
    <article {...props} aria-label={idea.title} className={`fa-card ${tone === 'dark' ? '' : 'fa-card-' + tone} ${className}`}>
      {idea.image && !compact && (
        <figure className="fa-card-image">
          <img src={idea.image.url} alt="" width={idea.image.width} height={idea.image.height}
            loading="lazy" decoding="async" draggable={false}/>
          <figcaption>{imageCredit(idea.image)}</figcaption>
        </figure>
      )}
      <header className="fa-card-source">
        {discoveryLabel && <span className="fa-card-discovery"><Icon name="curtir" size={14}/>{discoveryLabel}</span>}
        <span className="fa-meta">{cardTypeLabel(idea)} · {source}</span>
        {idea.reference && !compact && <span className="fa-card-reference">{idea.reference}</span>}
      </header>
      <div className="fa-card-copy">
        <h2 className="fa-idea">{idea.title}</h2>
        {!compact && <p className="fa-body fa-card-summary">{idea.body}</p>}
        {!compact && idea.practice && (
          <div className="fa-card-practice">
            <span className="fa-meta">Na prática</span>
            <p>{idea.practice}</p>
          </div>
        )}
      </div>
      <footer className="fa-card-foot">
        <span className="fa-tag"><span className="fa-dot"/>{topicName(idea.topics[0])}</span>
        {hasDetail && (
          <button type="button" className="fa-card-more" onClick={() => { onOpenDetail?.(); setDetail(true) }}>
            Entender a fundo <Icon name="avancar" size={16}/>
          </button>
        )}
      </footer>
      {actions}
      {detail && <IdeaDetail idea={idea} onExit={() => setDetail(false)}/>}
    </article>
  )
}

function imageCredit(image: IdeaImage) {
  return `${image.credit} · ${image.license}`
}

/** The full lesson: explanation, example, original text, practice and a question. */
export function IdeaReading({ idea, heading: Heading = 'h2' }: { idea: Idea; heading?: 'h1' | 'h2' }) {
  useEffect(() => { rememberIdea(idea) }, [idea])
  const paragraphs = (idea.explanation ?? '').split(/\n{2,}/).filter(Boolean)
  const url = cardAudioUrl(idea)
  return (
    <div className="fa-reading">
      <p className="fa-meta">{cardTypeLabel(idea)} · {idea.topics.map(topicName).join(' · ')}</p>
      <Heading className="fa-reading-title">{idea.title}</Heading>
      {url && <ReadingAudio key={url} url={url} title={idea.title}/>}
      {idea.image && (
        <figure className="fa-reading-image">
          <img src={idea.image.url} alt={idea.image.alt} width={idea.image.width} height={idea.image.height}
            loading="lazy" decoding="async"/>
          <figcaption>
            <span>{idea.image.alt}</span>
            <a className="fa-meta" href={idea.image.page} target="_blank" rel="noreferrer">
              Imagem: {imageCredit(idea.image)} · Wikimedia Commons
            </a>
          </figcaption>
        </figure>
      )}
      <p className="fa-reading-lede">{idea.body}</p>
      {paragraphs.map((paragraph, index) => <p key={index}>{paragraph}</p>)}
      {idea.original_excerpt && (
        <figure className="fa-reading-excerpt">
          <blockquote>“{idea.original_excerpt}”</blockquote>
          <figcaption className="fa-meta">{idea.source.author} · {idea.reference ?? idea.source.title}</figcaption>
        </figure>
      )}
      {idea.example && (
        <section className="fa-reading-box">
          <h3 className="fa-meta">Exemplo</h3>
          <p>{idea.example}</p>
        </section>
      )}
      {idea.practice && (
        <section className="fa-reading-box fa-reading-practice">
          <h3 className="fa-meta">Na prática</h3>
          <p>{idea.practice}</p>
        </section>
      )}
      {idea.question && (
        <section className="fa-reading-question">
          <h3 className="fa-meta">Para pensar</h3>
          <p>{idea.question}</p>
        </section>
      )}
      <footer className="fa-reading-source">
        <h3 className="fa-meta">Fonte</h3>
        <p>
          {sourceLabel(idea)}{idea.reference ? ` — ${idea.reference}` : ''}
          {idea.source.public_domain && <span className="fa-reading-pd"> · domínio público</span>}
        </p>
        {idea.source.url && <a href={idea.source.url} target="_blank" rel="noreferrer">Consultar a fonte</a>}
      </footer>
    </div>
  )
}

function ReadingAudio({ url, title }: { url: string; title: string }) {
  const ref = useRef<HTMLAudioElement>(null)
  const [playing, setPlaying] = useState(false)
  const [failed, setFailed] = useState(false)

  useEffect(() => {
    const player = ref.current
    return () => { if (player) stopCardAudio(player) }
  }, [])

  function updatePlayback(player: HTMLAudioElement, active: boolean) {
    setPlaying(active)
    setCardPlaybackState(player, active)
  }

  function toggle() {
    const player = ref.current
    if (!player) return
    if (!player.paused) {
      player.pause()
      return
    }
    setFailed(false)
    stopSpeaking()
    // Start playback inside the click so Safari can use the user gesture.
    void playCardAudio(player, url, title).catch(error => {
      if (error?.name !== 'AbortError') setFailed(true)
    })
    void cacheCardAudio(url)
  }

  return <>
    <audio ref={ref} crossOrigin="anonymous" preload="none"
      onPlay={event => updatePlayback(event.currentTarget, true)}
      onPause={event => updatePlayback(event.currentTarget, false)}
      onEnded={event => {
        updatePlayback(event.currentTarget, false)
        stopCardAudio(event.currentTarget)
      }}/>
    <button type="button" className={`fa-btn fa-btn-sm fa-reading-listen ${playing ? 'is-brasa' : 'fa-btn-outline'}`}
      aria-label={playing ? 'Pausar' : 'Ouvir'} aria-pressed={playing} onClick={toggle}>
      <Icon name="ouvir" size={18}/>{playing ? 'Pausar' : 'Ouvir'}
    </button>
    {failed && <p role="status">Áudio indisponível neste momento.</p>}
  </>
}

function IdeaDetail({ idea, onExit }: { idea: Idea; onExit: () => void }) {
  const ref = useRef<HTMLDialogElement>(null)
  useLayoutEffect(() => { ref.current?.showModal() }, [])
  // Portal: keeps the feed's swipe and long-press listeners away from the reading view.
  return createPortal(
    <dialog ref={ref} className="fa-detail" aria-label={idea.title}
      onCancel={event => { event.preventDefault(); onExit() }}
      onPointerDown={event => event.stopPropagation()} onPointerUp={event => event.stopPropagation()} onContextMenu={event => event.stopPropagation()}>
      <div className="fa-detail-shell">
        <button type="button" className="fa-btn fa-btn-icon fa-detail-close" aria-label="Fechar leitura" onClick={onExit}>
          <Icon name="fechar" size={20}/>
        </button>
        <IdeaReading idea={idea}/>
        <button type="button" className="fa-btn fa-btn-outline fa-btn-block" onClick={onExit}>Fechar leitura</button>
      </div>
    </dialog>,
    document.body,
  )
}
