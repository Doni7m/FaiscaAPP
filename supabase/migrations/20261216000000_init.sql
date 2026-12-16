-- Faísca: catálogo de ideias (leitura pública) e dados do usuário (cada um só vê os seus).

create table if not exists public.topics (
  slug text primary key,
  name text not null,
  sort smallint not null
);

create table if not exists public.sources (
  id bigint generated always as identity primary key,
  kind text not null,
  title text not null,
  author text,
  url text,
  public_domain boolean not null default false,
  unique nulls not distinct (title, author)
);

create table if not exists public.ideas (
  id text primary key,
  source_id bigint not null references public.sources(id),
  card_type text not null check (card_type in ('ideia', 'curiosidade', 'pergunta')),
  title text not null,
  body text not null,
  practice text,
  explanation text,
  example text,
  question text,
  original_excerpt text,
  reference text,
  thread_key text,
  thread_order smallint,
  status text not null default 'rascunho' check (status in ('rascunho', 'revisado', 'publicado', 'arquivado')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists ideas_thread_idx on public.ideas (thread_key, thread_order);

create table if not exists public.idea_topics (
  idea_id text not null references public.ideas(id) on delete cascade,
  topic_slug text not null references public.topics(slug),
  position smallint not null default 0,
  primary key (idea_id, topic_slug)
);

create index if not exists idea_topics_topic_idx on public.idea_topics (topic_slug);

-- Uma linha por ideia, no formato que o app usa.
create or replace view public.ideas_feed with (security_invoker = true) as
select
  i.id, i.card_type, i.title, i.body, i.practice, i.explanation, i.example, i.question,
  i.original_excerpt, i.reference, i.thread_key, i.thread_order, i.status,
  jsonb_build_object('kind', s.kind, 'title', s.title, 'author', s.author, 'url', s.url, 'public_domain', s.public_domain) as source,
  coalesce((select array_agg(t.topic_slug order by t.position) from public.idea_topics t where t.idea_id = i.id), '{}') as topics
from public.ideas i
join public.sources s on s.id = i.source_id
where i.status <> 'arquivado';

-- Perfil e dados pessoais, ligados ao login do Supabase Auth.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  theme text not null default 'dark' check (theme in ('dark', 'light')),
  daily_goal smallint not null default 5 check (daily_goal in (3, 5, 10)),
  onboarding_done boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.user_topic_weights (
  user_id uuid not null references auth.users(id) on delete cascade,
  topic_slug text not null references public.topics(slug),
  selected boolean not null default false,
  weight real not null default 0,
  primary key (user_id, topic_slug)
);

create table if not exists public.saved_ideas (
  user_id uuid not null references auth.users(id) on delete cascade,
  idea_id text not null references public.ideas(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, idea_id)
);

create table if not exists public.liked_ideas (
  user_id uuid not null references auth.users(id) on delete cascade,
  idea_id text not null references public.ideas(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, idea_id)
);

create table if not exists public.idea_views (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  idea_id text not null references public.ideas(id) on delete cascade,
  dwell_ms integer not null default 0,
  viewed_at timestamptz not null default now()
);

create index if not exists idea_views_user_idx on public.idea_views (user_id, viewed_at desc);

-- Cria o perfil quando alguém entra pela primeira vez (Google ou e-mail).
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'full_name', new.raw_user_meta_data ->> 'name'))
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.handle_new_user();

-- RLS
alter table public.topics enable row level security;
alter table public.sources enable row level security;
alter table public.ideas enable row level security;
alter table public.idea_topics enable row level security;
alter table public.profiles enable row level security;
alter table public.user_topic_weights enable row level security;
alter table public.saved_ideas enable row level security;
alter table public.liked_ideas enable row level security;
alter table public.idea_views enable row level security;

-- Catálogo: qualquer visitante lê; ninguém escreve pelo app (só via SQL/service role).
-- Na prévia, rascunhos também são visíveis. Antes do lançamento, troque para status = 'publicado'.
drop policy if exists "catalogo leitura" on public.topics;
create policy "catalogo leitura" on public.topics for select to anon, authenticated using (true);
drop policy if exists "catalogo leitura" on public.sources;
create policy "catalogo leitura" on public.sources for select to anon, authenticated using (true);
drop policy if exists "catalogo leitura" on public.ideas;
create policy "catalogo leitura" on public.ideas for select to anon, authenticated using (status <> 'arquivado');
drop policy if exists "catalogo leitura" on public.idea_topics;
create policy "catalogo leitura" on public.idea_topics for select to anon, authenticated using (true);

drop policy if exists "dono" on public.profiles;
create policy "dono" on public.profiles for all to authenticated
  using ((select auth.uid()) = id) with check ((select auth.uid()) = id);
drop policy if exists "dono" on public.user_topic_weights;
create policy "dono" on public.user_topic_weights for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
drop policy if exists "dono" on public.saved_ideas;
create policy "dono" on public.saved_ideas for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
drop policy if exists "dono" on public.liked_ideas;
create policy "dono" on public.liked_ideas for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
drop policy if exists "dono" on public.idea_views;
create policy "dono" on public.idea_views for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

grant select on public.ideas_feed to anon, authenticated;
