-- Run once in Supabase: Dashboard → SQL Editor → New query → paste → Run.
-- Run it AFTER the code that goes with it is live (the shop's checkout used to
-- write to this table with the public key; the new code uses the private one).
--
-- 1. New columns on mailing_list
--    lang              the language they signed up in (en, es, pt, id)
--    unsubscribed_at   when they opted out (empty = still on the list)
--    imported_at       when you added them from your own list (empty = signed up on the site)
--    first_name, last_name
--    resend_synced_at  when they were added to Resend (empty = not yet)
alter table public.mailing_list add column if not exists lang text;
alter table public.mailing_list add column if not exists unsubscribed_at timestamptz;
alter table public.mailing_list add column if not exists resend_synced_at timestamptz;
alter table public.mailing_list add column if not exists imported_at timestamptz;
alter table public.mailing_list add column if not exists first_name text;
alter table public.mailing_list add column if not exists last_name text;

-- 2. Only your server can read or change the list, never a visitor's browser
alter table public.mailing_list enable row level security;
revoke all on public.mailing_list from anon, authenticated;

-- Your list at a glance
select
  count(*)                                                      as everyone,
  count(*) filter (where (verified or imported_at is not null) and unsubscribed_at is null)  as can_be_emailed,
  count(*) filter (where verified is not true and imported_at is null)                 as never_confirmed,
  count(*) filter (where unsubscribed_at is not null)           as unsubscribed
from public.mailing_list;
