import { useState } from 'react'
import { Link, useLocation } from 'react-router-dom'
import { Brand, Mark, Wordmark } from '../../components/Icons'
import { Button } from '../../components/Button'
import { IdeaCard } from '../../components/IdeaCard'
import { InstallButton } from '../../components/InstallButton'
import { ideas } from '../../lib/data'
import { signInWithGoogle, supabase } from '../../lib/supabase'

export function Splash() {
  return (
    <main className="fa-splash fa-grain" data-theme="dark" aria-busy="true">
      <div className="fa-splash-center">
        <div className="fa-loader"><span className="halo"/><Mark size={128}/></div>
        <Wordmark/>
      </div>
      <p className="fa-meta">Acendendo ideias…</p>
    </main>
  )
}

export function Entry({ onEnter }: { onEnter: () => void }) {
  const { hash, search } = useLocation()
  const callbackError = new URLSearchParams(hash.slice(1) || search).has('error')
  const [error, setError] = useState(callbackError ? 'Não foi possível concluir o login do Google. Tente novamente.' : '')
  const [connecting, setConnecting] = useState(false)
  async function google() {
    setError('')
    setConnecting(true)
    try {
      await signInWithGoogle()
    } catch {
      setError('Não foi possível abrir o login do Google. Tente novamente.')
      setConnecting(false)
    }
  }
  const first = ideas.find((idea) => idea.id === 'esto-brevidade-vida') ?? ideas.find((idea) => idea.card_type === 'ideia') ?? ideas[0]
  const mechanics = ideas.find((idea) => idea.card_type === 'curiosidade' && idea.topics.includes('mecanica')) ?? ideas[1]
  return (
    <main className="fa-entry fa-grain">
      <header className="fa-entry-header">
        <Brand/>
        <InstallButton variant="outline" compact/>
      </header>
      <div className="fa-entry-main">
        {first && <div className="fa-entry-deck" aria-label="Exemplos do feed">
          <div className="fa-entry-motif" aria-hidden="true"><Mark size={340}/></div>
          {mechanics && <article className="fa-card fa-entry-rear" aria-label={mechanics.title}>
            <span className="fa-meta">Curiosidade · Mecânica</span>
            <p className="fa-idea">{mechanics.title}</p>
          </article>}
          <IdeaCard idea={first} compact className="fa-entry-front"/>
        </div>}
        <div className="fa-entry-copy">
          <h1>Role o feed.<br/>Saia com <em>repertório.</em></h1>
          <p>Ideias de livros, pensadores e curiosidades do dia a dia. Uma por tela, sem anúncios.</p>
          <div className="fa-entry-actions">
            {supabase && <Button variant="papel" disabled={connecting} onClick={() => void google()}>
              <span className="fa-g" aria-hidden="true">G</span>{connecting ? 'Abrindo o Google…' : 'Continuar com Google'}
            </Button>}
            <Button variant={supabase ? 'outline' : 'papel'} onClick={onEnter}>Experimentar sem conta</Button>
          </div>
          {error && <p className="fa-error" role="alert">{error}</p>}
        </div>
      </div>
      <footer className="fa-entry-footer">
        <p>{supabase ? 'Com o Google, seus temas e preferências ficam salvos na sua conta.' : 'Suas preferências ficam neste aparelho.'}</p>
        <nav aria-label="Informações"><Link to="/termos">Termos</Link><Link to="/privacidade">Privacidade</Link></nav>
      </footer>
    </main>
  )
}
