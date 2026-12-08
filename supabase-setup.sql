-- Collaborative Arts: Supabase setup
-- Paste this whole file into Supabase → SQL Editor → New query, then click Run.
-- It is safe to run more than once.

---------------------------------------------------------------
-- 1. Tables. Each row stores one app object as JSON in "data".
---------------------------------------------------------------
create table if not exists public.ca_profiles  (id text primary key, data jsonb not null, owner uuid default auth.uid(), updated_at timestamptz not null default now());
create table if not exists public.ca_artworks  (id text primary key, data jsonb not null, owner uuid default auth.uid(), updated_at timestamptz not null default now());
create table if not exists public.ca_sessions  (id text primary key, data jsonb not null, owner uuid default auth.uid(), updated_at timestamptz not null default now());
create table if not exists public.ca_messages  (id text primary key, data jsonb not null, owner uuid default auth.uid(), updated_at timestamptz not null default now());

---------------------------------------------------------------
-- 2. Security: only signed-in people (including guests) can see or change anything.
---------------------------------------------------------------
alter table public.ca_profiles enable row level security;
alter table public.ca_artworks enable row level security;
alter table public.ca_sessions enable row level security;
alter table public.ca_messages enable row level security;

do $$
declare t text;
begin
  foreach t in array array['ca_profiles','ca_artworks','ca_sessions','ca_messages'] loop
    execute format('drop policy if exists "signed-in can read" on public.%I', t);
    execute format('create policy "signed-in can read" on public.%I for select to authenticated using (true)', t);
    execute format('drop policy if exists "add rows as yourself" on public.%I', t);
    execute format('create policy "add rows as yourself" on public.%I for insert to authenticated with check (owner = auth.uid())', t);
    execute format('drop policy if exists "delete your own rows" on public.%I', t);
    execute format('create policy "delete your own rows" on public.%I for delete to authenticated using (owner = auth.uid())', t);
    execute format('drop policy if exists "change your own rows" on public.%I', t);
    execute format('drop policy if exists "signed-in can update artworks" on public.%I', t);
    if t = 'ca_artworks' then
      -- Joining, approving and voting change an artwork someone else created, so any signed-in person may update artworks.
      execute format('create policy "signed-in can update artworks" on public.%I for update to authenticated using (true) with check (true)', t);
    else
      execute format('create policy "change your own rows" on public.%I for update to authenticated using (owner = auth.uid()) with check (owner = auth.uid())', t);
    end if;
  end loop;
end $$;

grant select, insert, update, delete on public.ca_profiles, public.ca_artworks, public.ca_sessions, public.ca_messages to authenticated;
revoke all on public.ca_profiles, public.ca_artworks, public.ca_sessions, public.ca_messages from anon;

---------------------------------------------------------------
-- 3. Functions the app calls.
---------------------------------------------------------------
-- Save an artwork. The shared lists (requests, collaborators, votes, approvedNew, splitVotes) are only changed
-- through ca_art_array, so two people acting at the same time never overwrite each other.
create or replace function public.ca_put_artwork(rid text, d jsonb)
returns jsonb language sql security invoker set search_path = public as $$
  insert into public.ca_artworks (id, data) values (rid, d)
  on conflict (id) do update
    set data = public.ca_artworks.data || (excluded.data - 'requests' - 'collaborators' - 'votes' - 'approvedNew' - 'splitVotes'),
        updated_at = now()
  returning data;
$$;

-- Add a value to, remove a value from, or clear one of an artwork's shared lists, in one step.
create or replace function public.ca_art_array(rid text, field text, val text, op text)
returns jsonb language plpgsql security invoker set search_path = public as $$
declare cur jsonb; result jsonb;
begin
  if field not in ('requests', 'collaborators', 'votes', 'approvedNew', 'splitVotes') then
    raise exception 'ca_art_array: field % is not allowed', field;
  end if;
  if op not in ('add', 'remove', 'clear') then
    raise exception 'ca_art_array: op % is not allowed', op;
  end if;
  update public.ca_artworks a
     set data = jsonb_set(a.data, array[field],
           case
             when op = 'clear' then '[]'::jsonb
             when op = 'add' and coalesce(a.data -> field, '[]'::jsonb) ? val then coalesce(a.data -> field, '[]'::jsonb)
             when op = 'add' then coalesce(a.data -> field, '[]'::jsonb) || to_jsonb(val)
             else coalesce((select jsonb_agg(e) from jsonb_array_elements(coalesce(a.data -> field, '[]'::jsonb)) e
                            where e <> to_jsonb(val)), '[]'::jsonb)
           end, true),
         updated_at = now()
   where a.id = rid
  returning a.data into result;
  return result;
end $$;

-- Reset the demo: remove every artwork, session and message (the app then re-creates the sample and demo artworks).
-- Profiles (nicknames) are kept. Returns the photo ids that were used, so the app can delete those files.
create or replace function public.ca_reset_demo()
returns setof text language plpgsql security definer set search_path = public as $$
begin
  return query
  with s as (delete from public.ca_sessions returning data ->> 'photoId' as p),
       a as (delete from public.ca_artworks returning data ->> 'startPhoto' as p),
       m as (delete from public.ca_messages returning 1)
  select p from s where p is not null and p <> ''
  union
  select p from a where p is not null and p <> '';
end $$;

revoke all on function public.ca_put_artwork(text, jsonb) from public, anon;
revoke all on function public.ca_art_array(text, text, text, text) from public, anon;
revoke all on function public.ca_reset_demo() from public, anon;
grant execute on function public.ca_put_artwork(text, jsonb) to authenticated;
grant execute on function public.ca_art_array(text, text, text, text) to authenticated;
grant execute on function public.ca_reset_demo() to authenticated;

---------------------------------------------------------------
-- 4. Live updates (chat, approvals, new sessions appear without refreshing).
---------------------------------------------------------------
do $$
declare t text;
begin
  foreach t in array array['ca_profiles','ca_artworks','ca_sessions','ca_messages'] loop
    if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = t) then
      execute format('alter publication supabase_realtime add table public.%I', t);
    end if;
  end loop;
end $$;

---------------------------------------------------------------
-- 5. Photo storage: a private bucket only signed-in people can use.
---------------------------------------------------------------
insert into storage.buckets (id, name, public) values ('ca-photos', 'ca-photos', false)
on conflict (id) do nothing;

drop policy if exists "ca photos: signed-in can view"   on storage.objects;
drop policy if exists "ca photos: signed-in can upload" on storage.objects;
drop policy if exists "ca photos: signed-in can update" on storage.objects;
drop policy if exists "ca photos: signed-in can delete" on storage.objects;
create policy "ca photos: signed-in can view"   on storage.objects for select to authenticated using (bucket_id = 'ca-photos');
create policy "ca photos: signed-in can upload" on storage.objects for insert to authenticated with check (bucket_id = 'ca-photos');
create policy "ca photos: signed-in can update" on storage.objects for update to authenticated using (bucket_id = 'ca-photos') with check (bucket_id = 'ca-photos');
create policy "ca photos: signed-in can delete" on storage.objects for delete to authenticated using (bucket_id = 'ca-photos');
