import { createRoot } from 'react-dom/client'
import { BrowserRouter } from 'react-router-dom'
import { App } from './app/App'
import { loadIdeas } from './lib/data'
import './lib/install' // listen for the install prompt before React mounts
import './styles/fonts.css'
import './styles/tokens.css'
import './styles/components.css'
import './styles/app.css'

// The catalog loads before the first render so the feed, library and threads share one list.
void loadIdeas().finally(() => {
  createRoot(document.getElementById('root')!).render(
    <BrowserRouter><App/></BrowserRouter>,
  )
})
