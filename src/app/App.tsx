import { useEffect, useLayoutEffect, useRef, useState } from 'react'
import { Link, Navigate, Route, Routes, matchPath, useLocation, useNavigate } from 'react-router-dom'
import { Button } from '../components/Button'
import { PageHeader } from '../components/PageHeader'
import { SessionSummary, type SessionStats } from '../components/SessionSummary'
import { TabBar } from '../components/TabBar'
import { Entry, Splash } from '../features/auth/Entry'
import Feed from '../features/feed/Feed'
import { Library } from '../features/library/Library'
import { Onboarding, Ready } from '../features/onboarding/Onboarding'
import { Personalize } from '../features/onboarding/Personalize'
import { Profile } from '../features/profile/Profile'
import { SharedIdea } from '../features/share/SharedIdea'
import { Streak } from '../features/streak/Streak'
import { closeSession, finishOnboarding, getSaved, resetLocal, setPersonalization, useLocal } from '../lib/local'
import { retryAccount, useAccount } from '../lib/account'
import { questionnaireVersion, type Personalization } from '../lib/personality'
import { signOut } from '../lib/supabase'
import { sharedIdeaRoute } from '../lib/share'
import { PwaUpdate } from './PwaUpdate'

function Information({ privacy }: { privacy: boolean }) {
  return <main className="fa-page fa-information">
    <PageHeader title={privacy ? 'Privacidade' : 'Termos'}/>
    {privacy
      ? <>
        <p>O Faísca usa os temas que você escolhe e suas interações com as ideias para organizar o feed. O questionário opcional gera cinco pontuações. As respostas individuais são descartadas ao sair do questionário. Gênero e sexo são opcionais e ficam restritos ao seu perfil.</p>
        <p>Com uma conta Google, o Faísca sincroniza seus temas, preferências, resultado do questionário e os cards que você já viu. O tempo de leitura, as ideias guardadas e as curtidas ficam neste navegador. Você pode apagar o questionário da conta ou limpar os dados deste aparelho no Perfil.</p>
      </>
      : <p>Esta é uma prévia do Faísca. As ideias estão em revisão editorial e mostram suas fontes para consulta.</p>}
    <Link className="fa-btn fa-btn-outline" to="/">Voltar</Link>
  </main>
}

const previewKey = 'faisca:preview'

