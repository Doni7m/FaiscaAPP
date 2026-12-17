import type { ReactNode } from 'react'

const drawings = {
  aprofundar: <><rect x="3" y="7" width="12" height="14" rx="2.5"/><path d="M7 3h10a4 4 0 0 1 4 4v10"/><circle className="ac" cx="9" cy="14" r="2"/></>,
  biblioteca: <><path d="M6 3h12v18l-6-4-6 4z"/><circle className="ac" cx="12" cy="9" r="2"/></>,
  compartilhar: <><path d="M8.5 15.5C11 10 15 7 20 6M15.5 3.8 20 6l-1.7 4.6"/><circle className="ac" cx="6" cy="18" r="2.6"/></>,
  curtir: <><path d="m4.5 19.5 9.5-9.5"/><circle className="ac" cx="15.5" cy="8.5" r="3"/><path className="ac-s" d="m20 4 1.2-1.2M15.5 3.2V1.8M20.8 8.5h1.4"/></>,
  email: <><rect x="3" y="5" width="18" height="14" rx="2.5"/><path d="m3.5 7.5 8.5 6 8.5-6"/><circle className="ac" cx="19" cy="5.5" r="2"/></>,
  fechar: <path d="m6 6 12 12M18 6 6 18"/>,
  feed: <><path d="M7.5 2.5h9m-9 19h9"/><rect x="4.5" y="5.5" width="15" height="13" rx="2.5"/><circle className="ac" cx="12" cy="12" r="2"/></>,
  ofensiva: <><path d="M12 6.5V2m4.5 6.85 2.87-2m-2.2 7.03 3.76 1.37m-7.97 2.17.52 2.95m-5.99-5.22-3.27 2.3m2.8-7.77L3.84 8.2"/><circle className="ac" cx="12" cy="12" r="3"/></>,
  ouvir: <><circle className="ac" cx="6.5" cy="12" r="2.8"/><path d="M11 8.5a5 5 0 0 1 0 7M14 6a8.5 8.5 0 0 1 0 12m3-14.5a12 12 0 0 1 0 17"/></>,
  perfil: <><circle cx="11" cy="9" r="4"/><path d="M3.5 21c1.5-4 4.3-6 7.5-6s6 2 7.5 6"/><circle className="ac" cx="19" cy="4.5" r="1.8"/></>,
  voltar: <path d="m14 6-6 6 6 6"/>,
  avancar: <path d="m10 6 6 6-6 6"/>,
  mais: <path d="M5 12h.01m6.99 0h.01m6.99 0h.01" strokeWidth="3"/>,
  check: <path d="m5 12 4 4L19 6"/>,
  'seta-baixo': <path d="M12 4v16m-6-6 6 6 6-6"/>,
} satisfies Record<string, ReactNode>

export type IconName = keyof typeof drawings

export function Icon({ name, size = 24, className = '' }: { name: IconName; size?: number; className?: string }) {
  return <svg className={`fa-ic ${className}`} width={size} height={size} viewBox="0 0 24 24" fill="none"
    stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
    {drawings[name]}
  </svg>
}

export function Mark({ size = 30 }: { size?: number }) {
  return <svg className="fa-mark" width={size} height={size} viewBox="0 0 100 100" aria-hidden="true">
    <g stroke="currentColor" strokeWidth="7" strokeLinecap="round" fill="none">
      <line className="r1" x1="50" y1="28" x2="50" y2="5"/>
      <line className="r2" x1="68" y1="37.4" x2="82.8" y2="27"/>
      <line className="r3" x1="70.7" y1="57.5" x2="91.4" y2="65"/>
      <line className="r1" x1="53.8" y1="71.7" x2="56.3" y2="85.5"/>
      <line className="r2" x1="32" y1="62.6" x2="15.6" y2="74.1"/>
      <line className="r3" x1="30.1" y1="40.7" x2="15.6" y2="33.9"/>
    </g>
    <circle cx="50" cy="50" r="13" fill="currentColor"/>
  </svg>
}

export function Wordmark() {
  return <span className="fa-wordmark">fa<span>í</span>sca</span>
}

export function Brand() {
  return <span className="fa-brand"><Mark/><Wordmark/></span>
}
