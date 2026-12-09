-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run
create table public.reports (
  num bigint generated always as identity primary key,
  code text not null,
  token text not null unique,
  name text not null,
  age text, loc text, ref text, phone text, cnic text, addr text, time text,
  pages jsonb not null,
  created timestamptz not null default now()
);
-- Lock the table: only the server (secret key) can read or write it.
alter table public.reports enable row level security;
revoke all on public.reports from anon, authenticated;
