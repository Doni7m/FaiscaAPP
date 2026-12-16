import { Brand } from './Icons'

export function PageHeader({ title }: { title: string }) {
  return <>
    <header className="fa-page-brand"><Brand/></header>
    <h1 className="fa-page-title">{title}</h1>
  </>
}
