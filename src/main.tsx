import { createRoot } from 'react-dom/client'
import { BrowserRouter } from 'react-router-dom'
import { App } from './app/App'
import { initAccount } from './lib/account'
import { loadIdeas } from './lib/data'
import './lib/install' // listen for the install prompt before React mounts
import './styles/fonts.css'
import './styles/tokens.css'
import './styles/components.css'
import './styles/app.css'

// Before the first render: the catalog (one list for feed, library and threads) and the session,
// so someone coming back from Google lands in the app instead of the sign-in screen.
void Promise.allSettled([loadIdeas(), initAccount()]).finally(() => {
  createRoot(document.getElementById('root')!).render(
    <BrowserRouter><App/></BrowserRouter>,
  )
})
