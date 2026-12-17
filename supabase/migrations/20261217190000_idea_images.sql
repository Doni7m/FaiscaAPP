-- Imagem opcional de cada card: arquivo livre (domínio público ou licença aberta) do Wikimedia Commons,
-- reduzido e servido pelo próprio app em /cards/<id>.webp. `page` aponta para o arquivo original no Commons.
-- Formato: {"url", "alt", "credit", "license", "page", "width", "height"}.
alter table public.ideas add column if not exists image jsonb;

alter table public.ideas drop constraint if exists ideas_image_check;
alter table public.ideas add constraint ideas_image_check check (
  image is null or (
    jsonb_typeof(image) = 'object'
    and (image ->> 'url' like '/cards/%' or image ->> 'url' like 'https://%')
    and coalesce(image ->> 'alt', '') <> ''
    and coalesce(image ->> 'credit', '') <> ''
    and coalesce(image ->> 'license', '') <> ''
    and image ->> 'page' like 'https://%'
  )
);

-- Nova coluna no fim da view, para manter as colunas existentes no mesmo lugar.
create or replace view public.ideas_feed with (security_invoker = true) as
select
  i.id, i.card_type, i.title, i.body, i.practice, i.explanation, i.example, i.question,
  i.original_excerpt, i.reference, i.thread_key, i.thread_order, i.status,
  jsonb_build_object('kind', s.kind, 'title', s.title, 'author', s.author, 'url', s.url, 'public_domain', s.public_domain) as source,
  coalesce((select array_agg(t.topic_slug order by t.position) from public.idea_topics t where t.idea_id = i.id), '{}') as topics,
  i.image
from public.ideas i
join public.sources s on s.id = i.source_id
where i.status <> 'arquivado';

grant select on public.ideas_feed to anon, authenticated;
