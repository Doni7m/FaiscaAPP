import { Link } from 'react-router-dom'
import { Brand, Icon, Mark, Wordmark } from '../../components/Icons'
import { Button } from '../../components/Button'
import { IdeaCard } from '../../components/IdeaCard'
import { ideas } from '../../lib/data'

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
  const first = ideas[0]
  const mechanics = ideas.find((idea) => idea.card_type === 'curiosidade' && idea.topics.includes('mecanica')) ?? ideas[1]
  return (
    <main className="fa-entry fa-grain">
      <header className="fa-entry-header">
        <Brand/>
        <span className="fa-meta fa-preview"><span className="fa-dot"/>Prévia local</span>
      </header>
      <div className="fa-entry-main">
        <div className="fa-entry-deck" aria-label="Exemplos do feed">
          <div className="fa-entry-motif" aria-hidden="true"><Mark size={340}/></div>
          <article className="fa-card fa-entry-rear" aria-label={`${mechanics.source.author} · ${mechanics.source.title}`}>
            <span className="fa-meta">Curiosidade · Mecânica</span>
            <p className="fa-idea">{mechanics.body}</p>
          </article>
          <IdeaCard idea={{ ...first, body: 'Algumas horas somem sem que ninguém tome seu tempo.' }} className="fa-entry-front"/>
        </div>
        <div className="fa-entry-copy">
          <h1>Role o feed.<br/>Saia com <em>repertório.</em></h1>
          <p>Ideias de livros, pensadores e curiosidades do dia a dia. Uma por tela, sem anúncios.</p>
          <div className="fa-entry-actions">
            <Button variant="papel" onClick={onEnter}><span className="fa-g" aria-hidden="true">G</span>Continuar com Google</Button>
            <Button variant="outline" onClick={onEnter}><Icon name="email"/>Receber link de acesso por e-mail</Button>
          </div>
          <p className="fa-help">Os dois botões abrem o acesso de teste.</p>
        </div>
      </div>
      <footer className="fa-entry-footer">
        <p>Sem senha guardada. Seus dados ficam no aparelho.</p>
        <nav aria-label="Informações"><Link to="/termos">Termos</Link><Link to="/privacidade">Privacidade</Link></nav>
      </footer>
    </main>
  )
}
