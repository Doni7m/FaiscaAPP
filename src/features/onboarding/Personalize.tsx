import { useEffect, useRef, useState } from 'react'
import { Link } from 'react-router-dom'
import { Button } from '../../components/Button'
import { Brand, Icon } from '../../components/Icons'
import {
  genderOptions, questionnaireVersion, scorePersonality, sexOptions, skippedPersonality, statements, traits,
  type GenderIdentity, type Personalization, type SexAtBirth, type TraitScores,
} from '../../lib/personality'
import './personalize.css'

const ratings = [
  'Não me descreve nada',
  'Me descreve pouco',
  'Me descreve em parte',
  'Me descreve bem',
  'Me descreve muito bem',
]

export function PersonalitySummary({ scores }: { scores: TraitScores }) {
  return <ul className="fa-traits">
    {traits.map(({ name, description }, index) => (
      <li key={name}>
        <span>{name}</span>
        <meter min={0} max={16} value={scores[index]} aria-label={name} aria-valuetext={`${scores[index]} de 16`}/>
        <small>{description}</small>
      </li>
    ))}
  </ul>
}

export function Personalize({ existing, editing, hasInterests, onComplete }: {
  existing: Personalization | null
  editing: boolean
  hasInterests: boolean
  onComplete: (profile: Personalization) => void
}) {
  const [step, setStep] = useState(-1)
  const [answers, setAnswers] = useState<number[]>([])
  const [gender, setGender] = useState<GenderIdentity | ''>(existing?.gender ?? '')
  const [sex, setSex] = useState<SexAtBirth | ''>(existing?.sex ?? '')
  const [status, setStatus] = useState('')
  const activeTitle = useRef<HTMLHeadingElement>(null)
  const intro = step < 0
  const item = statements[step]
  const demographics = step === statements.length
  const nextLabel = hasInterests ? 'Abrir meu feed' : 'Continuar para os temas'

  useEffect(() => {
    if (step >= 0) activeTitle.current?.focus()
  }, [step])

  function submit(includeDemographics: boolean) {
    const scores = scorePersonality(answers)
    if (!scores) {
      setStatus('Revise as respostas para concluir seu perfil.')
      setStep(0)
      return
    }
    onComplete({
      version: questionnaireVersion,
      scores,
      gender: (includeDemographics && gender) || null,
      sex: (includeDemographics && sex) || null,
    })
  }

  return <main className={`fa-setup fa-personalize ${intro ? '' : 'is-responding'}`}>
    <header className="fa-entry-header">
      <Brand/>
      {editing ? <Link className="fa-btn fa-btn-ghost fa-btn-sm" to="/perfil">Voltar ao perfil</Link>
        : <span className="fa-meta">1 de 2 · Seu jeito</span>}
    </header>
    <div className="fa-personalize-layout">
      <section className="fa-personalize-intro" aria-label="Sobre a personalização">
        <h1>Seu jeito de <em>descobrir.</em></h1>
        <p>Suas respostas ajudam o Faísca a sugerir formatos de leitura para você.</p>
        {intro && <div className="fa-personalize-factors">
          {traits.map(({ name }) => <span key={name} className="fa-tag"><span className="fa-dot"/>{name}</span>)}
        </div>}
      </section>
      {intro && <section className="fa-personalize-panel fa-quiz-welcome">
        <span className="fa-meta">20 afirmações · cerca de 3 min</span>
        <h2>O que mais descreve você?</h2>
        <p>Responda pensando em como você costuma agir no dia a dia.</p>
        <p className="fa-quiz-note">Adaptação do Mini-IPIP em português para uso editorial.</p>
        <div className="fa-quiz-actions">
          <Button onClick={() => setStep(0)}>Começar questionário <Icon name="avancar" size={17}/></Button>
          {!editing && <Button variant="ghost" onClick={() => onComplete(skippedPersonality())}>
            {hasInterests ? 'Pular para o feed' : 'Pular para os temas'}
          </Button>}
        </div>
      </section>}
      {item && <form className="fa-personalize-panel" onSubmit={event => {
        event.preventDefault()
        if (answers[step]) setStep(step + 1)
      }}>
        <div className="fa-quiz-progress">
          <span className="fa-meta">Pergunta {step + 1} de {statements.length}</span>
          <progress aria-label="Progresso do questionário" value={step + 1} max={statements.length}/>
        </div>
        <h2 id="faisca-statement" ref={activeTitle} tabIndex={-1}>{item.text}</h2>
        <fieldset className="fa-quiz-ratings" aria-labelledby="faisca-statement">
          <legend className="fa-sr-only">Quanto a afirmação descreve você?</legend>
          {ratings.map((rating, index) => (
            <label key={rating}>
              <input type="radio" name="rating" value={index + 1} checked={answers[step] === index + 1}
                onChange={() => setAnswers(previous => {
                  const next = [...previous]
                  next[step] = index + 1
                  return next
                })}/>
              <span>{rating}</span>
            </label>
          ))}
        </fieldset>
        {status && <p role="alert" className="fa-quiz-note">{status}</p>}
        <div className="fa-quiz-actions">
          <Button variant="ghost" onClick={() => setStep(step - 1)}><Icon name="voltar" size={17}/> Voltar</Button>
          <Button type="submit" disabled={!answers[step]}>{step + 1 === statements.length ? 'Finalizar respostas' : 'Próxima'} <Icon name="avancar" size={17}/></Button>
        </div>
        {!editing && <Button className="fa-quiz-skip" variant="ghost" onClick={() => onComplete(skippedPersonality())}>Pular questionário</Button>}
      </form>}
      {demographics && <form className="fa-personalize-panel" onSubmit={event => {
        event.preventDefault()
        submit(true)
      }}>
        <span className="fa-meta">Opcional</span>
        <h2 ref={activeTitle} tabIndex={-1}>Sobre você</h2>
        <p>Você pode deixar esses campos em branco. Gênero e sexo ficam no seu perfil. Os temas do feed seguem suas escolhas de leitura.</p>
        <label className="fa-quiz-select">
          Identidade de gênero
          <select value={gender} onChange={event => setGender(event.target.value as GenderIdentity | '')}>
            <option value="">Prefiro não informar</option>
            {genderOptions.map(([value, label]) => <option key={value} value={value}>{label}</option>)}
          </select>
        </label>
        <label className="fa-quiz-select">
          Sexo registrado ao nascer
          <select value={sex} onChange={event => setSex(event.target.value as SexAtBirth | '')}>
            <option value="">Prefiro não informar</option>
            {sexOptions.map(([value, label]) => <option key={value} value={value}>{label}</option>)}
          </select>
        </label>
        <div className="fa-quiz-actions">
          <Button variant="ghost" onClick={() => setStep(step - 1)}><Icon name="voltar" size={17}/> Voltar</Button>
          <Button type="submit">{editing ? 'Salvar perfil' : nextLabel} <Icon name="avancar" size={17}/></Button>
        </div>
        {(gender || sex) && <Button className="fa-quiz-skip" variant="ghost" onClick={() => submit(false)}>Salvar sem esses dados</Button>}
      </form>}
    </div>
    <footer className="fa-personalize-footer">
      <Link to="/privacidade" target="_blank" rel="noopener">Privacidade</Link>
    </footer>
  </main>
}
