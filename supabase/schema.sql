-- Gatherly initial Supabase schema
-- Run in Supabase SQL Editor. RLS keeps guest contact details private.
create table if not exists public.events (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null,
  event_date date not null,
  event_time time not null,
  location text not null,
  description text not null,
  capacity integer not null check (capacity > 0),
  tone text not null default 'community',
  image text not null default '',
  host text not null,
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now()
);

create table if not exists public.registrations (
  id uuid primary key default gen_random_uuid(),
  event_id uuid not null references public.events(id) on delete cascade,
  attendee_id uuid not null references auth.users(id) on delete cascade,
  attendee_name text not null,
  attendee_email text not null,
  created_at timestamptz not null default now(),
  unique (event_id, attendee_id)
);

alter table public.events enable row level security;
alter table public.registrations enable row level security;

drop policy if exists "Anyone can view events" on public.events;
create policy "Anyone can view events" on public.events for select using (true);
drop policy if exists "Signed-in users can create own events" on public.events;
create policy "Signed-in users can create own events" on public.events for insert to authenticated with check (auth.uid() = created_by);
drop policy if exists "Owners can update own events" on public.events;
create policy "Owners can update own events" on public.events for update to authenticated using (auth.uid() = created_by) with check (auth.uid() = created_by);
drop policy if exists "Owners can delete own events" on public.events;
create policy "Owners can delete own events" on public.events for delete to authenticated using (auth.uid() = created_by);

drop policy if exists "Attendees and event owners can view registrations" on public.registrations;
create policy "Attendees and event owners can view registrations" on public.registrations for select to authenticated using (
  auth.uid() = attendee_id or exists (
    select 1 from public.events e where e.id = event_id and e.created_by = auth.uid()
  )
);
drop policy if exists "Signed-in users can register themselves" on public.registrations;
create policy "Signed-in users can register themselves" on public.registrations for insert to authenticated with check (
  auth.uid() = attendee_id and lower(attendee_email) = lower(auth.jwt() ->> 'email')
);
drop policy if exists "Attendees or event owners can cancel" on public.registrations;
create policy "Attendees or event owners can cancel" on public.registrations for delete to authenticated using (
  auth.uid() = attendee_id or exists (
    select 1 from public.events e where e.id = event_id and e.created_by = auth.uid()
  )
);

grant select on public.events to anon, authenticated;
grant insert, update, delete on public.events to authenticated;
grant select, insert, delete on public.registrations to authenticated;

