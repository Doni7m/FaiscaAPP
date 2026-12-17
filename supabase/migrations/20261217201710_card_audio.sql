create table if not exists public.card_audio (
  card_id text primary key references public.ideas(id) on delete cascade,
  arquivo text not null unique,
  hash text not null check (hash ~ '^[0-9a-f]{10}$'),
  segundos double precision not null check (segundos > 0 and segundos < 'Infinity'::double precision),
  caracteres integer not null check (caracteres > 0),
  voz text not null check (voz <> ''),
  criado_em timestamptz not null default now(),
  check (arquivo = card_id || '-' || hash || '.mp3')
);

alter table public.card_audio enable row level security;
revoke all on table public.card_audio from public, anon, authenticated;
grant select on table public.card_audio to anon, authenticated;
grant select, insert, update, delete on table public.card_audio to service_role;

drop policy if exists "leitura pública dos áudios" on public.card_audio;
create policy "leitura pública dos áudios" on public.card_audio
  for select to anon, authenticated using (true);

create or replace function public.card_audio_uso_mes()
returns bigint
language sql
stable
security invoker
set search_path = ''
as $$
  select coalesce(sum(caracteres), 0)
  from public.card_audio
  where criado_em >= date_trunc('month', now(), 'America/Los_Angeles')
    and criado_em <= now();
$$;

revoke all on function public.card_audio_uso_mes() from public, anon, authenticated;
grant execute on function public.card_audio_uso_mes() to service_role;

create or replace view public.ideas_feed with (security_invoker = true) as
select
  i.id, i.card_type, i.title, i.body, i.practice, i.explanation, i.example, i.question,
  i.original_excerpt, i.reference, i.thread_key, i.thread_order, i.status,
  jsonb_build_object('kind', s.kind, 'title', s.title, 'author', s.author, 'url', s.url, 'public_domain', s.public_domain) as source,
  coalesce((select array_agg(t.topic_slug order by t.position) from public.idea_topics t where t.idea_id = i.id), '{}') as topics,
  i.image,
  case when a.card_id is not null then jsonb_build_object('arquivo', a.arquivo) end as audio
from public.ideas i
join public.sources s on s.id = i.source_id
left join public.card_audio a on a.card_id = i.id
where i.status <> 'arquivado';

grant select on public.ideas_feed to anon, authenticated;
