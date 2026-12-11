-- Scrappy Dave: add John B Dove (Perrysburg, OH) with the 200 g buy on March 12, 2026.
-- Paste into Supabase → SQL Editor → New query → Run. Safe to run more than once.
-- The pin is placed automatically the next time /scrappydave is opened.

with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'John B Dove', 'Perrysburg, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'John B Dove' and city is not distinct from 'Perrysburg, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, '2026-03-12'::date, true, 200::numeric, null, now()
from o;
