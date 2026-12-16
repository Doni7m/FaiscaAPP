import { Icon } from '../../components/Icons'
import { PageHeader } from '../../components/PageHeader'
import { getWeek, type LocalState } from '../../lib/local'

const dayLabels = { done: 'meta cumprida', today: 'em andamento', past: 'sem meta cumprida', future: 'ainda não começou' }

export function Streak({ state }: { state: LocalState }) {
  const { days, streak, todayCount } = getWeek(state)
  const goal = state.dailyGoal
  return <main className="fa-page">
    <PageHeader title="Ofensiva"/>
    <div className="fa-progress-panel">
      <div className="fa-streak"><Icon name="ofensiva" size={20}/>{streak} {streak === 1 ? 'dia' : 'dias'} de ofensiva</div>
      <h2>Esta semana</h2>
      <ul className="fa-week">
        {days.map((day) => <li key={day.key}
          className={`fa-day ${day.status === 'done' ? 'on' : day.status} ${day.today ? 'today' : ''}`}>
          <span className="fa-ring" aria-hidden="true"/>
          <span><span className="fa-sr-only">{day.today ? 'Hoje, ' : ''}</span>{day.label}<span className="fa-sr-only">, {dayLabels[day.status]}</span></span>
        </li>)}
      </ul>
      <p>Um dia conta quando você lê {goal} ideias.</p>
      <p className="fa-help">Hoje · {todayCount} de {goal} ideias</p>
    </div>
  </main>
}