export function App() {
  const location = useLocation()
  const navigate = useNavigate()
  const state = useLocal()
  const { session, status, syncError } = useAccount()
  const [preview, setPreview] = useState(() => {
    try { return localStorage.getItem(previewKey) === 'true' } catch { return false }
  })
  const [exitError, setExitError] = useState('')
  const [booting, setBooting] = useState(true)
  const [summary, setSummary] = useState<SessionStats | null>(null)
  const lastPath = useRef(location.pathname)
  const path = location.pathname
  const inFeed = path === '/feed'
  const inSharedIdea = Boolean(matchPath(sharedIdeaRoute, path))
  const hasAccess = Boolean(session || preview)
  const personalized = (state.personalization?.version ?? 0) >= questionnaireVersion
  const nextPath = !hasAccess ? '/entrar' : !personalized ? '/personalizar' : !state.onboardingDone ? '/interesses' : '/feed'
  const ready = hasAccess && personalized && state.onboardingDone
  const editing = ready && new URLSearchParams(location.search).has('editar')

  useLayoutEffect(() => {
    document.documentElement.dataset.theme = state.theme
    document.querySelector('meta[name="theme-color"]')?.setAttribute('content', state.theme === 'light' ? '#F3EDE3' : '#15120F')
  }, [state.theme])

  useEffect(() => {
    const timer = window.setTimeout(() => setBooting(false), 920)
    return () => window.clearTimeout(timer)
  }, [])

  useEffect(() => {
    if (lastPath.current === '/feed' && !inFeed) {
      const result = closeSession()
      if (result?.ideas > 0 || result?.saved > 0) setSummary(result)
    }
    lastPath.current = path
    window.scrollTo(0, 0)
  }, [path, inFeed])

  if (!inSharedIdea && (booting || status === 'loading')) return <Splash/>

  function setPreviewAccess(enabled: boolean) {
    setPreview(enabled)
    try {
      if (enabled) localStorage.setItem(previewKey, 'true')
      else localStorage.removeItem(previewKey)
    } catch { /* Preview stays available for the current visit. */ }
  }

  function completePersonality(profile: Personalization) {
    setPersonalization(profile)
    navigate(editing ? '/perfil' : state.onboardingDone ? '/feed' : '/interesses', { replace: true })
  }

  async function leave(clearDevice = false) {
    setExitError('')
    try {
      if (session) await signOut()
      if (clearDevice) resetLocal(session?.user.id)
      setPreviewAccess(false)
      setSummary(null)
      navigate('/entrar', { replace: true })
    } catch {
      setExitError(clearDevice ? 'Não foi possível apagar os dados deste aparelho. Tente novamente.' : 'Não foi possível sair. Tente novamente.')
    }
  }

  if (status === 'unavailable' && !inSharedIdea && path !== '/privacidade' && path !== '/termos') return <main className="fa-page fa-information">
    <PageHeader title="Sua conta"/>
    <p>Não foi possível carregar suas preferências. Confira sua conexão e tente novamente.</p>
    {exitError && <p className="fa-error" role="alert">{exitError}</p>}
    <Button onClick={retryAccount}>Tentar novamente</Button>
    <Button variant="outline" onClick={() => void leave()}>Sair</Button>
  </main>

  const hasTabs = ready && ['/feed', '/biblioteca', '/ofensiva', '/perfil'].includes(path)
  const authenticated = (screen: React.ReactElement) => ready ? screen : <Navigate to={nextPath} replace/>

  return <div className={`fa-app fa-grain ${hasTabs ? 'fa-with-navigation' : ''} ${hasTabs && inFeed ? 'fa-app-feed' : ''}`}>
    {hasTabs && <TabBar/>}
    <Routes>
      <Route path="/" element={<Navigate to={nextPath} replace/>}/>
      <Route path="/entrar" element={hasAccess ? <Navigate to={nextPath} replace/> : <Entry onEnter={() => setPreviewAccess(true)}/>}/>
      <Route path="/personalizar" element={hasAccess && (!personalized || editing)
        ? <Personalize existing={state.personalization} editing={editing} hasInterests={state.onboardingDone} onComplete={completePersonality}/>
        : <Navigate to={nextPath} replace/>}/>
      <Route path="/interesses" element={hasAccess && personalized && !state.onboardingDone
        ? <Onboarding onAnswer={finishOnboarding}/> : <Navigate to={ready ? '/pronto' : nextPath} replace/>}/>
      <Route path="/pronto" element={authenticated(<Ready interests={state.interests} onStart={() => navigate('/feed', { replace: true })}/>)}/>
      <Route path="/feed" element={authenticated(<Feed onSessionLimit={setSummary}/>)}/>
      <Route path={sharedIdeaRoute} element={<SharedIdea/>}/>
      <Route path="/biblioteca" element={authenticated(<Library saved={getSaved(state)}/>)}/>
      <Route path="/ofensiva" element={authenticated(<Streak state={state}/>)}/>
      <Route path="/perfil" element={authenticated(<Profile state={state} syncError={syncError} exitError={exitError}
        onRetry={retryAccount} onSignOut={() => void leave()} onReset={() => void leave(true)}/>)}/>
      <Route path="/privacidade" element={<Information privacy/>}/>
      <Route path="/termos" element={<Information privacy={false}/>}/>
      <Route path="*" element={<Navigate to="/" replace/>}/>
    </Routes>
    {summary && <SessionSummary stats={summary} onClose={() => setSummary(null)}
      onLibrary={() => { setSummary(null); navigate('/biblioteca') }}
      onContinue={() => { setSummary(null); navigate('/feed') }}/>}
    <PwaUpdate/>
  </div>
}
