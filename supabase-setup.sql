-- Shared map data: everyone can read; only listed editor accounts can write.
create table if not exists public.dbd_map_atlas_state (
  id text primary key check (id = 'main'),
  document jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.dbd_map_atlas_editors (
  user_id uuid primary key references auth.users (id) on delete cascade
);

alter table public.dbd_map_atlas_state enable row level security;
alter table public.dbd_map_atlas_editors enable row level security;

revoke all on table public.dbd_map_atlas_state from anon, authenticated;
grant select on table public.dbd_map_atlas_state to anon, authenticated;
grant insert, update on table public.dbd_map_atlas_state to authenticated;

revoke all on table public.dbd_map_atlas_editors from anon, authenticated;
grant select on table public.dbd_map_atlas_editors to authenticated;

drop policy if exists "Anyone can view shared map" on public.dbd_map_atlas_state;
create policy "Anyone can view shared map"
  on public.dbd_map_atlas_state for select to anon, authenticated
  using (true);

drop policy if exists "Listed editors can create shared map" on public.dbd_map_atlas_state;
create policy "Listed editors can create shared map"
  on public.dbd_map_atlas_state for insert to authenticated
  with check (exists (
    select 1 from public.dbd_map_atlas_editors e
    where e.user_id = (select auth.uid())
  ));

drop policy if exists "Listed editors can update shared map" on public.dbd_map_atlas_state;
create policy "Listed editors can update shared map"
  on public.dbd_map_atlas_state for update to authenticated
  using (exists (
    select 1 from public.dbd_map_atlas_editors e
    where e.user_id = (select auth.uid())
  ))
  with check (exists (
    select 1 from public.dbd_map_atlas_editors e
    where e.user_id = (select auth.uid())
  ));

drop policy if exists "Editors can view their own access" on public.dbd_map_atlas_editors;
create policy "Editors can view their own access"
  on public.dbd_map_atlas_editors for select to authenticated
  using (user_id = (select auth.uid()));

insert into public.dbd_map_atlas_state (id, document)
values ('main', null)
on conflict (id) do nothing;

-- After creating both accounts in Supabase Authentication > Users, run this
-- with their exact email addresses. Replace both example addresses first.
-- insert into public.dbd_map_atlas_editors (user_id)
-- select id from auth.users
-- where lower(email) in (lower('you@example.com'), lower('editor@example.com'))
-- on conflict (user_id) do nothing;

