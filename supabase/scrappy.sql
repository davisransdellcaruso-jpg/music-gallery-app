-- Run once in Supabase: Dashboard → SQL Editor → New query → paste → Run.
--
-- Scrappy Dave: the private dental-scrap office map at /scrappydave.
-- Each office is a pin; each visit is a dated note. Pin colour comes from the visits:
--   no visits → gray, visited (no sale yet) → blue, sold once → gold, sold 2+ times → green.

create table if not exists public.scrappy_offices (
  id          uuid primary key default gen_random_uuid(),
  name        text not null,
  address     text,
  phone       text,
  contact     text,             -- who you talk to there
  latitude    double precision not null,
  longitude   double precision not null,
  created_at  timestamptz not null default now()
);

create table if not exists public.scrappy_visits (
  id          uuid primary key default gen_random_uuid(),
  office_id   uuid not null references public.scrappy_offices (id) on delete cascade,
  visited_on  date not null default current_date,
  bought      boolean not null default false,  -- did you buy scrap from them this visit?
  note        text,
  created_at  timestamptz not null default now()
);
create index if not exists scrappy_visits_office_idx on public.scrappy_visits (office_id, visited_on desc);

-- Server only: no public policies, so only the site's API (service role) can read or write.
alter table public.scrappy_offices enable row level security;
alter table public.scrappy_visits  enable row level security;
