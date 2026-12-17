// Gera narrações MP3 locais. Sem flags, simula os três cards de amostra.
import { createHash, randomUUID } from 'node:crypto'
import { closeSync, existsSync, mkdirSync, openSync, readFileSync, renameSync, statSync, unlinkSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { setTimeout as sleep } from 'node:timers/promises'
import { fileURLToPath } from 'node:url'
import { loadEnv } from 'vite'
import { audioStorage } from './audio-storage.mjs'

const root = fileURLToPath(new URL('../', import.meta.url))
const out = join(root, 'audio-out')
const env = loadEnv('production', root, '')
const language = env.GOOGLE_TTS_LANGUAGE?.trim() || 'pt-BR'
const voice = env.GOOGLE_TTS_VOICE?.trim()
const limit = Number(env.GOOGLE_TTS_LIMITE_MENSAL?.trim() || '900000')
const api = 'https://texttospeech.googleapis.com/v1/'
const audioConfig = { audioEncoding: 'MP3' }
const maxBytes = 5000
const samples = ['filo-vida-examinada', 'car-cidade-consumo', 'hist-gutenberg']
const usageFile = join(out, 'uso.json')
const pendingFile = join(out, '.pedido-pendente.json')
const lockFile = join(out, '.gerando')
const uploadLock = join(out, '.enviando')
const bytes = text => Buffer.byteLength(text, 'utf8')
const characters = text => [...text].length
const monthFormat = new Intl.DateTimeFormat('sv-SE', {
  year: 'numeric', month: '2-digit', timeZone: 'America/Los_Angeles',
})
const currentMonth = () => monthFormat.format(new Date())

function narration(card) {
  const author = card.source.author?.trim()
  return [
    card.title,
    card.body,
    card.practice && `Na prática: ${card.practice}`,
    card.explanation,
    card.example && `Um exemplo: ${card.example}`,
    card.original_excerpt && `${author ? `Nas palavras de ${author}` : 'Trecho original'}: ${card.original_excerpt}`,
    card.card_type === 'pergunta' && card.question && `Para pensar: ${card.question}`,
  ].filter(Boolean).map(part => part
    .replace(/\b(?:https?:\/\/|www\.)[^\s<>“”]+/giu, '')
    .replace(/(?:\bDOI\s*:?\s*)?\b10\.\d{4,9}\/[^\s<>“”]+/giu, '')
    .trim()).filter(Boolean).join('\n\n')
}

function splitText(text) {
  const chunks = []
  while (bytes(text) > maxBytes) {
    let length = 0
    let size = 0
    for (const char of text) {
      const next = size + bytes(char)
      if (next > maxBytes) break
      size = next
      length += char.length
    }
    const prefix = text.slice(0, length)
    const paragraph = prefix.lastIndexOf('\n\n')
    const whitespace = prefix.search(/\s\S*$/u)
    const end = paragraph >= 0 ? paragraph + 2 : whitespace >= 0 ? whitespace + 1 : length
    chunks.push(text.slice(0, end))
    text = text.slice(end)
  }
  if (text) chunks.push(text)
  return chunks
}

function readUsage() {
  if (!existsSync(usageFile)) return {}
  const usage = JSON.parse(readFileSync(usageFile, 'utf8'))
  if (!usage || typeof usage !== 'object' || Array.isArray(usage)
      || Object.entries(usage).some(([month, count]) => !/^\d{4}-(0[1-9]|1[0-2])$/.test(month) || !Number.isSafeInteger(count) || count < 0)) {
    throw new Error('audio-out/uso.json inválido. Confira o contador antes de gerar áudio.')
  }
  return usage
}

function writeAtomic(path, content) {
  const temp = `${path}.${randomUUID()}.tmp`
  writeFileSync(temp, content, { flag: 'wx' })
  try {
    renameSync(temp, path)
  } finally {
    if (existsSync(temp)) unlinkSync(temp)
  }
}

function writeJson(path, data) {
  writeAtomic(path, JSON.stringify(data, null, 2) + '\n')
}

function planCard(card) {
  const text = narration(card)
  const hash = voice && createHash('sha256').update(text).update(voice)
    .update(language).update(JSON.stringify(audioConfig)).digest('hex').slice(0, 10)
  const file = hash && `${card.id}-${hash}.mp3`
  const cached = Boolean(file && existsSync(join(out, file)))
  const chunks = splitText(text).map((text, index) => {
    const part = file && `.${file}.parte-${index + 1}`
    return { text, part, cached: Boolean(part && existsSync(join(out, part))) }
  })
  return { id: card.id, text, file, hash, cached, chunks }
}

class GoogleError extends Error {
  constructor(status, retryAfter) {
    super(`Google Text-to-Speech respondeu HTTP ${status}.`)
    this.status = status
    const seconds = Number(retryAfter)
    this.delay = retryAfter && Number.isFinite(seconds) ? seconds * 1000 : Date.parse(retryAfter) - Date.now()
  }
}

async function google(path, body) {
  const key = env.GOOGLE_TTS_API_KEY?.trim()
  if (!key) throw new Error('Preencha GOOGLE_TTS_API_KEY no .env.')
  let response
  try {
    response = await fetch(new URL(`./${path}`, api), {
      method: body ? 'POST' : 'GET',
      headers: { 'X-Goog-Api-Key': key, ...(body && { 'Content-Type': 'application/json' }) },
      body: body && JSON.stringify(body),
      redirect: 'error',
      signal: AbortSignal.timeout(90_000),
    })
  } catch {
    throw new Error('Falha de comunicação com o Google Text-to-Speech.')
  }
  if (!response.ok) {
    await response.body?.cancel()
    throw new GoogleError(response.status, response.headers.get('Retry-After'))
  }
  return response
}

async function requestAudio(text) {
  for (let retry = 0; ; retry++) {
    try {
      return await google('text:synthesize', {
        input: { text },
        voice: { name: voice, languageCode: language },
        audioConfig,
      })
    } catch (error) {
      const transient = error instanceof GoogleError && (error.status === 429 || error.status >= 500)
      if (!transient || retry === 4) throw error
      const delay = Math.max(1000 * 2 ** retry, error.delay || 0)
      if (delay > 60_000) throw error
      console.error(`HTTP ${error.status}. Nova tentativa em ${Math.ceil(delay / 1000)} s.`)
      await sleep(delay)
    }
  }
}

async function listVoices() {
  const response = await google(`voices?${new URLSearchParams({ languageCode: language })}`)
  const { voices } = await response.json()
  const families = { 'Chirp3-HD': 'Chirp 3 HD', Neural2: 'Neural2', Wavenet: 'WaveNet', Standard: 'Standard' }
  const entries = voices
    .filter(item => item.languageCodes.includes(language))
    .sort((a, b) => a.name.localeCompare(b.name))
    .flatMap(item => {
      const family = Object.keys(families).find(name => item.name.startsWith(`${language}-${name}-`))
      return family ? [{ voz: item.name, gênero: item.ssmlGender, família: families[family], Hz: item.naturalSampleRateHertz }] : []
    })
  console.table(entries)
}

function audit(catalog) {
  const pronunciation = /[kK][mM]\s*\/\s*[hH]|°\s*[cC]|%|(?<![\p{L}\p{N}])(?:\p{Lu}{2,}[\p{Lu}\d-]*|\p{Lu}\d+)(?![\p{L}\p{N}])|\d+(?:[.,]\d+)+/gu
  for (const card of catalog) {
    const indicators = [...new Set(narration(card).match(pronunciation) ?? [])]
    if (indicators.length) console.log(`${card.id}\t${indicators.join(' · ')}`)
  }
}

// Lê frames Layer III, inclusive MPEG-2/2.5, para medir MP3 de bitrate variável.
function scanMp3(buffer) {
  const v1Rates = [0, 32, 40, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320]
  const v2Rates = [0, 8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160]
  let start = 0
  if (buffer.length >= 10 && buffer.toString('ascii', 0, 3) === 'ID3') {
    start = 10 + buffer.subarray(6, 10).reduce((size, byte) => size * 128 + (byte & 127), 0)
    if (buffer[3] === 4 && (buffer[5] & 16)) start += 10
  }
  const end = buffer.length >= 128 && buffer.toString('ascii', buffer.length - 128, buffer.length - 125) === 'TAG'
    ? buffer.length - 128 : buffer.length
  let duration = 0
  let rate
  let offset = start
  let audioStart = start
  while (offset + 4 <= end) {
    const header = buffer.readUInt32BE(offset)
    const version = (header >>> 19) & 3
    if (header >>> 21 !== 0x7ff || version === 1 || ((header >>> 17) & 3) !== 1) break
    const mpeg1 = version === 3
    const bitrate = (mpeg1 ? v1Rates : v2Rates)[(header >>> 12) & 15]
    const sampleRate = [44100, 48000, 32000][(header >>> 10) & 3] / (mpeg1 ? 1 : version === 2 ? 2 : 4)
    const frameBytes = Math.floor((mpeg1 ? 144000 : 72000) * bitrate / sampleRate) + ((header >>> 9) & 1)
    const mono = ((header >>> 6) & 3) === 3
    if (!bitrate || !sampleRate || frameBytes < 4 || offset + frameBytes > end) break
    if (!mono || (rate && rate !== sampleRate)) throw new Error('O MP3 precisa ser mono e usar uma única taxa de amostragem.')
    rate = sampleRate

    // Cabeçalhos de busca do MP3 individual ficariam incorretos no áudio concatenado.
    const metaOffset = offset + 4 + ((header & 0x10000) ? 0 : 2) + (mpeg1 ? 17 : 9)
    const marker = buffer.toString('ascii', metaOffset, metaOffset + 4)
    const seekHeader = offset === start && (marker === 'Xing' || marker === 'Info'
      || buffer.toString('ascii', offset + 36, offset + 40) === 'VBRI')
    if (seekHeader) audioStart = offset + frameBytes
    else duration += (mpeg1 ? 1152 : 576) / sampleRate
    offset += frameBytes
  }
  if (!duration || offset !== end) throw new Error('MP3 incompleto ou com frames inválidos.')
  return { duration, rate, frames: buffer.subarray(audioStart, end) }
}

function assertBudget(used, added) {
  if (used + added > limit) {
    throw new Error(`Limite mensal excedido (${used} usados + ${added} do lote, limite ${limit}).`)
  }
}

async function generatePart(chunk, usage, quota) {
  const month = currentMonth()
  const count = characters(chunk.text)
  const used = usage[month] ?? 0
  assertBudget(used + (quota?.month === month ? quota.extra : 0), count)
  writeJson(pendingFile, { month, characters: count, part: chunk.part })

  let response
  try {
    response = await requestAudio(chunk.text)
  } catch (error) {
    if (error instanceof GoogleError && error.status < 500) unlinkSync(pendingFile)
    throw error
  }

  usage[month] = used + count
  writeJson(usageFile, usage)
  const { audioContent } = await response.json()
  if (typeof audioContent !== 'string' || !audioContent) throw new Error('A resposta do Google veio sem áudio.')
  const audio = Buffer.from(audioContent, 'base64')
  scanMp3(audio)
  writeAtomic(join(out, chunk.part), audio)
  unlinkSync(pendingFile)
  await sleep(320)
  return count
}

async function generate(plan, usage, quota) {
  let spent = 0
  const path = join(out, plan.file)
  if (!plan.cached) {
    const parts = []
    for (const chunk of plan.chunks) {
      if (!chunk.cached) spent += await generatePart(chunk, usage, quota)
      parts.push(readFileSync(join(out, chunk.part)))
    }
    if (parts.length === 1) {
      writeAtomic(path, parts[0])
    } else {
      const parsed = parts.map(scanMp3)
      if (new Set(parsed.map(part => part.rate)).size !== 1) throw new Error('As partes do card têm taxas de amostragem diferentes.')
      writeAtomic(path, Buffer.concat(parsed.map(part => part.frames)))
    }
    for (const chunk of plan.chunks) unlinkSync(join(out, chunk.part))
  }
  const { duration, rate } = scanMp3(readFileSync(path))
  console.log(`${path} | ${duration.toFixed(2)} s | mono ${rate} Hz | ${spent} caracteres gastos`)
}

function report(plans, usage, remoteUsed = 0) {
  const month = currentMonth()
  const used = Math.max(usage[month] ?? 0, remoteUsed)
  const remaining = plans.flatMap(plan => plan.cached || plan.registered ? [] : plan.chunks.filter(chunk => !chunk.cached))
  const billable = remaining.reduce((sum, chunk) => sum + characters(chunk.text), 0)
  console.table(plans.map(plan => ({
    card: plan.id, caracteres: characters(plan.text), bytes: bytes(plan.text),
    pedidos: plan.chunks.length, arquivo: plan.file || 'Voz a escolher',
    pendentes: plan.cached || plan.registered ? 0 : plan.chunks.filter(chunk => !chunk.cached).length,
  })))
  const split = plans.filter(plan => plan.chunks.length > 1)
  if (split.length) console.log(`Cards divididos em partes: ${split.map(plan => plan.id).join(', ')}.`)
  const largest = plans.reduce((largest, plan) => bytes(plan.text) > bytes(largest.text) ? plan : largest)
  console.log(`Maior entrada: ${largest.id}, ${characters(largest.text)} caracteres e ${bytes(largest.text)} bytes.`)
  console.log(`Estimativa: ${billable} caracteres novos (${(100 * billable / limit).toFixed(2)}% do limite local).`)
  console.log(`${month}: ${used} usados / ${limit}, projetado ${used + billable} / ${limit}.`)
  return { used, billable }
}

function lockJob(path) {
  let descriptor
  try {
    descriptor = openSync(path, 'wx')
  } catch (error) {
    if (error.code === 'EEXIST') throw new Error(`Já há um processo em execução ou interrompido. Verifique ${path}.`)
    throw error
  }
  return () => {
    closeSync(descriptor)
    unlinkSync(path)
  }
}

async function upload(plan, storage, previous) {
  const path = join(out, plan.file)
  const audio = readFileSync(path)
  const { duration } = scanMp3(audio)
  await storage.publish({
    card_id: plan.id, arquivo: plan.file, hash: plan.hash, segundos: duration,
    caracteres: characters(plan.text), voz: voice, criado_em: statSync(path).mtime.toISOString(),
  }, audio, previous)
  console.log(`Enviado: ${plan.file}`)
}

async function main() {
  const args = process.argv.slice(2)
  const flags = new Set(args.filter(arg => arg.startsWith('--')))
  if (flags.has('--ajuda')) {
    console.log('node scripts/build-audio.mjs [--simular | --gerar] [--enviar] [id ...]\n'
      + '  --todos --confirmo-custo     Seleciona o catálogo inteiro\n'
      + '  --enviar                    Publica os MP3 no Supabase; sozinho, usa os arquivos prontos\n'
      + '  --listar-vozes               Lista as vozes disponíveis no idioma configurado\n'
      + '  --auditar                    Lista os sinais e siglas dos textos narrados')
    return
  }
  const modes = ['--simular', '--gerar', '--listar-vozes', '--auditar']
  const publish = flags.has('--enviar')
  const mode = modes.find(flag => flags.has(flag)) ?? (publish ? '--enviar' : '--simular')
  if (modes.filter(flag => flags.has(flag)).length > 1
      || (publish && mode !== '--gerar' && mode !== '--enviar')
      || [...flags].some(flag => ![...modes, '--enviar', '--todos', '--confirmo-custo'].includes(flag))) {
    throw new Error('Argumentos inválidos. Consulte --ajuda.')
  }
  if (flags.has('--todos') && !flags.has('--confirmo-custo')) {
    throw new Error('Use --confirmo-custo junto com --todos.')
  }
  if (mode === '--listar-vozes') return listVoices()

  const catalog = JSON.parse(readFileSync(join(root, 'supabase/seed/ideas.seed.json'), 'utf8'))
  const ids = [...new Set(args.filter(arg => !arg.startsWith('--')))]
  if (ids.length && flags.has('--todos')) throw new Error('Selecione IDs específicos ou use --todos.')
  const byId = new Map(catalog.map(card => [card.id, card]))
  const selected = flags.has('--todos') || (mode === '--auditar' && !ids.length)
    ? catalog : (ids.length ? ids : samples).map(id => byId.get(id))
  if (selected.some(card => !card)) throw new Error('Há IDs que não existem no catálogo.')
  if (mode === '--auditar') return audit(selected)
  if (!Number.isSafeInteger(limit) || limit < 1) throw new Error('GOOGLE_TTS_LIMITE_MENSAL deve ser um inteiro positivo.')
  if (mode === '--simular') {
    report(selected.map(planCard), readUsage())
    return
  }

  if (!voice) throw new Error('Preencha GOOGLE_TTS_VOICE no .env.')
  if (mode === '--gerar' && !env.GOOGLE_TTS_API_KEY?.trim()) throw new Error('Preencha GOOGLE_TTS_API_KEY no .env.')
  const storage = publish ? audioStorage(env) : null
  mkdirSync(out, { recursive: true })
  const release = []
  try {
    if (mode === '--gerar') release.push(lockJob(lockFile))
    if (storage) release.push(lockJob(uploadLock))
    if (mode === '--gerar' && existsSync(pendingFile)) {
      const { part } = JSON.parse(readFileSync(pendingFile, 'utf8'))
      if (!/^\.[a-z0-9-]+\.mp3\.parte-\d+$/.test(part) || !existsSync(join(out, part))) {
        throw new Error('Há um pedido interrompido em audio-out/.pedido-pendente.json. Confira seu uso no Google antes de retomar.')
      }
      unlinkSync(pendingFile)
    }
    const plans = selected.map(planCard)
    const records = storage ? await storage.registrations(plans.map(plan => plan.id)) : new Map()
    for (const plan of plans) plan.registered = records.get(plan.id)?.hash === plan.hash
    if (mode === '--enviar' && !flags.has('--todos') && plans.some(plan => !plan.cached && !plan.registered)) {
      throw new Error('Há MP3 pendentes. Gere os cards indicados antes do envio.')
    }

    const usage = readUsage()
    if (storage) await storage.prepareBucket()
    if (mode === '--gerar') {
      const month = currentMonth()
      const remoteUsed = storage ? await storage.registeredUsage() : 0
      const quota = { month, extra: Math.max(0, remoteUsed - (usage[month] ?? 0)) }
      const { used, billable } = report(plans, usage, remoteUsed)
      assertBudget(used, billable)
      for (const plan of plans) {
        if (plan.registered) continue
        await generate(plan, usage, quota)
        if (storage) await upload(plan, storage, records.get(plan.id))
      }
    } else {
      for (const plan of plans) {
        if (!plan.registered && plan.cached) await upload(plan, storage, records.get(plan.id))
      }
      const pending = plans.filter(plan => !plan.registered && !plan.cached).length
      console.log(`Publicados nesta seleção: ${plans.length - pending}/${plans.length}.`)
    }
    const used = storage ? await storage.registeredUsage() : usage[currentMonth()] ?? 0
    console.log(`Uso acumulado em ${currentMonth()}: ${used} / ${limit} caracteres${storage ? ' registrados no Supabase' : ''}.`)
  } finally {
    for (const unlock of release.reverse()) unlock()
  }
}

try {
  await main()
} catch (error) {
  // Mensagens do provedor e corpos HTTP podem conter credenciais.
  const message = error instanceof SyntaxError ? 'Arquivo JSON ou resposta inválida.' : error.message
  console.error(message)
  process.exitCode = 1
}
