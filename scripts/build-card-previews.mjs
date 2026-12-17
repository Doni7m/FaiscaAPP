// As prévias de compartilhamento vão para o HTML estático, que o WhatsApp lê sem executar o app.
import { mkdirSync, readFileSync, writeFileSync } from 'node:fs'
import { join, resolve } from 'node:path'
import { fileURLToPath } from 'node:url'
import { createCanvas, GlobalFonts, loadImage } from '@napi-rs/canvas'
import { loadEnv } from 'vite'

const root = fileURLToPath(new URL('../', import.meta.url))
const out = resolve(root, process.argv[2] || 'dist')
const env = loadEnv('production', root, 'VITE_')
const site = new URL(env.VITE_PUBLIC_SITE_URL || 'https://faisca-mvp.pages.dev')
if (!['http:', 'https:'].includes(site.protocol)) throw new Error('VITE_PUBLIC_SITE_URL precisa ser uma URL HTTP ou HTTPS.')

const template = readFileSync(join(out, 'index.html'), 'utf8')
const catalog = JSON.parse(readFileSync(join(root, 'supabase/seed/ideas.seed.json'), 'utf8'))
const icon = await loadImage(join(root, 'public/icons/faisca-180.png'))
const fonts = [
  ['instrument-serif-latin-400-normal.woff2', 'FaiscaPreviewSerif'],
  ['instrument-serif-latin-400-italic.woff2', 'FaiscaPreviewItalic'],
  ['geist-latin-wght-normal.woff2', 'FaiscaPreviewSans'],
]
for (const [file, family] of fonts) {
  if (!GlobalFonts.registerFromPath(join(root, 'public/fonts', file), family)) {
    throw new Error(`Não foi possível carregar a fonte ${file}.`)
  }
}

const width = 1200
const height = 630
const canvas = createCanvas(width, height)
const ctx = canvas.getContext('2d', { alpha: false })
const base = '#15120f'
const palettes = {
  ideia: { panel: '#f3ede3', ink: '#15120f', muted: '#51483f', line: '#d4c8b8' },
  curiosidade: { panel: '#26201b', ink: '#f3ede3', muted: '#cfc6ba', line: '#60534a' },
  pergunta: { panel: '#ff5a1f', ink: '#15120f', muted: '#332219', line: '#a63511' },
}
const labels = { ideia: 'Ideia', curiosidade: 'Curiosidade', pergunta: 'Pergunta' }
const appDescription = 'Ideias de livros, pensadores e curiosidades do dia a dia.'

function escape(value) {
  return String(value).replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;').replaceAll("'", '&#39;')
}

function summarize(body) {
  const normalized = body.trim().replace(/\s+/gu, ' ')
  return normalized.length <= 120 ? normalized : `${normalized.slice(0, 119).replace(/\s+\S*$/u, '')}…`
}

function wrap(text, limit) {
  const lines = []
  let line = ''
  for (const word of text.trim().split(/\s+/u)) {
    const candidate = line ? `${line} ${word}` : word
    if (line && ctx.measureText(candidate).width > limit) {
      lines.push(line)
      line = word
    } else {
      line = candidate
    }
  }
  if (line) lines.push(line)
  return lines
}

