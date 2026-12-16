import { useRef } from 'react'
import { Button } from '../../components/Button'
import { Chip } from '../../components/Chip'
import { InstallButton } from '../../components/InstallButton'
import { PageHeader } from '../../components/PageHeader'
import { topics } from '../../lib/data'
import { setPreferences, type LocalState } from '../../lib/local'

export function Profile({ state, onSignOut, onReset }: {
  state: LocalState
  onSignOut: () => void
  onReset: () => void
}) {
  const dialog = useRef<HTMLDialogElement>(null)
  const { theme, dailyGoal, interests } = state
  return <main className="fa-page">
    <PageHeader title="Perfil"/>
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
  </main>
}
