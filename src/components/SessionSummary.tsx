import { useEffect, useRef } from 'react'
import { Button } from './Button'
import { Icon, Mark } from './Icons'

export type SessionStats = { ideas: number; minutes: number; saved: number }

export function SessionSummary({ stats, onClose, onLibrary, onContinue }: {
  stats: SessionStats
  onClose: () => void
  onLibrary: () => void
  onContinue: () => void
}) {
  const dialog = useRef<HTMLDialogElement>(null)
  useEffect(() => { dialog.current?.showModal() }, [])
  return <dialog className="fa-dialog fa-summary" ref={dialog} aria-labelledby="summary-title"
    onCancel={(event) => { event.preventDefault(); onClose() }}>
    <div className="fa-summary-top"><Mark size={46}/><Button variant="icon" aria-label="Fechar placar" onClick={onClose}><Icon name="fechar"/></Button></div>
    <h2 id="summary-title">Bom proveito.</h2>
    <p>Isso é o que você levou hoje.</p>
    <div className="fa-stats">
      <div className="fa-stat"><b>{stats.ideas}</b><span>ideias lidas</span></div>
      <div className="fa-stat"><b>{new Intl.NumberFormat('pt-BR', { maximumFractionDigits: 1 }).format(stats.minutes)}</b><span>minutos</span></div>
      <div className="fa-stat"><b>{stats.saved}</b><span>guardadas</span></div>
    </div>
    <div className="fa-dialog-actions">
      <Button onClick={onLibrary}>Ver guardadas</Button>
      <Button variant="ghost" onClick={onContinue}>Continuar lendo</Button>
    </div>
  </dialog>
}