function drawPreview({ title, description, source, kind }) {
  const { panel, ink, muted, line } = palettes[kind] ?? palettes.ideia
  const left = 128
  const textWidth = 944

  ctx.fillStyle = base
  ctx.fillRect(0, 0, width, height)
  ctx.beginPath()
  ctx.roundRect(72, 50, 1056, 530, 34)
  ctx.fillStyle = panel
  ctx.fill()
  ctx.strokeStyle = line
  ctx.lineWidth = 2
  ctx.stroke()

  ctx.drawImage(icon, left, 95, 54, 54)
  ctx.textBaseline = 'middle'
  ctx.textAlign = 'left'
  ctx.fillStyle = ink
  ctx.font = '57px FaiscaPreviewItalic'
  ctx.fillText('faísca', left + 69, 125)
  if (kind) {
    ctx.textAlign = 'right'
    ctx.font = '24px FaiscaPreviewSans'
    ctx.fillStyle = muted
    ctx.fillText((labels[kind] ?? labels.ideia).toLocaleUpperCase('pt-BR'), left + textWidth, 124)
    ctx.textAlign = 'left'
  }
  ctx.fillStyle = line
  ctx.fillRect(left, 176, textWidth, 2)

  ctx.textBaseline = 'top'
  ctx.fillStyle = ink
  let titleSize = 82
  ctx.font = `${titleSize}px FaiscaPreviewSerif`
  let titleLines = wrap(title, textWidth)
  while (titleLines.length * titleSize > 252 && titleSize > 42) {
    titleSize -= 4
    ctx.font = `${titleSize}px FaiscaPreviewSerif`
    titleLines = wrap(title, textWidth)
  }
  const titleTop = 212
  titleLines.forEach((text, index) => ctx.fillText(text, left, titleTop + titleSize * index, textWidth))

  const descriptionTop = titleTop + titleLines.length * titleSize + 10
  ctx.font = '29px FaiscaPreviewSans'
  ctx.fillStyle = muted
  const descriptionLines = wrap(description, textWidth)
  if (descriptionTop + descriptionLines.length * 38 <= 505) {
    descriptionLines.forEach((text, index) => ctx.fillText(text, left, descriptionTop + index * 38, textWidth))
  }

  ctx.font = '23px FaiscaPreviewSans'
  ctx.textBaseline = 'middle'
  ctx.fillText(source || site.hostname, left, 537, textWidth)
  const image = canvas.toBuffer('image/jpeg', { quality: 86 })
  if (image.length >= 600_000) throw new Error(`Imagem acima do limite do WhatsApp: ${title}`)
  return image
}

const absolute = path => new URL(path, site.origin).href

function pageHtml({ title, description, path, imagePath, idea }) {
  const canonical = absolute(path)
  const image = absolute(imagePath)
  const pageTitle = idea ? `${title} · Faísca` : title
  const properties = {
    'og:type': idea ? 'article' : 'website',
    'og:site_name': 'Faísca',
    'og:locale': 'pt_BR',
    'og:title': title,
    'og:description': description,
    'og:url': canonical,
    'og:image': image,
    'og:image:width': width,
    'og:image:height': height,
    'og:image:alt': title,
  }
  const tags = Object.entries(properties).map(([name, value]) => `<meta property="${name}" content="${escape(value)}">`)
  tags.push(`<link rel="canonical" href="${escape(canonical)}">`)
  if (idea) tags.push('<meta name="robots" content="noindex">')

  const html = template
    .replace(/<title>[^<]*<\/title>/u, () => `<title>${escape(pageTitle)}</title>`)
    .replace(/<meta name="description" content="[^"]*"\s*\/?>/u, () => `<meta name="description" content="${escape(description)}">`)
    .replace('</head>', () => `  ${tags.join('\n    ')}\n  </head>`)

  if (!idea) return html
  return html.replace('<div id="root"></div>', () => `<div id="root">
      <main class="fa-page fa-shared-idea">
        <header class="fa-shared-header"><a class="fa-btn fa-btn-outline fa-btn-sm" href="/">Abrir o Faísca</a></header>
        <div class="fa-reading">
          <h1 class="fa-reading-title">${escape(title)}</h1>
          <p class="fa-reading-lede">${escape(idea.body)}</p>
        </div>
      </main>
    </div>`)
}

const imageDir = join(out, 'compartilhar', 'ideias')
mkdirSync(imageDir, { recursive: true })
writeFileSync(join(out, 'compartilhar', 'faisca.jpg'), drawPreview({
  title: 'Ideias para levar com você.', description: appDescription,
}))
writeFileSync(join(out, 'index.html'), pageHtml({
  title: 'Faísca', description: appDescription, path: '/', imagePath: '/compartilhar/faisca.jpg',
}))

const ids = new Set()
for (const idea of catalog) {
  if (idea.status === 'arquivado') continue
  const { id, title } = idea
  if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/u.test(id) || ids.has(id)) {
    throw new Error(`Identificador de card inválido ou duplicado: ${id}`)
  }
  ids.add(id)
  const path = `/ideia/${id}/`
  const imagePath = `/compartilhar/ideias/${id}.jpg`
  const description = summarize(idea.body) || title
  const source = [idea.source.author, idea.source.title].filter(Boolean).join(' · ')
  const pageDir = join(out, 'ideia', id)
  mkdirSync(pageDir, { recursive: true })
  writeFileSync(join(imageDir, `${id}.jpg`), drawPreview({ title, description, source, kind: idea.card_type }))
  writeFileSync(join(pageDir, 'index.html'), pageHtml({ title, description, path, imagePath, idea }))
}
console.log(`Prévias de compartilhamento: ${ids.size} cards e a página inicial.`)
