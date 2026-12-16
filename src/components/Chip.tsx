import type { ReactNode } from 'react'

export function Chip({ children, pressed, onClick }: { children: ReactNode; pressed: boolean; onClick: () => void }) {
  return <button className="fa-chip" type="button" aria-pressed={pressed} onClick={onClick}>{children}</button>
}
