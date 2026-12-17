import { useEffect } from 'react'
import { Link, useParams } from 'react-router-dom'
import { Brand, Icon } from '../../components/Icons'
import { IdeaReading } from '../../components/IdeaCard'
import { ideaById } from '../../lib/data'

export function SharedIdea() {
  const { ideaId } = useParams()
  const idea = ideaById.get(ideaId ?? '')

  useEffect(() => {
    document.title = idea ? `${idea.title} · Faísca` : 'Ideia indisponível · Faísca'
    return () => { document.title = 'Faísca' }
  }, [idea])

  return <main className="fa-page fa-shared-idea">
    <header className="fa-shared-header">
      <Brand/>
      <Link to="/" className="fa-btn fa-btn-outline fa-btn-sm">Abrir o Faísca <Icon name="avancar" size={16}/></Link>
    </header>
    {idea ? <IdeaReading idea={idea} heading="h1"/> : <div className="fa-empty">
      <h1 className="fa-reading-title">Ideia indisponível</h1>
      <p>Abra o Faísca para explorar outras ideias do catálogo.</p>
    </div>}
  </main>
}
