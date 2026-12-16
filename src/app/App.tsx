import { useEffect, useLayoutEffect, useRef, useState } from 'react'
import { Link, Navigate, Route, Routes, useLocation, useNavigate } from 'react-router-dom'
import { PageHeader } from '../components/PageHeader'
import { SessionSummary, type SessionStats } from '../components/SessionSummary'
import { TabBar } from '../components/TabBar'
import { Entry, Splash } from '../features/auth/Entry'
import Feed from '../features/feed/Feed'
import { Library } from '../features/library/Library'
import { Onboarding, Ready } from '../features/onboarding/Onboarding'
import { Profile } from '../features/profile/Profile'
import { Streak } from '../features/streak/Streak'
import { closeSession, finishOnboarding, getSaved, resetLocal, useLocal } from '../lib/local'
import { signOut, supabase } from '../lib/supabase'
import { PwaUpdate } from './PwaUpdate'

function Information({ privacy }: { privacy: boolean }) {
  return <main className="fa-page fa-information">
    <PageHeader title={privacy ? 'Privacidade' : 'Termos'}/>
    {privacy
      ? <p>Esta prévia guarda seus interesses, preferências e leituras no navegador. Você pode apagar esses dados no Perfil.</p>
      : <p>Esta é uma prévia do Faísca. As ideias estão em revisão editorial e mostram suas fontes para consulta.</p>}
    <Link className="fa-btn fa-btn-outline" to="/entrar">Voltar</Link>
  </main>
}

export function App() {
  const location = useLocation()
  const navigate = useNavigate()
  const state = useLocal()
  const [booting, setBooting] = useState(true)
  const [navVisible, setNavVisible] = useState(true)
  const [summary, setSummary] = useState<SessionStats | null>(null)
  const lastPath = useRef(location.pathname)
  const path = location.pathname
  const inFeed = path === '/feed'

  useLayoutEffect(() => {
    document.documentElement.dataset.theme = state.theme
    document.querySelector('meta[name="theme-color"]')?.setAttribute('content', state.theme === 'light' ? '#F3EDE3' : '#15120F')
  }, [state.theme])

  useEffect(() => {
    const timer = window.setTimeout(() => setBooting(false), 920)
    return () => window.clearTimeout(timer)
  }, [])

  // Back from Google: Supabase restores the session from the URL, then we continue the usual entry flow.
  const [signedInPending, setSignedInPending] = useState(false)
  useEffect(() => {
    if (!supabase) return
    const { data } = supabase.auth.onAuthStateChange((event, session) => {
      if (session && event === 'SIGNED_IN') setSignedInPending(true)
    })
    return () => data.subscription.unsubscribe()
  }, [])

  useEffect(() => {
    if (!signedInPending || booting) return
    setSignedInPending(false)
    if (path === '/entrar') navigate(state.onboardingDone ? '/feed' : '/interesses', { replace: true })
  }, [signedInPending, booting, path, state.onboardingDone, navigate])

  useEffect(() => {
    if (lastPath.current === '/feed' && !inFeed) {
      const result = closeSession()
      if (result?.ideas > 0 || result?.saved > 0) setSummary(result)
    }
    setNavVisible(true)
    lastPath.current = path
    window.scrollTo(0, 0)
  }, [path, inFeed])

  if (booting) return <Splash/>

  function enter() {
    navigate(state.onboardingDone ? '/feed' : '/interesses')
  }

  function complete(answers: Record<string, boolean>) {
    finishOnboarding(answers)
    navigate('/pronto', { replace: true })
  }

  function reset() {
    void signOut()
    resetLocal()
    navigate('/entrar', { replace: true })
  }

  const hasTabs = state.onboardingDone && ['/feed', '/biblioteca', '/ofensiva', '/perfil'].includes(path)
  const authenticated = (screen: React.ReactElement) => state.onboardingDone ? screen : <Navigate to="/entrar" replace/>

  return <div className={`fa-app fa-grain ${hasTabs && !inFeed ? 'fa-with-tabs' : ''}`}>
    <Routes>
      <Route path="/" element={<Navigate to={state.onboardingDone ? '/feed' : '/entrar'} replace/>}/>
      <Route path="/entrar" element={<Entry onEnter={enter}/>}/>
      <Route path="/interesses" element={<Onboarding onAnswer={complete}/>}/>
      <Route path="/pronto" element={authenticated(<Ready interests={state.interests} onStart={() => navigate('/feed', { replace: true })}/>)}/>
      <Route path="/feed" element={authenticated(<Feed navVisible={navVisible} onToggleNav={() => setNavVisible((value) => !value)}
        onHideNav={() => setNavVisible(false)} onSessionLimit={setSummary}/>)}/>
      <Route path="/biblioteca" element={authenticated(<Library saved={getSaved(state)}/>)}/>
      <Route path="/ofensiva" element={authenticated(<Streak state={state}/>)}/>
      <Route path="/perfil" element={authenticated(<Profile state={state} onSignOut={() => { void signOut(); navigate('/entrar', { replace: true }) }} onReset={reset}/>)}/>
      <Route path="/privacidade" element={<Information privacy/>}/>
      <Route path="/termos" element={<Information privacy={false}/>}/>
      <Route path="*" element={<Navigate to="/" replace/>}/>
    </Routes>
    {hasTabs && (!inFeed || navVisible) && <TabBar/>}
    {summary && <SessionSummary stats={summary} onClose={() => setSummary(null)}
      onLibrary={() => { setSummary(null); navigate('/biblioteca') }}
      onContinue={() => { setSummary(null); navigate('/feed') }}/>}
    <PwaUpdate/>
  </div>
}
