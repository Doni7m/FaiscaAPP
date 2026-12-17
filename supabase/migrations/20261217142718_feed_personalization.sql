alter table public.profiles
  add column personality_version smallint,
  add column personality_scores smallint[],
  add column gender_identity text,
  add column sex_at_birth text,
  add constraint profiles_personality_version_check check (personality_version > 0),
  add constraint profiles_personality_scores_check check (
    personality_scores is null or (
      personality_version is not null
      and array_ndims(personality_scores) = 1
      and array_lower(personality_scores, 1) = 1
      and cardinality(personality_scores) = 5
      and array_position(personality_scores, null) is null
      and 0 <= all(personality_scores)
      and 16 >= all(personality_scores)
    )
  ),
  add constraint profiles_gender_identity_check check (gender_identity in ('woman', 'man', 'nonbinary', 'other')),
  add constraint profiles_sex_at_birth_check check (sex_at_birth in ('female', 'male', 'other')),
  add constraint profiles_demographics_require_questionnaire check (
    personality_scores is not null or (gender_identity is null and sex_at_birth is null)
  );

grant select, insert, update on public.profiles, public.user_topic_weights to authenticated;
grant select on public.topics, public.sources, public.ideas, public.idea_topics to anon, authenticated;

-- As políticas de proprietário das duas tabelas também se aplicam a esta função.
create function public.save_feed_preferences(
  p_user_id uuid,
  p_settings jsonb,
  p_topics text[],
  p_personalization jsonb
)
returns void
language plpgsql security invoker set search_path = ''
as $$
begin
  if p_user_id is null or p_user_id is distinct from (select auth.uid()) then
    raise exception 'Perfil indisponível para esta sessão' using errcode = '42501';
  end if;

  update public.profiles
    set theme = coalesce(p_settings ->> 'theme', theme),
        daily_goal = coalesce((p_settings ->> 'dailyGoal')::smallint, daily_goal),
        onboarding_done = onboarding_done or p_topics is not null,
        personality_version = case when p_personalization is null then personality_version
          else (p_personalization ->> 'version')::smallint end,
        personality_scores = case
          when p_personalization is null then personality_scores
          when jsonb_typeof(p_personalization -> 'scores') = 'array' then
            array(select value::smallint from jsonb_array_elements_text(p_personalization -> 'scores'))
          else null end,
        gender_identity = case when p_personalization is null then gender_identity else p_personalization ->> 'gender' end,
        sex_at_birth = case when p_personalization is null then sex_at_birth else p_personalization ->> 'sex' end,
        updated_at = now()
    where id = p_user_id;

  if not found then
    raise exception 'Perfil indisponível para esta sessão' using errcode = '42501';
  end if;

  if p_topics is not null then
    insert into public.user_topic_weights as existing (user_id, topic_slug, selected, weight)
      select p_user_id, slug, slug = any(p_topics), case when slug = any(p_topics) then 3 else -3 end
      from public.topics
      on conflict (user_id, topic_slug) do update
        set selected = excluded.selected, weight = excluded.weight
        where existing.selected is distinct from excluded.selected;
  end if;
end;
$$;

revoke all on function public.save_feed_preferences(uuid, jsonb, text[], jsonb) from public, anon;
grant execute on function public.save_feed_preferences(uuid, jsonb, text[], jsonb) to authenticated;
