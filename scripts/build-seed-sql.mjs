// Gera supabase/seed.sql a partir de supabase/seed/ideas.seed.json.
// Uso: npm run db:seed-sql   (rodar de novo atualiza as ideias existentes)
import { readFileSync, writeFileSync } from 'node:fs'

const topics = [
  ['filosofia', 'Filosofia'], ['estoicismo', 'Estoicismo'], ['psicologia', 'Psicologia'],
  ['historia', 'História'], ['ciencia', 'Ciência'], ['mecanica', 'Mecânica'],
  ['carros-e-motores', 'Carros e motores'], ['dinheiro', 'Dinheiro'], ['negocios', 'Negócios'],
  ['comunicacao', 'Comunicação'], ['habitos', 'Hábitos'], ['fe-e-espiritualidade', 'Fé e espiritualidade'],
  ['saude-do-corpo', 'Saúde do corpo'], ['natureza', 'Natureza'], ['tecnologia', 'Tecnologia'],
  ['arte', 'Arte'], ['linguas', 'Línguas'], ['curiosidades-do-dia-a-dia', 'Curiosidades do dia a dia'],
]

const ideas = JSON.parse(readFileSync(new URL('../supabase/seed/ideas.seed.json', import.meta.url), 'utf8'))
const q = value => value === null || value === undefined ? 'null'
  : typeof value === 'number' || typeof value === 'boolean' ? String(value)
  : typeof value === 'object' ? `'${JSON.stringify(value).replaceAll("'", "''")}'::jsonb`
  : `'${String(value).replaceAll("'", "''")}'`

const out = ['-- Gerado por scripts/build-seed-sql.mjs. Não edite à mão.', 'begin;', '']

out.push('insert into public.topics (slug, name, sort) values')
out.push(topics.map(([slug, name], i) => `  (${q(slug)}, ${q(name)}, ${i + 1})`).join(',\n'))
out.push('on conflict (slug) do update set name = excluded.name, sort = excluded.sort;', '')

const sources = new Map()
for (const { source } of ideas) sources.set(`${source.title}\u0000${source.author ?? ''}`, source)
out.push('insert into public.sources (kind, title, author, url, public_domain) values')
out.push([...sources.values()].map(s => `  (${q(s.kind)}, ${q(s.title)}, ${q(s.author)}, ${q(s.url)}, ${q(s.public_domain)})`).join(',\n'))
out.push('on conflict (title, author) do update set kind = excluded.kind, url = excluded.url, public_domain = excluded.public_domain;', '')

for (const idea of ideas) {
  const s = idea.source
  out.push(`insert into public.ideas (id, source_id, card_type, title, body, practice, explanation, example, question, original_excerpt, reference, thread_key, thread_order, status, image)
select ${[idea.id, null, idea.card_type, idea.title, idea.body, idea.practice, idea.explanation, idea.example, idea.question, idea.original_excerpt, idea.reference, idea.thread_key, idea.thread_order, idea.status, idea.image ?? null].map((v, i) => i === 1 ? 's.id' : q(v)).join(', ')}
from public.sources s where s.title = ${q(s.title)} and s.author is not distinct from ${q(s.author)}
on conflict (id) do update set source_id = excluded.source_id, card_type = excluded.card_type, title = excluded.title, body = excluded.body,
  practice = excluded.practice, explanation = excluded.explanation, example = excluded.example, question = excluded.question,
  original_excerpt = excluded.original_excerpt, reference = excluded.reference, thread_key = excluded.thread_key,
  thread_order = excluded.thread_order, status = excluded.status, image = excluded.image, updated_at = now();`)
}
out.push('')

out.push(`delete from public.idea_topics where idea_id in (${ideas.map(i => q(i.id)).join(', ')});`)
out.push('insert into public.idea_topics (idea_id, topic_slug, position) values')
out.push(ideas.flatMap(i => i.topics.map((t, p) => `  (${q(i.id)}, ${q(t)}, ${p})`)).join(',\n') + ';', '')

out.push('commit;', '')
writeFileSync(new URL('../supabase/seed.sql', import.meta.url), out.join('\n'))
console.log(`supabase/seed.sql: ${topics.length} temas, ${sources.size} fontes, ${ideas.length} ideias`)
