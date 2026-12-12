-- Waitlist for the marketing homepage. Do not apply from this change.

create table if not exists public.waitlist (
  id uuid primary key default gen_random_uuid(),
  email text not null,
  church_leader boolean not null default false,
  source text,
  created_at timestamptz not null default now(),
  constraint waitlist_email_format check (
    email ~* '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'
  )
);

create unique index if not exists waitlist_email_lower_uidx
  on public.waitlist (lower(email));

alter table public.waitlist enable row level security;
alter table public.waitlist force row level security;

create policy waitlist_insert_anon_authenticated
  on public.waitlist
  for insert
  to anon, authenticated
  with check (true);

revoke select, update, delete, truncate, references, trigger on public.waitlist from anon, authenticated;
grant insert on public.waitlist to anon, authenticated;
