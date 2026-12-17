import { NavLink } from 'react-router-dom'
import { Brand, Icon, type IconName } from './Icons'

const tabs: { path: string; label: string; icon: IconName }[] = [
  { path: '/feed', label: 'Feed', icon: 'feed' },
  { path: '/biblioteca', label: 'Biblioteca', icon: 'biblioteca' },
  { path: '/ofensiva', label: 'Ofensiva', icon: 'ofensiva' },
  { path: '/perfil', label: 'Perfil', icon: 'perfil' },
]

export function TabBar() {
  return <header className="fa-app-header">
    <span className="fa-app-brand" role="img" aria-label="Faísca"><Brand/></span>
    <nav className="fa-tabbar" aria-label="Navegação principal">
      {tabs.map(({ path, label, icon }) =>
        <NavLink key={path} className="fa-tab" to={path}>
          <Icon name={icon} size={19}/><span>{label}</span>
        </NavLink>
      )}
    </nav>
  </header>
}
