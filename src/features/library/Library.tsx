import { useState } from 'react'
import { Button } from '../../components/Button'
import { Chip } from '../../components/Chip'
import { Icon } from '../../components/Icons'
import { IdeaCard } from '../../components/IdeaCard'
import { PageHeader } from '../../components/PageHeader'
import { topics, type Idea } from '../../lib/data'

export function Library({ saved }: { saved: Idea[] }) {
  const [filter, setFilter] = useState<string | null>(null)
  const [selected, setSelected] = useState<Idea | null>(null)
  const filters = topics.filter(({ slug }) => saved.some((idea) => idea.topics.includes(slug)))
  const visible = filter ? saved.filter((idea) => idea.topics.includes(filter)) : saved

  if (selected) {
    return <main className="fa-page fa-library-detail">
      <Button variant="ghost" onClick={() => setSelected(null)}><Icon name="voltar"/>Biblioteca</Button>
      <IdeaCard idea={selected}/>
      {selected.source.url && <a className="fa-btn fa-btn-outline" href={selected.source.url} target="_blank" rel="noreferrer">Consultar a fonte</a>}
    </main>
  }

  return <main className="fa-page">
    <PageHeader title="Biblioteca"/>
    {saved.length === 0 ? <div className="fa-empty">
      <Icon name="biblioteca" size={36}/>
      <p>Segure uma ideia no feed para guardá-la aqui.</p>
    </div> : <>
      <div className="fa-chips" aria-label="Filtrar por tema">
        <Chip pressed={!filter} onClick={() => setFilter(null)}>Todas</Chip>
        {filters.map(({ slug, name }) => <Chip key={slug} pressed={filter === slug} onClick={() => setFilter(slug)}>{name}</Chip>)}
      </div>
      <ul className="fa-library-list">
        {visible.map((idea) => <li key={idea.id}>
          <button className="fa-library-item" type="button" onClick={() => setSelected(idea)}>
            <span className="fa-meta">{idea.source.title}</span>
            <span className="fa-idea">{idea.body}</span>
            <Icon name="avancar" size={20}/>
          </button>
        </li>)}
      </ul>
    </>}
  </main>
}
