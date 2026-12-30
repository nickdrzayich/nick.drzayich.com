-- nick.drzayich.com — run once in the NEW Supabase project's SQL editor.
-- This project must be separate from the drzayich.com archive project.
-- Single-user archive: only nickdrzayich@gmail.com can read/write anything.
-- If Nick signs in with a different email, change it everywhere below AND
-- in config.js (ALLOWED_EMAIL) before running.

create extension if not exists pgcrypto;

create table if not exists public.media_items (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  type text not null check (type in ('video', 'audio', 'picture')),
  source text not null check (source in ('youtube', 'storage')),
  youtube_id text,
  storage_path text,
  thumbnail_url text,
  taken_at date,
  created_at timestamptz not null default now()
);

alter table public.media_items enable row level security;

drop policy if exists "nick only select" on public.media_items;
drop policy if exists "nick only insert" on public.media_items;
drop policy if exists "nick only update" on public.media_items;
drop policy if exists "nick only delete" on public.media_items;

create policy "nick only select" on public.media_items
  for select to authenticated
  using ((auth.jwt() ->> 'email') = 'nickdrzayich@gmail.com');

create policy "nick only insert" on public.media_items
  for insert to authenticated
  with check ((auth.jwt() ->> 'email') = 'nickdrzayich@gmail.com');

create policy "nick only update" on public.media_items
  for update to authenticated
  using ((auth.jwt() ->> 'email') = 'nickdrzayich@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'nickdrzayich@gmail.com');

create policy "nick only delete" on public.media_items
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'nickdrzayich@gmail.com');

-- Private storage bucket for hard-drive uploads.
insert into storage.buckets (id, name, public)
values ('archive-media', 'archive-media', false)
on conflict (id) do update set public = false;

drop policy if exists "nick only storage select" on storage.objects;
drop policy if exists "nick only storage insert" on storage.objects;
drop policy if exists "nick only storage update" on storage.objects;
drop policy if exists "nick only storage delete" on storage.objects;

create policy "nick only storage select" on storage.objects
  for select to authenticated
  using (bucket_id = 'archive-media'
         and (auth.jwt() ->> 'email') = 'nickdrzayich@gmail.com');

create policy "nick only storage insert" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'archive-media'
              and (auth.jwt() ->> 'email') = 'nickdrzayich@gmail.com');

create policy "nick only storage update" on storage.objects
  for update to authenticated
  using (bucket_id = 'archive-media'
         and (auth.jwt() ->> 'email') = 'nickdrzayich@gmail.com')
  with check (bucket_id = 'archive-media'
              and (auth.jwt() ->> 'email') = 'nickdrzayich@gmail.com');

create policy "nick only storage delete" on storage.objects
  for delete to authenticated
  using (bucket_id = 'archive-media'
         and (auth.jwt() ->> 'email') = 'nickdrzayich@gmail.com');

-- After running this:
-- 1. Authentication → Users → Add user: create Nick's one login
--    (email + password he sets). Disable public sign-ups:
--    Authentication → Providers → Email → turn OFF "Allow new users to sign up"
--    if available on the plan, so nobody else can register.
-- 2. Project Settings → API: copy Project URL + anon public key into config.js.
--    Never copy the service_role key into the repo.
