-- Run this in Supabase Dashboard > SQL Editor > New query.
-- This table stores each user's EliteRide transactions as one private JSON document.
create table if not exists public.eliteride_user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  records jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.eliteride_user_data enable row level security;

-- Each account can read only its own records.
create policy "Users can read their own EliteRide data"
on public.eliteride_user_data for select
to authenticated
using (auth.uid() = user_id);

-- Each account can create only its own record row.
create policy "Users can insert their own EliteRide data"
on public.eliteride_user_data for insert
to authenticated
with check (auth.uid() = user_id);

-- Each account can update only its own record row.
create policy "Users can update their own EliteRide data"
on public.eliteride_user_data for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- Enables near-real-time updates to other signed-in devices.
alter publication supabase_realtime add table public.eliteride_user_data;
