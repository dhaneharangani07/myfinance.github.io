-- Run this in Supabase: SQL Editor -> New query -> paste -> Run
create table public.docs (
  collection text not null,
  id text not null,
  data jsonb not null,
  updated_at timestamptz default now(),
  primary key (collection, id)
);

alter table public.docs enable row level security;

-- Quick start: anyone holding your anon key can read/write.
-- OK while the site URL is private; switch to an auth-based policy later.
create policy "open access" on public.docs
  for all using (true) with check (true);
