import { useRef } from 'react'
import { promptInstall, useInstallMode } from '../lib/install'
import { Button } from './Button'
import { Mark } from './Icons'

/** The iOS share glyph (square with an arrow), so the steps match what people see in Safari. */
function ShareGlyph() {
  return <svg className="fa-install-glyph" viewBox="0 0 24 24" width="20" height="20" aria-hidden="true">
    <path d="M12 3v12M8 7l4-4 4 4M7 10H5.5A1.5 1.5 0 0 0 4 11.5v8A1.5 1.5 0 0 0 5.5 21h13a1.5 1.5 0 0 0 1.5-1.5v-8a1.5 1.5 0 0 0-1.5-1.5H17"
      fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round"/>
  </svg>
}

function AddGlyph() {
  return <svg className="fa-install-glyph" viewBox="0 0 24 24" width="20" height="20" aria-hidden="true">
    <rect x="3.5" y="3.5" width="17" height="17" rx="4" fill="none" stroke="currentColor" strokeWidth="1.8"/>
    <path d="M12 8v8M8 12h8" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round"/>
  </svg>
}

export function InstallButton({ variant = 'outline', compact, className = '' }: {
  variant?: 'outline' | 'primary' | 'papel' | 'ghost'
  /** Small pill for headers. */
  compact?: boolean
  className?: string
}) {
  const mode = useInstallMode()
  const dialog = useRef<HTMLDialogElement>(null)
  if (mode === 'installed') return null

  async function install() {
    if (!(await promptInstall())) dialog.current?.showModal()
  }

  return <>
    <Button variant={variant} className={`fa-install-button ${compact ? 'fa-btn-sm fa-install-compact' : ''} ${className}`}
      aria-label={compact ? 'Instalar o Faísca no aparelho' : undefined} onClick={() => void install()}>
      <AddGlyph/>{compact ? 'Instalar app' : 'Instalar o Faísca no aparelho'}
    </Button>
    <dialog ref={dialog} className="fa-dialog fa-install" aria-labelledby="fa-install-title"
      onClick={event => { if (event.target === dialog.current) dialog.current?.close() }}>
      <div className="fa-install-head">
        <span className="fa-install-icon"><Mark size={44}/></span>
        <div>
          <h2 id="fa-install-title">Faísca na tela de início</h2>
          <p>Abre em tela cheia, como um app, e funciona sem internet com as ideias recentes.</p>
        </div>
      </div>
      {mode === 'ios-safari' || mode === 'ios-other' ? (
        <ol className="fa-install-steps">
          <li>
            <span className="fa-install-num">1</span>
            <span>Toque em <b>Compartilhar</b> <ShareGlyph/>{mode === 'ios-safari'
              ? ' na barra do Safari (embaixo ou ao lado do endereço).'
              : ' no menu do navegador, ao lado do endereço.'}</span>
          </li>
          <li>
            <span className="fa-install-num">2</span>
            <span>Role a lista e toque em <b>Adicionar à Tela de Início</b> <AddGlyph/>. Se não aparecer, toque em <b>Mais</b> primeiro.</span>
          </li>
          <li>
            <span className="fa-install-num">3</span>
            <span>Mantenha <b>Abrir como App da Web</b> ativado, se aparecer, e toque em <b>Adicionar</b>.</span>
          </li>
        </ol>
      ) : (
        <ol className="fa-install-steps">
          <li>
            <span className="fa-install-num">1</span>
            <span>Abra o menu do navegador <b>⋮</b> ou o ícone de instalar na barra de endereço.</span>
          </li>
          <li>
            <span className="fa-install-num">2</span>
            <span>Escolha <b>Instalar app</b> ou <b>Adicionar à tela inicial</b>.</span>
          </li>
        </ol>
      )}
      <p className="fa-help">O ícone do Faísca aparece junto com os seus outros apps.</p>
      <div className="fa-dialog-actions">
        <Button variant="outline" autoFocus onClick={() => dialog.current?.close()}>Entendi</Button>
      </div>
    </dialog>
  </>
}
