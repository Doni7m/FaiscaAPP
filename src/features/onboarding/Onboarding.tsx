import { useRef, useState } from 'react'
import { useDrag } from '@use-gesture/react'
import { Link } from 'react-router-dom'
import { Brand, Icon, Mark } from '../../components/Icons'
import { Button } from '../../components/Button'
import { InstallButton } from '../../components/InstallButton'
import { topics } from '../../lib/data'

const prompts: Record<string, string> = {
  filosofia: 'Que perguntas mudam o jeito como você vê o dia?',
  estoicismo: 'O que está nas suas mãos quando o dia sai do plano?',
  psicologia: 'Por que a nossa memória muda a cada vez que lembramos?',
  historia: 'Como era atravessar o mundo antes de existir um mapa confiável?',
  ciencia: 'Por que a Lua muda de forma ao longo do mês?',
  mecanica: 'O que transforma energia em movimento dentro de um carro?',
  'carros-e-motores': 'O que a frenagem de um carro elétrico devolve à bateria?',
  dinheiro: 'O que muda quando você pensa em dinheiro como tempo?',
  negocios: 'Por que algumas ideias de negócio funcionam só em certos lugares?',
  comunicacao: 'Uma pausa pode mudar o sentido de uma conversa?',
  habitos: 'O que faz uma tarefa pequena caber em quase todo dia?',
  'fe-e-espiritualidade': 'Que espaço o silêncio pode ter no meio da rotina?',
  'saude-do-corpo': 'Como o corpo reconhece que está chegando a hora de dormir?',
  natureza: 'Como os seres vivos se orientam quando a noite cai?',
  tecnologia: 'O que acontece quando a câmera reconhece um código QR?',
  arte: 'O que muda quando você olha de perto para uma pincelada?',
  linguas: 'Por que algumas palavras viajam de uma língua para outra?',
  'curiosidades-do-dia-a-dia': 'De onde vem aquele cheiro de chuva no chão seco?',
}

export function Onboarding({ onAnswer }: { onAnswer: (answers: Record<string, boolean>) => void }) {
  const answers = useRef<Record<string, boolean>>({})
  const steps = useRef(0)
  const [index, setIndex] = useState(0)
  const [offset, setOffset] = useState(0)
  const [dragging, setDragging] = useState(false)
  const topic = topics[index]

  function answer(interested: boolean) {
    if (steps.current !== index) return
    answers.current[topic.slug] = interested
    steps.current += 1
    if (steps.current === topics.length) {
      onAnswer(answers.current)
    } else {
      setIndex(steps.current)
    }
  }

  const bind = useDrag(({ down, last, movement: [x] }) => {
    setDragging(down)
    setOffset(down ? x : 0)
    if (last && Math.abs(x) >= 65) answer(x > 0)
  }, { axis: 'x', filterTaps: true, bounds: { left: -145, right: 145 } })

  return (
    <main className="fa-setup fa-grain">
      <header className="fa-entry-header"><Brand/><span className="fa-meta">2 de 2 · Seus temas</span></header>
      <section className="fa-onboarding">
        <h1>O que acende sua curiosidade?</h1>
        <div className="fa-onboard-stack">
          <div className="fa-card fa-onboard-back far" aria-hidden="true"/>
          <div className="fa-card fa-onboard-back" aria-hidden="true"/>
          <article {...bind()} key={topic.slug} className={`fa-card fa-card-papel fa-onboard-card ${dragging ? 'dragging' : ''}`}
            style={{ transform: `translateX(${offset}px) rotate(${offset / 20 - 2}deg)` }}
            aria-label={topic.name}>
            <div className="fa-card-foot">
              <span className="fa-meta">Tema · {index + 1} de {topics.length}</span>
              <Mark size={32}/>
            </div>
            <div aria-live="polite">
              <h2>{topic.name}</h2>
              <p className="fa-idea">{prompts[topic.slug]}</p>
            </div>
            <span className="fa-tag"><span className="fa-dot"/>{topic.name}</span>
          </article>
        </div>
        <div className="fa-decisions">
          <div className="fa-decision">
            <Button variant="icon" aria-label="Não é pra mim" onClick={() => answer(false)}><Icon name="fechar"/></Button>
            <span>Não é pra mim</span>
          </div>
          <div className="fa-decision">
            <Button variant="icon" className="is-brasa" aria-label="Me interessa" onClick={() => answer(true)}><Icon name="curtir"/></Button>
            <span>Me interessa</span>
          </div>
        </div>
        <p className="fa-help">Arraste para a esquerda ou para a direita.</p>
      </section>
    </main>
  )
}

export function Ready({ interests, onStart }: { interests: string[]; onStart: () => void }) {
  return (
    <main className="fa-setup fa-grain">
      <header className="fa-entry-header"><Brand/></header>
      <section className="fa-ready fa-page">
        <Mark size={76}/>
        <h1>Seu perfil está pronto.</h1>
        {interests.length > 0 ? <>
          <p>Seu feed começa pelos temas que você escolheu e traz descobertas ao longo da leitura.</p>
          <ul className="fa-pill-list">{interests.slice(0, 3).map((interest) =>
            <li key={interest} className="fa-tag"><span className="fa-dot"/>{topics.find((topic) => topic.slug === interest)?.name}</li>)}
          </ul>
        </> : <p>Seu feed começa com ideias de vários temas.</p>}
        <div className="fa-ready-actions">
          <Button onClick={onStart}>Abrir meu feed<Icon name="seta-baixo"/></Button>
          <InstallButton/>
          <Link to="/perfil" className="fa-btn fa-btn-ghost">Ver meu perfil</Link>
        </div>
      </section>
    </main>
  )
}
