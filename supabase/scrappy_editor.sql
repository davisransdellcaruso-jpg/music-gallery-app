-- Scrappy Dave: lock "edit office details" to one device.
-- Paste into Supabase → SQL Editor → New query → Run (once).
--
-- After this, open /scrappydave on the device you want to edit from and tap
-- "Make this my editing device" at the bottom of any office. The first device to do that
-- becomes the only one that can edit office details and past visits.
--
-- To move editing to a different device later, run:   delete from public.scrappy_editor;
-- then claim it again from the new device.

create table if not exists public.scrappy_editor (
  id          int primary key default 1 check (id = 1),   -- only ever one row
  token_hash  text not null,
  claimed_at  timestamptz not null default now()
);
alter table public.scrappy_editor enable row level security;  -- server only
