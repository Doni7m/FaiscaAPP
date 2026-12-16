import { useEffect, useState } from 'react'
import './pwa-update.css'

export function PwaUpdate() {
  const [updateAvailable, setUpdateAvailable] = useState(false)

  useEffect(() => {
    if (!import.meta.env.PROD || !('serviceWorker' in navigator)) return

    const workers = navigator.serviceWorker
    let controller = workers.controller
    let registration: ServiceWorkerRegistration | undefined

    function onControllerChange() {
      const nextController = workers.controller
      if (controller && nextController && controller !== nextController) {
        setUpdateAvailable(true)
      }
      controller = nextController
    }

    function checkForUpdate() {
      if (document.visibilityState === 'visible') {
        void registration?.update().catch(() => undefined)
      }
    }

    workers.addEventListener('controllerchange', onControllerChange)
    document.addEventListener('visibilitychange', checkForUpdate)
    void workers.register('/sw.js').then((worker) => {
      registration = worker
    }).catch((error: unknown) => console.warn('Falha ao ativar o modo offline.', error))

    return () => {
      workers.removeEventListener('controllerchange', onControllerChange)
      document.removeEventListener('visibilitychange', checkForUpdate)
    }
  }, [])

  if (!updateAvailable) return null

  return (
    <aside className="fa-pwa-update" aria-label="Atualização do aplicativo">
      <span role="status">Nova versão disponível</span>
      <button type="button" onClick={() => window.location.reload()}>Recarregar</button>
    </aside>
  )
}
