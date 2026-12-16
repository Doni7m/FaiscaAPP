-- Registra cada entrada e garante perfil para contas criadas antes do gatilho.

alter table public.profiles add column if not exists last_seen_at timestamptz;
alter table public.profiles add column if not exists sign_in_count integer not null default 0;
alter table public.profiles add column if not exists avatar_url text;
alter table public.profiles add column if not exists updated_at timestamptz not null default now();

insert into public.profiles (id, display_name, avatar_url)
select u.id,
  coalesce(u.raw_user_meta_data ->> 'full_name', u.raw_user_meta_data ->> 'name'),
  u.raw_user_meta_data ->> 'avatar_url'
from auth.users u
on conflict (id) do nothing;

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (id, display_name, avatar_url)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', new.raw_user_meta_data ->> 'name'),
    new.raw_user_meta_data ->> 'avatar_url'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

-- Chamado pelo app a cada abertura com sessão: marca a entrada e devolve o perfil.
create or replace function public.register_visit()
returns public.profiles language plpgsql security invoker set search_path = '' as $$
declare
  result public.profiles;
begin
  insert into public.profiles (id, last_seen_at, sign_in_count)
  values ((select auth.uid()), now(), 1)
  on conflict (id) do update set last_seen_at = now(), sign_in_count = public.profiles.sign_in_count + 1, updated_at = now()
  returning * into result;
  return result;
end;
$$;

revoke execute on function public.register_visit() from public, anon;
grant execute on function public.register_visit() to authenticated;
