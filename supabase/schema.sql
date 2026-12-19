-- Run once in Supabase: SQL Editor > New query > paste > Run.

-- One row per problem (its attempts) plus one for the end-of-January check.
create table if not exists public.docs (
  user_id    uuid        not null default auth.uid() references auth.users on delete cascade,
  id         text        not null check (id ~ '^[a-z0-9-]{1,100}$'),
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

-- Row-level security: each signed-in user can only see and change their own rows.
alter table public.docs enable row level security;

drop policy if exists "own rows" on public.docs;
create policy "own rows" on public.docs
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

-- Live updates: send changes to open pages on your other laptop.
do $$ begin
  alter publication supabase_realtime add table public.docs;
exception when duplicate_object then null;
end $$;
