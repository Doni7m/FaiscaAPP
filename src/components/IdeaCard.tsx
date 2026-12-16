import type { HTMLAttributes } from 'react'
import { type Idea, sourceLabel, topicName } from '../lib/data'

type IdeaCardProps = HTMLAttributes<HTMLElement> & {
  idea: Idea
  variant?: 'papel' | 'dark' | 'brasa'
}

export function IdeaCard({ idea, variant, className = '', ...props }: IdeaCardProps) {
  const tone = variant ?? (idea.card_type === 'curiosidade' ? 'dark' : idea.card_type === 'pergunta' ? 'brasa' : 'papel')
  const source = sourceLabel(idea)
  return (
    <article {...props} aria-label={source} className={`fa-card ${tone === 'dark' ? '' : 'fa-card-' + tone} ${className}`}>
      <header className="fa-card-source">
        <span className="fa-meta">{source}</span>
        {idea.reference && <span className="fa-card-reference">{idea.reference}</span>}
      </header>
      <div className="fa-card-copy">
        <p className="fa-idea">{idea.body}</p>
        {idea.explanation && <p className="fa-body">{idea.explanation}</p>}
      </div>
      <footer className="fa-card-foot">
        <span className="fa-tag"><span className="fa-dot"/>{topicName(idea.topics[0])}</span>
        <span className="fa-draft">Rascunho</span>
      </footer>
    </article>
  )
}
