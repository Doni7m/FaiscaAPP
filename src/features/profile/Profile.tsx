import { useRef } from 'react'
import { Link } from 'react-router-dom'
import { Button } from '../../components/Button'
import { Chip } from '../../components/Chip'
import { InstallButton } from '../../components/InstallButton'
import { topics } from '../../lib/data'
import { setPersonalization, setPreferences, type LocalState } from '../../lib/local'
import { genderOptions, sexOptions, skippedPersonality } from '../../lib/personality'
import { PersonalitySummary } from '../onboarding/Personalize'

export function Profile({ state, syncError, exitError, onRetry, onSignOut, onReset }: {
  state: LocalState
  syncError: boolean
  exitError: string
  onRetry: () => void
  onSignOut: () => void
  onReset: () => void
}) {
  const dialog = useRef<HTMLDialogElement>(null)
  const personalityDialog = useRef<HTMLDialogElement>(null)
  const { theme, dailyGoal, interests, personalization } = state
  const scores = personalization?.scores
  const gender = genderOptions.find(([value]) => value === personalization?.gender)?.[1]
  const sex = sexOptions.find(([value]) => value === personalization?.sex)?.[1]
  return <main className="fa-page">
    <h1 className="fa-page-title">Perfil</h1>
    {syncError && <section className="fa-settings">
      <p role="status">Alterações salvas neste aparelho. A sincronização com sua conta ainda está pendente.</p>
      <div className="fa-profile-links"><Button variant="outline" onClick={onRetry}>Sincronizar agora</Button></div>
    </section>}
    <section className="fa-settings">
      <h2>Seu jeito de descobrir</h2>
      {scores ? <>
        <PersonalitySummary scores={scores}/>
        {gender && <p>Identidade de gênero · {gender}</p>}
        {sex && <p>Sexo registrado ao nascer · {sex}</p>}
      </> : <p className="fa-help">Seu feed já aprende com os temas que você escolhe e as ideias que lê. O questionário é opcional.</p>}
      <div className="fa-profile-links">
        <Link to="/personalizar?editar=1" className="fa-btn fa-btn-outline">{scores ? 'Refazer questionário' : 'Responder questionário'}</Link>
        {scores && <Button variant="ghost" className="fa-danger" onClick={() => personalityDialog.current?.showModal()}>Apagar resultado</Button>}
      </div>
    </section>
    <section className="fa-settings">
      <h2>Seus temas</h2>
      <div className="fa-chips">
        {topics.map(({ slug, name }) => <Chip key={slug} pressed={interests.includes(slug)}
          onClick={() => setPreferences({ interests: interests.includes(slug) ? interests.filter((item) => item !== slug) : [...interests, slug] })}>
          {name}
        </Chip>)}
      </div>
    </section>
    <section className="fa-settings">
      <h2>Meta diária</h2>
      <div className="fa-chips">
        {([3, 5, 10] as const).map((goal) => <Chip key={goal} pressed={dailyGoal === goal} onClick={() => setPreferences({ dailyGoal: goal })}>{goal} ideias</Chip>)}
      </div>
    </section>
    <section className="fa-settings">
      <h2>Tema visual</h2>
      <div className="fa-chips">
        <Chip pressed={theme === 'dark'} onClick={() => setPreferences({ theme: 'dark' })}>Carvão</Chip>
        <Chip pressed={theme === 'light'} onClick={() => setPreferences({ theme: 'light' })}>Papel</Chip>
      </div>
    </section>
    <section className="fa-settings fa-profile-install">
      <h2>App no aparelho</h2>
      <InstallButton variant="outline"/>
    </section>
    <section className="fa-settings fa-profile-actions">
      {exitError && <p role="alert" className="fa-error">{exitError}</p>}
      <Button variant="outline" onClick={onSignOut}>Sair</Button>
      <Button variant="ghost" className="fa-danger" onClick={() => dialog.current?.showModal()}>Apagar meus dados locais</Button>
    </section>
    <dialog ref={dialog} className="fa-dialog" aria-labelledby="reset-title">
      <h2 id="reset-title">Apagar seus dados?</h2>
      <p>Suas preferências, leituras e ideias guardadas serão apagadas deste aparelho.</p>
      <div className="fa-dialog-actions">
        <Button variant="outline" autoFocus onClick={() => dialog.current?.close()}>Cancelar</Button>
        <Button onClick={onReset}>Apagar dados</Button>
      </div>
    </dialog>
    <dialog ref={personalityDialog} className="fa-dialog" aria-labelledby="remove-personality-title">
      <h2 id="remove-personality-title">Apagar o resultado?</h2>
      <p>As pontuações, a identidade de gênero e o sexo informado serão apagados do perfil.</p>
      <div className="fa-dialog-actions">
        <Button variant="outline" autoFocus onClick={() => personalityDialog.current?.close()}>Cancelar</Button>
        <Button onClick={() => {
          setPersonalization(skippedPersonality())
          personalityDialog.current?.close()
        }}>Apagar resultado</Button>
      </div>
    </dialog>
  </main>
}
