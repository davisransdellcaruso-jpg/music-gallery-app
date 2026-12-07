-- Scrappy Dave: all offices so far (first 36 + the trip notes), plus grams, unknown dates,
-- office notes and approximate pins.
-- Paste ALL of it into Supabase → SQL Editor → New query → Run.
-- Safe to run more than once: an office already there (same name and city) is skipped.

alter table public.scrappy_offices add column if not exists city text;
alter table public.scrappy_offices add column if not exists notes text;
alter table public.scrappy_offices add column if not exists approx boolean not null default false;
alter table public.scrappy_offices alter column latitude  drop not null;
alter table public.scrappy_offices alter column longitude drop not null;
alter table public.scrappy_visits  add column if not exists grams numeric;
alter table public.scrappy_visits  alter column visited_on drop not null;

-- Schaeffer Dental Okemos
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Schaeffer Dental Okemos', 'Okemos, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Schaeffer Dental Okemos' and city is not distinct from 'Okemos, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-09-11'::date, true, 39::numeric, '39 g in 3 months. Lindy and Debra are the gatekeepers for Dr. Benjamin.'::text)
) as v(i, d, b, g, n);

-- Schaeffer Dental Lansing
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Schaeffer Dental Lansing', 'Lansing, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Schaeffer Dental Lansing' and city is not distinct from 'Lansing, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-09-14'::date, true, 200::numeric, 'Amber'::text)
) as v(i, d, b, g, n);

-- Schaeffer Dental East Lansing
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Schaeffer Dental East Lansing', 'East Lansing, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Schaeffer Dental East Lansing' and city is not distinct from 'East Lansing, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-09-11'::date, true, 8.4::numeric, 'Ava. 8.4 g in 3 months.'::text)
) as v(i, d, b, g, n);

-- Progressive Periodontics
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Progressive Periodontics', 'Lansing, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Progressive Periodontics' and city is not distinct from 'Lansing, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-09-12'::date, true, 511.8::numeric, 'Santos. Asked me to come back in a year.'::text)
) as v(i, d, b, g, n);

-- Dyras Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dyras Dental', 'Lansing, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dyras Dental' and city is not distinct from 'Lansing, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-09-11'::date, true, 20.4::numeric, 'Heather / Nicole. "Come back at the top of the year."'::text)
) as v(i, d, b, g, n);

-- MB Dental Solutions
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'MB Dental Solutions', 'Mason, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'MB Dental Solutions' and city is not distinct from 'Mason, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 9.4::numeric, 'Marty. Office just getting up and running, check in 3 months.'::text)
) as v(i, d, b, g, n);

-- Schaeffer Dental Howell
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Schaeffer Dental Howell', 'Howell, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Schaeffer Dental Howell' and city is not distinct from 'Howell, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 133.4::numeric, 'Brittany. A year''s worth. Told her I''d check in in six months.'::text)
) as v(i, d, b, g, n);

-- Flint Family Dentistry (Dr. Daneshvar)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Flint Family Dentistry (Dr. Daneshvar)', 'Flint, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Flint Family Dentistry (Dr. Daneshvar)' and city is not distinct from 'Flint, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-06-29'::date, true, 30::numeric, 'Aida at the front, Ashley watched me.'::text)
) as v(i, d, b, g, n);

-- Dr. Naik
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Naik', 'Flint, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Naik' and city is not distinct from 'Flint, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-06-29'::date, true, 66::numeric, 'Dealt with Dr. N directly.'::text)
) as v(i, d, b, g, n);

-- Martin Werschky DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Martin Werschky DDS', 'Flint, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Martin Werschky DDS' and city is not distinct from 'Flint, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-10-02'::date, true, 768::numeric, 'Round 2. Bridget.'::text)
) as v(i, d, b, g, n);

-- Cheboygan Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Cheboygan Family Dentistry', 'Cheboygan, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Cheboygan Family Dentistry' and city is not distinct from 'Cheboygan, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-11'::date, true, 69::numeric, 'Dr. Rindfusz (pronounced "Rined Fuse").'::text)
) as v(i, d, b, g, n);

-- North Pine Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'North Pine Dental', 'Beulah, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'North Pine Dental' and city is not distinct from 'Beulah, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 178::numeric, 'Vicki. 2023.'::text),
    (1, null::date, true, 36::numeric, 'Heather. July 2026.'::text)
) as v(i, d, b, g, n);

-- Gaylord Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Gaylord Family Dentistry', 'Gaylord, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Gaylord Family Dentistry' and city is not distinct from 'Gaylord, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 195::numeric, null::text),
    (1, null::date, true, 39::numeric, 'July 2023.'::text)
) as v(i, d, b, g, n);

-- Main Oak Dental (Dr. Hoyner)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Main Oak Dental (Dr. Hoyner)', 'Gaylord, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Main Oak Dental (Dr. Hoyner)' and city is not distinct from 'Gaylord, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 75::numeric, 'July 2023.'::text)
) as v(i, d, b, g, n);

-- Otsego Dental (Dr. Harbin)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Otsego Dental (Dr. Harbin)', 'Gaylord, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Otsego Dental (Dr. Harbin)' and city is not distinct from 'Gaylord, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 20::numeric, 'July 2023.'::text)
) as v(i, d, b, g, n);

-- Robert Cady DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Robert Cady DDS', 'Saginaw, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Robert Cady DDS' and city is not distinct from 'Saginaw, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 50::numeric, 'Jackie. Gram amount unknown, 50 g is a placeholder.'::text)
) as v(i, d, b, g, n);

-- Nicole Paxson DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Nicole Paxson DDS', 'Saginaw, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Nicole Paxson DDS' and city is not distinct from 'Saginaw, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 20::numeric, 'Heather & Tanner.'::text)
) as v(i, d, b, g, n);

-- Paul W. Allen DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Paul W. Allen DDS', 'Saginaw, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Paul W. Allen DDS' and city is not distinct from 'Saginaw, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 100::numeric, 'Kristin & Sarah. Dec 2023.'::text)
) as v(i, d, b, g, n);

-- Veera Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Veera Dental', 'Saginaw, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Veera Dental' and city is not distinct from 'Saginaw, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-12-08'::date, true, 24::numeric, 'Linda.'::text)
) as v(i, d, b, g, n);

-- Gentle Family Dentistry (Dr. Plumley)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Gentle Family Dentistry (Dr. Plumley)', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Gentle Family Dentistry (Dr. Plumley)' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, true, 534::numeric, 'Lunch, left a voicemail. Tammy at the front, Carrie handles it.'::text),
    (1, null::date, false, null::numeric, 'Round 2: came in to leave donuts.'::text)
) as v(i, d, b, g, n);

-- David Novak DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'David Novak DDS', 'Kalamazoo, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'David Novak DDS' and city is not distinct from 'Kalamazoo, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 35::numeric, 'Natalie. Make an appointment in case she''s busy.'::text)
) as v(i, d, b, g, n);

-- Michigan Perio
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Michigan Perio', 'Canton, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Michigan Perio' and city is not distinct from 'Canton, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-20'::date, true, 40::numeric, 'Jordan.'::text)
) as v(i, d, b, g, n);

-- Brightside Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Brightside Dental', 'Canton, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Brightside Dental' and city is not distinct from 'Canton, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 10::numeric, 'Alyssa. 9 offices; Chris works at the office in Livonia. Check all 9 offices.'::text)
) as v(i, d, b, g, n);

-- Walter Phillips DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Walter Phillips DDS', 'Canton, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Walter Phillips DDS' and city is not distinct from 'Canton, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-29'::date, true, 36::numeric, null::text)
) as v(i, d, b, g, n);

-- Metropolitan Dental Center (Dr. Ingber)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Metropolitan Dental Center (Dr. Ingber)', 'Clarkston, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Metropolitan Dental Center (Dr. Ingber)' and city is not distinct from 'Clarkston, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 144::numeric, 'Standard 780 rounded to 1000.'::text)
) as v(i, d, b, g, n);

-- Noelle Gailey DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Noelle Gailey DDS', 'Clarkston, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Noelle Gailey DDS' and city is not distinct from 'Clarkston, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 45::numeric, 'Terry.'::text)
) as v(i, d, b, g, n);

-- Clarkston Family Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Clarkston Family Dental', 'Clarkston, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Clarkston Family Dental' and city is not distinct from 'Clarkston, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 104::numeric, 'Heidi.'::text)
) as v(i, d, b, g, n);

-- Main St. Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Main St. Dentistry', 'Clarkston, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Main St. Dentistry' and city is not distinct from 'Clarkston, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 32::numeric, 'Lynette at the front, Kayla handles it.'::text)
) as v(i, d, b, g, n);

-- Marquette Family Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Marquette Family Dental', 'Marquette, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Marquette Family Dental' and city is not distinct from 'Marquette, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 180::numeric, 'Sarah.'::text)
) as v(i, d, b, g, n);

-- Lapeer City Dental (Dr. David Brower)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Lapeer City Dental (Dr. David Brower)', 'Lapeer, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Lapeer City Dental (Dr. David Brower)' and city is not distinct from 'Lapeer, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 4.1::numeric, 'Donna and Sheri. "Come on a Monday."'::text)
) as v(i, d, b, g, n);

-- Hunters Creek Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Hunters Creek Dental', 'Lapeer, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Hunters Creek Dental' and city is not distinct from 'Lapeer, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 59::numeric, '59 g in 4 months. Samantha handles it. Sonya is a kind dentist.'::text)
) as v(i, d, b, g, n);

-- Irish Rd. Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Irish Rd. Dental', 'Davison, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Irish Rd. Dental' and city is not distinct from 'Davison, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 8::numeric, 'Tara.'::text)
) as v(i, d, b, g, n);

-- Redwood Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Redwood Dental', 'Lapeer, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Redwood Dental' and city is not distinct from 'Lapeer, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 112.5::numeric, 'Anette.'::text)
) as v(i, d, b, g, n);

-- Today's Comfort Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Today''s Comfort Dental', 'Burton, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Today''s Comfort Dental' and city is not distinct from 'Burton, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, true, 131::numeric, 'Dr. Bundy. Dr. Bundy wants a gold coin.'::text),
    (1, null::date, true, 83::numeric, 'Dr. Rosenbrook.'::text)
) as v(i, d, b, g, n);

-- Marlette Family Dentistry (Dr. Mason)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Marlette Family Dentistry (Dr. Mason)', 'Marlette, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Marlette Family Dentistry (Dr. Mason)' and city is not distinct from 'Marlette, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-14'::date, true, 27::numeric, 'Low-volume office. Music lover: Eminem and Motown.'::text)
) as v(i, d, b, g, n);

-- Heart of the Thumb Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Heart of the Thumb Dentistry', 'Marlette, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Heart of the Thumb Dentistry' and city is not distinct from 'Marlette, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-28'::date, true, 82::numeric, 'Darlene and Laurie. Char is a kind hygienist with a 27-year-old daughter who plays guitar. Laurie''s dog Flynn is a 5-year-old labradoodle.'::text)
) as v(i, d, b, g, n);

-- CARE Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'CARE Dentistry', 'Benton Harbor, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'CARE Dentistry' and city is not distinct from 'Benton Harbor, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Kim: "Maybe I''ll throw his container out :)". Lindsay at the front.'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Kim tried.'::text)
) as v(i, d, b, g, n);

-- Kai Steele Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Kai Steele Dentistry', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Kai Steele Dentistry' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Marianne: "Already collected, try in 6 months."'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Marianne just had it picked up.'::text)
) as v(i, d, b, g, n);

-- David Miller DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'David Miller DDS', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'David Miller DDS' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Laura at the front. Sang song 1. Promising.'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Berrien Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Berrien Dental', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Berrien Dental' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Laurie & ?. Sang 2 songs, they took a video and will send it to the Dr.'::text),
    (1, '2026-06-16'::date, false, null::numeric, '"Rarely have anything."'::text)
) as v(i, d, b, g, n);

-- Stadium Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Stadium Dental', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Stadium Dental' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Sheri at the front. Weighed 50 g but they wanted to wait to sell (Northstar).'::text),
    (1, '2026-06-16'::date, false, null::numeric, '"Not ready." Tuesday is not a good day.'::text)
) as v(i, d, b, g, n);

-- Brown & Luczak
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Brown & Luczak', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Brown & Luczak' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Dianne & Aliyah: "Come back another time."'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Kay has my jar and will consider it. Very nice.'::text)
) as v(i, d, b, g, n);

-- Michigan Coast Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Michigan Coast Dental', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Michigan Coast Dental' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Emily: "Just sent in." Thinks Northstar. Will likely convert.'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Meghan, jar.'::text)
) as v(i, d, b, g, n);

-- Anjana Gupta DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Anjana Gupta DDS', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Anjana Gupta DDS' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Beth just sent it all in. Try next time.'::text)
) as v(i, d, b, g, n);

-- Dentures & Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dentures & Dental', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dentures & Dental' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'No one at the desk, try again.'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Griselda will collect 🤞'::text)
) as v(i, d, b, g, n);

-- Johansen Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Johansen Dentistry', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Johansen Dentistry' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Connie and Sandy will collect PFM.'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- David R. Ronto DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'David R. Ronto DDS', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'David R. Ronto DDS' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Dan will pass it along to Angie.'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Angie (assistant), jar.'::text)
) as v(i, d, b, g, n);

-- St. Joseph Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'St. Joseph Dentistry', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'St. Joseph Dentistry' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, '"Not interested."'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Ricardo (from Colombia) tried, but not today.'::text)
) as v(i, d, b, g, n);

-- Modern Dentistry Associates
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Modern Dentistry Associates', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Modern Dentistry Associates' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Cam will pass it along to the assistant.'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Positive interaction, not today.'::text)
) as v(i, d, b, g, n);

-- Stonegate Park Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Stonegate Park Dental', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Stonegate Park Dental' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-10-26'::date, false, null::numeric, 'Shelly will collect PFM.'::text),
    (1, '2026-06-16'::date, false, null::numeric, 'Check back.'::text)
) as v(i, d, b, g, n);

-- Boekeloo DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Boekeloo DDS', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Boekeloo DDS' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-16'::date, false, null::numeric, 'Brianna: "Very impressive."'::text)
) as v(i, d, b, g, n);

-- Smiles on Niles
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Smiles on Niles', 'St. Joseph, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Smiles on Niles' and city is not distinct from 'St. Joseph, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-16'::date, false, null::numeric, 'Mandy at the front, Dawn is the office assistant. Expect a sale!'::text)
) as v(i, d, b, g, n);

-- Harbor Country Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Harbor Country Dental', 'New Buffalo, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Harbor Country Dental' and city is not distinct from 'New Buffalo, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-16'::date, false, null::numeric, 'Lori says I''m first in line.'::text)
) as v(i, d, b, g, n);

-- Karwick Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Karwick Dental', 'Michigan City, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Karwick Dental' and city is not distinct from 'Michigan City, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-16'::date, false, null::numeric, 'Madelyn at the front, Amy (assistant) not in today. Loved the jingle.'::text)
) as v(i, d, b, g, n);

-- Michigan City Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Michigan City Dental', 'Michigan City, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Michigan City Dental' and city is not distinct from 'Michigan City, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-16'::date, false, null::numeric, 'Recycles their own, try again though.'::text)
) as v(i, d, b, g, n);

-- Center for Contemporary Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Center for Contemporary Dentistry', 'Michigan City, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Center for Contemporary Dentistry' and city is not distinct from 'Michigan City, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-16'::date, false, null::numeric, 'Courtney at the front, jar.'::text)
) as v(i, d, b, g, n);

-- South Shore Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'South Shore Family Dentistry', 'Michigan City, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'South Shore Family Dentistry' and city is not distinct from 'Michigan City, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-16'::date, false, null::numeric, 'Friends with a scrapper.'::text)
) as v(i, d, b, g, n);

-- Edgewood Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Edgewood Dental', 'Michigan City, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Edgewood Dental' and city is not distinct from 'Michigan City, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-16'::date, false, null::numeric, 'Jenn loved it, will use me and call.'::text)
) as v(i, d, b, g, n);

-- Michigan City Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Michigan City Family Dentistry', 'Michigan City, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Michigan City Family Dentistry' and city is not distinct from 'Michigan City, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-16'::date, false, null::numeric, 'Felicia said she''ll hit me up!'::text)
) as v(i, d, b, g, n);

-- Aspire Oral
insert into public.scrappy_offices (name, city, notes)
select 'Aspire Oral', 'Michigan City, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Aspire Oral' and city is not distinct from 'Michigan City, IN');

-- Destiny Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Destiny Dental', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Destiny Dental' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Brenda, very sweet, speaks Spanish. Doesn''t know anything about the scrapping scene, will pass along the jar and the info.'::text),
    (1, '2026-04-09'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Megan Anderson DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Megan Anderson DDS', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Megan Anderson DDS' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Karen was very sweet, called me "Scrappy Dave". Checked but no material. Follow up next time!'::text),
    (1, '2026-04-09'::date, false, null::numeric, 'Hannah will advocate for me.'::text)
) as v(i, d, b, g, n);

-- Elite Dental (Dr. Philip Wisniewski)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Elite Dental (Dr. Philip Wisniewski)', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Elite Dental (Dr. Philip Wisniewski)' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Ciera & Waverly at the front.'::text)
) as v(i, d, b, g, n);

-- Intercare Health Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Intercare Health Dental', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Intercare Health Dental' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Off route (maybe Dr. William Riggert?). Talked with Jenny and Laura, very nice. Janet handles material, maybe give Janet a call.'::text),
    (1, '2026-04-09'::date, false, null::numeric, 'Sang for Janet and left a jar.'::text)
) as v(i, d, b, g, n);

-- Marigold Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Marigold Family Dentistry', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Marigold Family Dentistry' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Tammy took a jar and will pass along the info. Follow up next time.'::text),
    (1, '2026-04-09'::date, false, null::numeric, '"1 day late": sent them in yesterday. Marcia.'::text)
) as v(i, d, b, g, n);

-- Douglas Bleyenburg DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Douglas Bleyenburg DDS', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Douglas Bleyenburg DDS' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Very loyal, not worth checking back.'::text)
) as v(i, d, b, g, n);

-- Shoreline Smiles (Dr. David Van Appledorn)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Shoreline Smiles (Dr. David Van Appledorn)', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Shoreline Smiles (Dr. David Van Appledorn)' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Left a jar with Charmin, very nice. Check back next time.'::text),
    (1, '2026-04-09'::date, true, 21::numeric, null::text)
) as v(i, d, b, g, n);

-- Holland Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Holland Family Dentistry', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Holland Family Dentistry' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Don''t do this.'::text),
    (1, '2026-04-09'::date, false, null::numeric, 'No.'::text)
) as v(i, d, b, g, n);

-- Hillary Lane DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Hillary Lane DDS', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Hillary Lane DDS' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Left a jar, follow up.'::text),
    (1, '2026-04-09'::date, false, null::numeric, 'Mail it.'::text)
) as v(i, d, b, g, n);

-- Smile South Holland (Dr. John Anible)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Smile South Holland (Dr. John Anible)', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Smile South Holland (Dr. John Anible)' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Liz says they throw it away. Left a jar, check back in a month.'::text),
    (1, '2026-04-09'::date, true, 117::numeric, 'Dr. Mason remembered me from elsewhere. Jeu y Yendys (Sydney backwards) helped.'::text)
) as v(i, d, b, g, n);

-- Macatawa Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Macatawa Dental', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Macatawa Dental' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Left a jar, check in next time.'::text)
) as v(i, d, b, g, n);

-- Stratton Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Stratton Dental', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Stratton Dental' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'On vacation.'::text)
) as v(i, d, b, g, n);

-- Walters Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Walters Dental', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Walters Dental' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'On vacation.'::text)
) as v(i, d, b, g, n);

-- Strikwerda & Gardener
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Strikwerda & Gardener', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Strikwerda & Gardener' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-07-06'::date, false, null::numeric, 'Emilda handles scraps. Follow up next time.'::text)
) as v(i, d, b, g, n);

-- Anderson Family & Cosmetic Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Anderson Family & Cosmetic Dentistry', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Anderson Family & Cosmetic Dentistry' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-09'::date, false, null::numeric, '"All set."'::text)
) as v(i, d, b, g, n);

-- VanLambrouck Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'VanLambrouck Dental', 'Holland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'VanLambrouck Dental' and city is not distinct from 'Holland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-09'::date, false, null::numeric, 'Off route. Thinks they donate it.'::text)
) as v(i, d, b, g, n);

-- Bander Dental Group
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Bander Dental Group', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Bander Dental Group' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Abraham very friendly, sent them an email! Left a jar, said they were interested. Later (4/23/24): nope.'::text)
) as v(i, d, b, g, n);

-- Advance Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Advance Dental', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Advance Dental' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Nick took a jar, sang twice, very nice, seemed interested. Krista at the front. Check back, promising.'::text)
) as v(i, d, b, g, n);

-- Dr. Edgerle
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Edgerle', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Edgerle' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Kelly and April took a jar, impressed by my singing. Later (4/23/24): nope, April.'::text)
) as v(i, d, b, g, n);

-- Partners in Dental Care
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Partners in Dental Care', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Partners in Dental Care' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, '"Already a system in place." They will reach out if interested.'::text)
) as v(i, d, b, g, n);

-- Dr. Julie VanHoose
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Julie VanHoose', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Julie VanHoose' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Julie and Marsha very kind, may be willing to collect! Check back in a month or two.'::text)
) as v(i, d, b, g, n);

-- Dr. Robson
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Robson', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Robson' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Closed (long vacation?). Lynn passing along positive (4/23/24).'::text)
) as v(i, d, b, g, n);

-- Breton Gardens Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Breton Gardens Family Dentistry', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Breton Gardens Family Dentistry' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Closed (long vacation?).'::text)
) as v(i, d, b, g, n);

-- Dental Design
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dental Design', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dental Design' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Closed (long vacation), try tomorrow.'::text)
) as v(i, d, b, g, n);

-- Mulder Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Mulder Dental', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Mulder Dental' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Off route. Closed (long vacation?).'::text)
) as v(i, d, b, g, n);

-- Restore Perio and Implants
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Restore Perio and Implants', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Restore Perio and Implants' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Dr. Jordan really cool, weighed out their scraps: $5 worth, come back in a couple months. Jordan Delaney (front) and Jen (assistant).'::text)
) as v(i, d, b, g, n);

-- Burton Emergency Dental
insert into public.scrappy_offices (name, city, notes)
select 'Burton Emergency Dental', 'Grand Rapids, MI', 'Try them on a weekend (per Dr. Jordan at Restore Perio).'
where not exists (select 1 from public.scrappy_offices where name = 'Burton Emergency Dental' and city is not distinct from 'Grand Rapids, MI');

-- O'Rourke and Wonderly
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'O''Rourke and Wonderly', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'O''Rourke and Wonderly' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Closed (long vacation?).'::text)
) as v(i, d, b, g, n);

-- Smile Design Center
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Smile Design Center', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Smile Design Center' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Offered 30% more than Gladwell. Sandy was nice, took a jar.'::text)
) as v(i, d, b, g, n);

-- My Community Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'My Community Dental', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'My Community Dental' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Marisela might hook me up, look for an email.'::text)
) as v(i, d, b, g, n);

-- East GR Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'East GR Family Dentistry', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'East GR Family Dentistry' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Elias Dental?? Not open.'::text)
) as v(i, d, b, g, n);

-- Dr. Bartosczewicz
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Bartosczewicz', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Bartosczewicz' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, '"Not today."'::text)
) as v(i, d, b, g, n);

-- Contemporary Family Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Contemporary Family Dental', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Contemporary Family Dental' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'They send in at the end of the month. Left a jar with Nick, very kind. Follow up.'::text)
) as v(i, d, b, g, n);

-- Dr. Breen
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Breen', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Breen' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Near Contemporary, not on route. Very nice young Dr, uses someone already. Revisit in a couple months and try to give them a quote.'::text)
) as v(i, d, b, g, n);

-- Precision Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Precision Dental', 'Grand Rapids, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Precision Dental' and city is not distinct from 'Grand Rapids, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2024-04-24'::date, false, null::numeric, 'Closed (long vacation?).'::text)
) as v(i, d, b, g, n);

-- Smith DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Smith DDS', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Smith DDS' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Stephanie was nice, left a jar.'::text)
) as v(i, d, b, g, n);

-- Helping Hands Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Helping Hands Dental', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Helping Hands Dental' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Medicaid office. Deb was sweet, will call me if they get anything.'::text)
) as v(i, d, b, g, n);

-- Cynthia Skiba DDS Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Cynthia Skiba DDS Family Dentistry', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Cynthia Skiba DDS Family Dentistry' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, '"Just sent in." Tammy will collect, I think!'::text)
) as v(i, d, b, g, n);

-- Family Dental Center Lavender
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Family Dental Center Lavender', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Family Dental Center Lavender' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Becky. Seemed like it will be a yes next time around.'::text)
) as v(i, d, b, g, n);

-- Kathryn Winkel DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Kathryn Winkel DDS', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Kathryn Winkel DDS' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Off route. Alyssa and Kara may collect PFM bridges.'::text)
) as v(i, d, b, g, n);

-- Northgate Precision Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Northgate Precision Dental', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Northgate Precision Dental' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Off route, next to McLaren. Closed, try again.'::text)
) as v(i, d, b, g, n);

-- McLaren Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'McLaren Dental', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'McLaren Dental' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, '"Don''t have any." Left a jar with Jennifer.'::text)
) as v(i, d, b, g, n);

-- John Carter DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'John Carter DDS', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'John Carter DDS' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'No need to come back.'::text)
) as v(i, d, b, g, n);

-- Mark G. Cadotte DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Mark G. Cadotte DDS', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Mark G. Cadotte DDS' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Off route. Sarah at the front. Follow up.'::text)
) as v(i, d, b, g, n);

-- Angel Cergnul DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Angel Cergnul DDS', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Angel Cergnul DDS' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Off route. Wendy is the office manager. Follow up.'::text)
) as v(i, d, b, g, n);

-- Knight Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Knight Dental', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Knight Dental' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Keep it in the family.'::text)
) as v(i, d, b, g, n);

-- Drakeview Dental Center
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Drakeview Dental Center', 'Midland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Drakeview Dental Center' and city is not distinct from 'Midland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Marie at the front. Follow up.'::text)
) as v(i, d, b, g, n);

-- Auburn Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Auburn Family Dentistry', 'Auburn, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Auburn Family Dentistry' and city is not distinct from 'Auburn, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'On the way to Bay City. Shannon: "Whoever gets ''em gets ''em." Next time.'::text)
) as v(i, d, b, g, n);

-- Hogue General Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Hogue General Dentistry', 'Bay City, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Hogue General Dentistry' and city is not distinct from 'Bay City, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Maddie at the front. Follow up.'::text)
) as v(i, d, b, g, n);

-- General Implant Dentistry (Randall N. Ruff DDS)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'General Implant Dentistry (Randall N. Ruff DDS)', 'Bay City, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'General Implant Dentistry (Randall N. Ruff DDS)' and city is not distinct from 'Bay City, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-07-19'::date, false, null::numeric, 'Kelly at the front. Next time. Music lovers.'::text)
) as v(i, d, b, g, n);

-- Brown City Health Center
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Brown City Health Center', 'Brown City, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Brown City Health Center' and city is not distinct from 'Brown City, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-14'::date, false, null::numeric, 'Chris (female), big fan. Check in in 6 months.'::text)
) as v(i, d, b, g, n);

-- Mark A. Lamb DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Mark A. Lamb DDS', 'Imlay City, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Mark A. Lamb DDS' and city is not distinct from 'Imlay City, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-14'::date, true, 0.5::numeric, 'Dr. Lamb just died, they''re selling the practice. Kim and Courtney. 0.5 g silver.'::text)
) as v(i, d, b, g, n);

-- Robert Young DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Robert Young DDS', 'Imlay City, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Robert Young DDS' and city is not distinct from 'Imlay City, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-14'::date, false, null::numeric, 'Lisa, jar.'::text)
) as v(i, d, b, g, n);

-- Henry Nichols DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Henry Nichols DDS', 'Imlay City, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Henry Nichols DDS' and city is not distinct from 'Imlay City, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-14'::date, false, null::numeric, 'Jordan, jar.'::text)
) as v(i, d, b, g, n);

-- Noffert Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Noffert Dental', 'Imlay City, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Noffert Dental' and city is not distinct from 'Imlay City, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-14'::date, false, null::numeric, 'Shelby, jar. Promising.'::text)
) as v(i, d, b, g, n);

-- Lake Huron Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Lake Huron Dental', 'Standish, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Lake Huron Dental' and city is not distinct from 'Standish, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-08'::date, false, null::numeric, 'Stacy will give me a try. Come back in October next year.'::text)
) as v(i, d, b, g, n);

-- Standish Family Dental Center
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Standish Family Dental Center', 'Standish, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Standish Family Dental Center' and city is not distinct from 'Standish, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-11-08'::date, false, null::numeric, 'Brianna will collect for me.'::text)
) as v(i, d, b, g, n);

-- Portland Family Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Portland Family Dental', 'Portland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Portland Family Dental' and city is not distinct from 'Portland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-10-31'::date, false, null::numeric, '"Just sent in." Left a jar with Alisha (subbing in).'::text)
) as v(i, d, b, g, n);

-- Portland Dentistry by Design
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Portland Dentistry by Design', 'Portland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Portland Dentistry by Design' and city is not distinct from 'Portland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-10-31'::date, false, null::numeric, 'Jill handles. "Someone picked up last week." Loved song 1.'::text)
) as v(i, d, b, g, n);

-- Dr. Jami Schneider
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Jami Schneider', 'Portland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Jami Schneider' and city is not distinct from 'Portland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-10-31'::date, false, null::numeric, '"Just sent in two days ago." Tracy very nice, will pass along the info. Jar.'::text)
) as v(i, d, b, g, n);

-- Tru Family Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Tru Family Dental', 'Portland, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Tru Family Dental' and city is not distinct from 'Portland, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-10-31'::date, true, 50::numeric, 'Ricki handles. Chrissy at the front, made her day.'::text)
) as v(i, d, b, g, n);

-- Gentle Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Gentle Dental', 'Potterville, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Gentle Dental' and city is not distinct from 'Potterville, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-10-31'::date, true, 25::numeric, 'Jason. Kenzie is the assistant. Come back in 3 months.'::text)
) as v(i, d, b, g, n);

-- Renee Owen DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Renee Owen DDS', 'Charlotte, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Renee Owen DDS' and city is not distinct from 'Charlotte, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2023-10-31'::date, true, 25::numeric, 'Hannah is my sweet contact.'::text)
) as v(i, d, b, g, n);

-- Hamtramck Dental Center
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Hamtramck Dental Center', 'Hamtramck, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Hamtramck Dental Center' and city is not distinct from 'Hamtramck, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-06'::date, false, null::numeric, 'Gave Jahan a jar.'::text)
) as v(i, d, b, g, n);

-- Alshaikh Nida DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Alshaikh Nida DDS', 'Hamtramck, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Alshaikh Nida DDS' and city is not distinct from 'Hamtramck, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-06'::date, false, null::numeric, 'No.'::text)
) as v(i, d, b, g, n);

-- Golani Dental Care
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Golani Dental Care', 'Hamtramck, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Golani Dental Care' and city is not distinct from 'Hamtramck, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-06'::date, false, null::numeric, 'No.'::text)
) as v(i, d, b, g, n);

-- Deluxe Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Deluxe Dental', 'Hamtramck, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Deluxe Dental' and city is not distinct from 'Hamtramck, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-06'::date, false, null::numeric, 'Check with Michelle. Gave the Dr a CD, he said he liked my music.'::text)
) as v(i, d, b, g, n);

-- Tulips Family Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Tulips Family Dental', 'Hamtramck, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Tulips Family Dental' and city is not distinct from 'Hamtramck, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-06'::date, false, null::numeric, 'Closed today.'::text)
) as v(i, d, b, g, n);

-- Smile Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Smile Dental', 'Hamtramck, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Smile Dental' and city is not distinct from 'Hamtramck, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-06'::date, false, null::numeric, 'No, check back.'::text)
) as v(i, d, b, g, n);

-- Florian Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Florian Dental', 'Hamtramck, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Florian Dental' and city is not distinct from 'Hamtramck, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-06'::date, false, null::numeric, 'No.'::text)
) as v(i, d, b, g, n);

-- Great Smile Dental Group
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Great Smile Dental Group', 'Hamtramck, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Great Smile Dental Group' and city is not distinct from 'Hamtramck, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-06'::date, false, null::numeric, 'Closed today.'::text)
) as v(i, d, b, g, n);

-- Dr. Joseph Odeesh
insert into public.scrappy_offices (name, city, notes)
select 'Dr. Joseph Odeesh', 'Hamtramck, MI', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Dr. Joseph Odeesh' and city is not distinct from 'Hamtramck, MI');

-- Ranim Sulliman DDS
insert into public.scrappy_offices (name, city, notes)
select 'Ranim Sulliman DDS', 'Hamtramck, MI', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Ranim Sulliman DDS' and city is not distinct from 'Hamtramck, MI');

-- Churubusco Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Churubusco Family Dentistry', 'Churubusco, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Churubusco Family Dentistry' and city is not distinct from 'Churubusco, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-05-06'::date, false, null::numeric, 'Melanie will pass it along.'::text)
) as v(i, d, b, g, n);

-- Turtle Town Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Turtle Town Dental', 'Churubusco, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Turtle Town Dental' and city is not distinct from 'Churubusco, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-05-06'::date, false, null::numeric, 'Not this time.'::text)
) as v(i, d, b, g, n);

-- Orange Door Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Orange Door Dental', 'Warsaw, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Orange Door Dental' and city is not distinct from 'Warsaw, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-05-06'::date, false, null::numeric, 'Dianne: "Would look at it, but not right now."'::text)
) as v(i, d, b, g, n);

-- Dr. Jasmine Gabriel Schlitt
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Jasmine Gabriel Schlitt', 'Warsaw, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Jasmine Gabriel Schlitt' and city is not distinct from 'Warsaw, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-05-06'::date, true, 240::numeric, 'Dr. Jazz. Her daughter Sophia is a cruise ship vocalist. Joyce at the front.'::text)
) as v(i, d, b, g, n);

-- Aegis Dental Group
insert into public.scrappy_offices (name, city, notes)
select 'Aegis Dental Group', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Aegis Dental Group' and city is not distinct from 'Warsaw, IN');

-- Dental Solutions
insert into public.scrappy_offices (name, city, notes)
select 'Dental Solutions', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Dental Solutions' and city is not distinct from 'Warsaw, IN');

-- Apex Dental Studio
insert into public.scrappy_offices (name, city, notes)
select 'Apex Dental Studio', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Apex Dental Studio' and city is not distinct from 'Warsaw, IN');

-- Warsaw Family Dentistry
insert into public.scrappy_offices (name, city, notes)
select 'Warsaw Family Dentistry', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Warsaw Family Dentistry' and city is not distinct from 'Warsaw, IN');

-- Lakeside Family Dentistry
insert into public.scrappy_offices (name, city, notes)
select 'Lakeside Family Dentistry', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Lakeside Family Dentistry' and city is not distinct from 'Warsaw, IN');

-- Van Wormer Family Dentistry
insert into public.scrappy_offices (name, city, notes)
select 'Van Wormer Family Dentistry', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Van Wormer Family Dentistry' and city is not distinct from 'Warsaw, IN');

-- Hollar Dental Group
insert into public.scrappy_offices (name, city, notes)
select 'Hollar Dental Group', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Hollar Dental Group' and city is not distinct from 'Warsaw, IN');

-- Edgewood Dental Care
insert into public.scrappy_offices (name, city, notes)
select 'Edgewood Dental Care', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Edgewood Dental Care' and city is not distinct from 'Warsaw, IN');

-- Shipley Dental Innovations
insert into public.scrappy_offices (name, city, notes)
select 'Shipley Dental Innovations', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Shipley Dental Innovations' and city is not distinct from 'Warsaw, IN');

-- East Center Dental
insert into public.scrappy_offices (name, city, notes)
select 'East Center Dental', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'East Center Dental' and city is not distinct from 'Warsaw, IN');

-- Oral Maxillofacial Surgery Associates (OMSA)
insert into public.scrappy_offices (name, city, notes)
select 'Oral Maxillofacial Surgery Associates (OMSA)', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Oral Maxillofacial Surgery Associates (OMSA)' and city is not distinct from 'Warsaw, IN');

-- Three Lakes Dental Wellness
insert into public.scrappy_offices (name, city, notes)
select 'Three Lakes Dental Wellness', 'Warsaw, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Three Lakes Dental Wellness' and city is not distinct from 'Warsaw, IN');

-- Elite Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Elite Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Elite Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, '"Don''t keep it." Left a jar with Chaprell.'::text)
) as v(i, d, b, g, n);

-- Familia Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Familia Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Familia Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Tayshia will collect 🤞'::text)
) as v(i, d, b, g, n);

-- Fort Wayne Dental Group
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Fort Wayne Dental Group', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Fort Wayne Dental Group' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Andrea will try to get my jar some love.'::text),
    (1, '2026-11-30'::date, false, null::numeric, 'Andrea enjoyed the song, but no.'::text)
) as v(i, d, b, g, n);

-- Legacy Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Legacy Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Legacy Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Left a jar with Jenny 🤞'::text),
    (1, '2026-11-30'::date, false, null::numeric, 'Nope.'::text)
) as v(i, d, b, g, n);

-- Fort Wayne Dentists
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Fort Wayne Dentists', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Fort Wayne Dentists' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Closed.'::text),
    (1, '2026-11-30'::date, false, null::numeric, 'Left a jar, they liked the song.'::text)
) as v(i, d, b, g, n);

-- DaVinci Dental Spa
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'DaVinci Dental Spa', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'DaVinci Dental Spa' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Amanda will advocate for me!'::text),
    (1, '2026-11-30'::date, false, null::numeric, 'Sara enjoyed the song.'::text)
) as v(i, d, b, g, n);

-- Sycamore Hills Dental Group
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Sycamore Hills Dental Group', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Sycamore Hills Dental Group' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Just introduced myself. Met Devon.'::text),
    (1, '2026-05-06'::date, true, 8::numeric, 'Appointment. Devon & Eve (Brie filmed, do it better for her next time).'::text),
    (2, '2026-11-30'::date, true, 35::numeric, 'Eve was sweet.'::text)
) as v(i, d, b, g, n);

-- Southwest Dental Center
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Southwest Dental Center', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Southwest Dental Center' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Jen said they don''t have any.'::text),
    (1, '2026-11-30'::date, false, null::numeric, 'Crystal at the front. Corporate, but they switch sometimes.'::text)
) as v(i, d, b, g, n);

-- Klinger Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Klinger Family Dentistry', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Klinger Family Dentistry' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Brie was happy, but none today.'::text),
    (1, '2026-11-30'::date, false, null::numeric, 'Brie was a no today, but happy to hear me.'::text)
) as v(i, d, b, g, n);

-- Summit Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Summit Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Summit Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Not today.'::text)
) as v(i, d, b, g, n);

-- Aegis Dental Group
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Aegis Dental Group', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Aegis Dental Group' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Lisbeth at the front, Natalie handles.'::text),
    (1, '2026-11-30'::date, false, null::numeric, 'Natalie handles. None today.'::text)
) as v(i, d, b, g, n);

-- Sonya Shively DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Sonya Shively DDS', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Sonya Shively DDS' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Deneen ("duh-neen") is on my team. "Love the vibe."'::text)
) as v(i, d, b, g, n);

-- Berger Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Berger Family Dentistry', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Berger Family Dentistry' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Kayla is on my side.'::text)
) as v(i, d, b, g, n);

-- Family Dentistry and Aesthetics
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Family Dentistry and Aesthetics', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Family Dentistry and Aesthetics' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, true, 112::numeric, 'From Dr. Gilbert and Dr. Emily. Renee is my contact.'::text),
    (1, '2026-11-30'::date, false, null::numeric, 'No, but check back.'::text)
) as v(i, d, b, g, n);

-- Prime Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Prime Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Prime Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Grace, jar.'::text)
) as v(i, d, b, g, n);

-- Marvel Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Marvel Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Marvel Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Cassidy and Esther, jar.'::text)
) as v(i, d, b, g, n);

-- AFDent Patient Friendly Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'AFDent Patient Friendly Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'AFDent Patient Friendly Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Tim is my guy, does it every 6 months (try September).'::text),
    (1, '2026-11-30'::date, false, null::numeric, 'Not today.'::text)
) as v(i, d, b, g, n);

-- Lakewood Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Lakewood Family Dentistry', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Lakewood Family Dentistry' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Rosie at the front, Tabitha handles.'::text),
    (1, '2026-11-30'::date, true, 11::numeric, 'Rosie!!'::text)
) as v(i, d, b, g, n);

-- The Dental House of Fort Wayne
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'The Dental House of Fort Wayne', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'The Dental House of Fort Wayne' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Kelly at the front.'::text),
    (1, '2026-11-30'::date, false, null::numeric, 'Not today.'::text)
) as v(i, d, b, g, n);

-- Marr & Thompson Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Marr & Thompson Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Marr & Thompson Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Deana handles.'::text)
) as v(i, d, b, g, n);

-- Simba Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Simba Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Simba Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Kos ("Ko-s") handles. Expect a call!'::text)
) as v(i, d, b, g, n);

-- Harrison Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Harrison Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Harrison Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Left a jar.'::text)
) as v(i, d, b, g, n);

-- Georgetown North Dental
insert into public.scrappy_offices (name, city, notes)
select 'Georgetown North Dental', 'Fort Wayne, IN', 'No notes from the 4/21/26 trip.'
where not exists (select 1 from public.scrappy_offices where name = 'Georgetown North Dental' and city is not distinct from 'Fort Wayne, IN');

-- Tooth Acres
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Tooth Acres', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Tooth Acres' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'No.'::text)
) as v(i, d, b, g, n);

-- Dupont Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dupont Family Dentistry', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dupont Family Dentistry' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Geyer Park Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Geyer Park Family Dentistry', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Geyer Park Family Dentistry' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Left jars, come back.'::text)
) as v(i, d, b, g, n);

-- Omni Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Omni Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Omni Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Unlikely, but try again.'::text)
) as v(i, d, b, g, n);

-- Timber Falls Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Timber Falls Family Dentistry', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Timber Falls Family Dentistry' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Joyce & Jamie, jar.'::text)
) as v(i, d, b, g, n);

-- Ruckman Oral Surgery
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Ruckman Oral Surgery', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Ruckman Oral Surgery' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, false, null::numeric, 'Left a jar with KC.'::text)
) as v(i, d, b, g, n);

-- Mark Stoner DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Mark Stoner DDS', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Mark Stoner DDS' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-21'::date, true, 39::numeric, null::text)
) as v(i, d, b, g, n);

-- Lima Road Dental
insert into public.scrappy_offices (name, city, notes)
select 'Lima Road Dental', 'Fort Wayne, IN', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Lima Road Dental' and city is not distinct from 'Fort Wayne, IN');

-- Aboite Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Aboite Dental', 'Fort Wayne, IN', null
  where not exists (select 1 from public.scrappy_offices where name = 'Aboite Dental' and city is not distinct from 'Fort Wayne, IN')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-11-30'::date, true, 35::numeric, 'Dr. Adie ("Aye Dee") / Adrienne. Chloe and Sara at the front.'::text)
) as v(i, d, b, g, n);

-- Lux Smiles Cosmetic
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Lux Smiles Cosmetic', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Lux Smiles Cosmetic' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, true, 13::numeric, 'Dr. Promton. Six years'' worth.'::text)
) as v(i, d, b, g, n);

-- Floss Lincoln Park
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Floss Lincoln Park', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Floss Lincoln Park' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'No, but try again (no jar).'::text)
) as v(i, d, b, g, n);

-- Chicago Dental Studio Lincoln
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Chicago Dental Studio Lincoln', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Chicago Dental Studio Lincoln' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Left a jar with Jennifer, very sweet.'::text)
) as v(i, d, b, g, n);

-- West End Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'West End Dental', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'West End Dental' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Lucy (office assistant), left a jar.'::text)
) as v(i, d, b, g, n);

-- LPS Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'LPS Dental', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'LPS Dental' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Jaclyn & Mika are fans, gonna put in a good word.'::text)
) as v(i, d, b, g, n);

-- LP Dental Specialists
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'LP Dental Specialists', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'LP Dental Specialists' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Follow up with Des. Dr in surgery till 2:30.'::text)
) as v(i, d, b, g, n);

-- Dental Professionals of Lincoln Park
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dental Professionals of Lincoln Park', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dental Professionals of Lincoln Park' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Grand Dental Oz Park
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Grand Dental Oz Park', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Grand Dental Oz Park' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Ron is the homie. Jar.'::text)
) as v(i, d, b, g, n);

-- Lincoln Park Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Lincoln Park Dentistry', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Lincoln Park Dentistry' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Loved it, but don''t have any scrap.'::text)
) as v(i, d, b, g, n);

-- Halsted Street Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Halsted Street Dental', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Halsted Street Dental' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Left a jar with Yasmin, check back.'::text)
) as v(i, d, b, g, n);

-- Advanced Dental Care
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Advanced Dental Care', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Advanced Dental Care' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Left a jar.'::text)
) as v(i, d, b, g, n);

-- LP Dental Studio
insert into public.scrappy_offices (name, city, notes)
select 'LP Dental Studio', 'Lincoln Park, Chicago, IL', 'No notes from the 6/10/26 trip.'
where not exists (select 1 from public.scrappy_offices where name = 'LP Dental Studio' and city is not distinct from 'Lincoln Park, Chicago, IL');

-- Diversey Dental Studio
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Diversey Dental Studio', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Diversey Dental Studio' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Weighed out 60 g, offered $600.'::text)
) as v(i, d, b, g, n);

-- Belmont Dental Care
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Belmont Dental Care', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Belmont Dental Care' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Dina, jar.'::text)
) as v(i, d, b, g, n);

-- Lincoln Dental Lounge
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Lincoln Dental Lounge', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Lincoln Dental Lounge' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, true, 16::numeric, 'Mariana. Likes EDM music!'::text)
) as v(i, d, b, g, n);

-- Pure Dental Spa
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Pure Dental Spa', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Pure Dental Spa' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Not interested.'::text)
) as v(i, d, b, g, n);

-- Smile On Dental Salon
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Smile On Dental Salon', 'Lincoln Park, Chicago, IL', null
  where not exists (select 1 from public.scrappy_offices where name = 'Smile On Dental Salon' and city is not distinct from 'Lincoln Park, Chicago, IL')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-10'::date, false, null::numeric, 'Sonya and Paloma are assistants and have my jar. Sang for Jailine ("jay-leen").'::text)
) as v(i, d, b, g, n);

-- Farwell Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Farwell Family Dentistry', 'Farwell, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Farwell Family Dentistry' and city is not distinct from 'Farwell, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-29'::date, false, null::numeric, 'Left a jar with Laurie. Follow up.'::text)
) as v(i, d, b, g, n);

-- Lake City Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Lake City Family Dentistry', 'Lake City, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Lake City Family Dentistry' and city is not distinct from 'Lake City, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-29'::date, false, null::numeric, 'Gives them to the patient.'::text)
) as v(i, d, b, g, n);

-- Brite White Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Brite White Dental', 'Cadillac, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Brite White Dental' and city is not distinct from 'Cadillac, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-29'::date, false, null::numeric, 'Left a jar.'::text)
) as v(i, d, b, g, n);

-- Smith Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Smith Dentistry', 'Kalkaska, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Smith Dentistry' and city is not distinct from 'Kalkaska, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-29'::date, false, null::numeric, 'Ren is gonna check with the gals.'::text)
) as v(i, d, b, g, n);

-- Kalkaska Family Dental Center
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Kalkaska Family Dental Center', 'Kalkaska, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Kalkaska Family Dental Center' and city is not distinct from 'Kalkaska, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-29'::date, false, null::numeric, 'Left a jar with Dianne.'::text)
) as v(i, d, b, g, n);

-- Stobert DDS
insert into public.scrappy_offices (name, city, notes)
select 'Stobert DDS', 'Kalkaska, MI', 'No notes from the 6/29/26 trip.'
where not exists (select 1 from public.scrappy_offices where name = 'Stobert DDS' and city is not distinct from 'Kalkaska, MI');

-- Birch St. Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Birch St. Dental', 'Kalkaska, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Birch St. Dental' and city is not distinct from 'Kalkaska, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-29'::date, false, null::numeric, 'Suzanne took the jar, they''ll be in touch.'::text)
) as v(i, d, b, g, n);

-- Bellaire Family & Cosmetic Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Bellaire Family & Cosmetic Dentistry', 'Bellaire, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Bellaire Family & Cosmetic Dentistry' and city is not distinct from 'Bellaire, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-29'::date, false, null::numeric, 'Jessica has my jar.'::text)
) as v(i, d, b, g, n);

-- Bellaire Dental Health Care
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Bellaire Dental Health Care', 'Bellaire, MI', null
  where not exists (select 1 from public.scrappy_offices where name = 'Bellaire Dental Health Care' and city is not distinct from 'Bellaire, MI')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-06-29'::date, false, null::numeric, 'Amy / Erin Sue loved my song and called me a genius. Jar.'::text)
) as v(i, d, b, g, n);

-- Stefano Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Stefano Dental', 'Sandusky, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Stefano Dental' and city is not distinct from 'Sandusky, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Jar. Loved the song.'::text),
    (1, '2026-08-18'::date, false, null::numeric, 'Made their day, but none today.'::text)
) as v(i, d, b, g, n);

-- Bright Now! Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Bright Now! Dental', 'Sandusky, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Bright Now! Dental' and city is not distinct from 'Sandusky, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-08-18'::date, false, null::numeric, 'Melinda tried. Come back on the way home.'::text)
) as v(i, d, b, g, n);

-- Light Touch Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Light Touch Dental', 'Sandusky, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Light Touch Dental' and city is not distinct from 'Sandusky, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Renee, kind. Check back.'::text),
    (1, '2026-08-18'::date, false, null::numeric, 'No follow-up.'::text)
) as v(i, d, b, g, n);

-- CLE Oral Surgery
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'CLE Oral Surgery', 'Sandusky, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'CLE Oral Surgery' and city is not distinct from 'Sandusky, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Jar, check back. (Dr. Danko, referred by Bartt Colahan DDS.)'::text)
) as v(i, d, b, g, n);

-- Norwalk Dental Center
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Norwalk Dental Center', 'Norwalk, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Norwalk Dental Center' and city is not distinct from 'Norwalk, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'At lunch.'::text)
) as v(i, d, b, g, n);

-- Stine Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Stine Dental', 'Sandusky, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Stine Dental' and city is not distinct from 'Sandusky, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Dawn, jar. Check back.'::text)
) as v(i, d, b, g, n);

-- Julie Roberts DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Julie Roberts DDS', 'Sandusky, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Julie Roberts DDS' and city is not distinct from 'Sandusky, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Dr. Mackert. Dana at the front. Check back, jar.'::text)
) as v(i, d, b, g, n);

-- Heidelberg DDS
insert into public.scrappy_offices (name, city, notes)
select 'Heidelberg DDS', 'Sandusky, OH', 'No notes from the 4/14/26 trip.'
where not exists (select 1 from public.scrappy_offices where name = 'Heidelberg DDS' and city is not distinct from 'Sandusky, OH');

-- Bartt Colahan DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Bartt Colahan DDS', 'Sandusky, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Bartt Colahan DDS' and city is not distinct from 'Sandusky, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Referred me to CLE Oral, Dr. Danko.'::text)
) as v(i, d, b, g, n);

-- Sommers Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Sommers Family Dentistry', 'Sandusky, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Sommers Family Dentistry' and city is not distinct from 'Sandusky, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'No, but maybe another time. Wait a while.'::text)
) as v(i, d, b, g, n);

-- Dr. Seif
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Seif', 'Sandusky, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Seif' and city is not distinct from 'Sandusky, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Tabby very nice. Jar, check back.'::text)
) as v(i, d, b, g, n);

-- Dr. Erin Henderson Dental Care
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Erin Henderson Dental Care', 'Vermilion, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Erin Henderson Dental Care' and city is not distinct from 'Vermilion, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Very positive, follow up!'::text),
    (1, '2026-08-18'::date, false, null::numeric, 'Holly will reach out.'::text)
) as v(i, d, b, g, n);

-- Harbour Town Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Harbour Town Dentistry', 'Vermilion, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Harbour Town Dentistry' and city is not distinct from 'Vermilion, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Rachel at the front, very nice. Dr only in on Wednesdays.'::text)
) as v(i, d, b, g, n);

-- Martin Telich DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Martin Telich DDS', 'Vermilion, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Martin Telich DDS' and city is not distinct from 'Vermilion, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, true, 18::numeric, '$280.'::text)
) as v(i, d, b, g, n);

-- Elite Dental Art
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Elite Dental Art', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Elite Dental Art' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Will collect. Amanda & Ada ("ah-duh").'::text),
    (1, '2026-08-18'::date, false, null::numeric, 'Bad time, but follow up.'::text)
) as v(i, d, b, g, n);

-- Amherst Dental Associates
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Amherst Dental Associates', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Amherst Dental Associates' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Karen at the front. Dr. Brad tried for me: "Sorry my man." Follow up, jar.'::text)
) as v(i, d, b, g, n);

-- Dr. Scott Iliff DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Scott Iliff DDS', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Scott Iliff DDS' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Not likely, but left a jar.'::text)
) as v(i, d, b, g, n);

-- Musengo DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Musengo DDS', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Musengo DDS' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Hudec Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Hudec Dental', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Hudec Dental' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Amherst Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Amherst Family Dentistry', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Amherst Family Dentistry' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Promising, follow up!!'::text)
) as v(i, d, b, g, n);

-- Amherst Oral Surgery
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Amherst Oral Surgery', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Amherst Oral Surgery' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Amherst Neighborhood Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Amherst Neighborhood Dentistry', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Amherst Neighborhood Dentistry' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Kristy at the front, jar.'::text)
) as v(i, d, b, g, n);

-- Stempowski DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Stempowski DDS', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Stempowski DDS' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Jar. Next time try and sing for Marjee.'::text)
) as v(i, d, b, g, n);

-- Gregory Sy DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Gregory Sy DDS', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Gregory Sy DDS' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Douglas Means DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Douglas Means DDS', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Douglas Means DDS' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Jar with Jodi, check back.'::text)
) as v(i, d, b, g, n);

-- Matthew Elbert DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Matthew Elbert DDS', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Matthew Elbert DDS' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Kristina very sweet, jar.'::text)
) as v(i, d, b, g, n);

-- C.R. Sfeir DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'C.R. Sfeir DDS', 'Amherst, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'C.R. Sfeir DDS' and city is not distinct from 'Amherst, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Brandi will put in a good word with the Dr.'::text)
) as v(i, d, b, g, n);

-- Angel Dental Care
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Angel Dental Care', 'Lorain, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Angel Dental Care' and city is not distinct from 'Lorain, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Miranda, jar. Follow up.'::text)
) as v(i, d, b, g, n);

-- Merit Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Merit Dental', 'Lorain, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Merit Dental' and city is not distinct from 'Lorain, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Corporate.'::text)
) as v(i, d, b, g, n);

-- Oberlin Ave Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Oberlin Ave Dental', 'Lorain, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Oberlin Ave Dental' and city is not distinct from 'Lorain, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Lorain Family Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Lorain Family Dental', 'Lorain, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Lorain Family Dental' and city is not distinct from 'Lorain, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Team Leatherman Care Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Team Leatherman Care Dentistry', 'Lorain, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Team Leatherman Care Dentistry' and city is not distinct from 'Lorain, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Cleveland Dental Studio
insert into public.scrappy_offices (name, city, notes)
select 'Cleveland Dental Studio', 'Cleveland, OH', 'No notes from the 4/14/26 trip.'
where not exists (select 1 from public.scrappy_offices where name = 'Cleveland Dental Studio' and city is not distinct from 'Cleveland, OH');

-- University Suburban Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'University Suburban Dental', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'University Suburban Dental' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Left a jar with Allie and Julie. "That''s very creative."'::text)
) as v(i, d, b, g, n);

-- Kriwinski Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Kriwinski Family Dentistry', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Kriwinski Family Dentistry' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Chrissy, jar.'::text)
) as v(i, d, b, g, n);

-- Robert E. Schneider DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Robert E. Schneider DDS', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Robert E. Schneider DDS' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'No, the doc handles it.'::text)
) as v(i, d, b, g, n);

-- University Heights Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'University Heights Dental', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'University Heights Dental' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Made a push!! Not this time, but come back with a new song.'::text)
) as v(i, d, b, g, n);

-- Urban Smiles
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Urban Smiles', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Urban Smiles' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Dr. Malcolm Walters. Patrice at the front, jar. "Very nice song."'::text)
) as v(i, d, b, g, n);

-- Innovative Smiles
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Innovative Smiles', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Innovative Smiles' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Alexis will collect, Mel at the front.'::text)
) as v(i, d, b, g, n);

-- Charles Harper DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Charles Harper DDS', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Charles Harper DDS' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, true, 33::numeric, 'Candice handles.'::text)
) as v(i, d, b, g, n);

-- University Dental Associates
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'University Dental Associates', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'University Dental Associates' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Left a jar and a CD for the Dr (he''ll call?).'::text)
) as v(i, d, b, g, n);

-- Cleveland Family and Implant Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Cleveland Family and Implant Dentistry', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Cleveland Family and Implant Dentistry' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Dr. Hanjun Guan. Kazetta (cool) will collect, check in 6 months.'::text)
) as v(i, d, b, g, n);

-- Hudec Dental Cleveland Heights
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Hudec Dental Cleveland Heights', 'Cleveland Heights, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Hudec Dental Cleveland Heights' and city is not distinct from 'Cleveland Heights, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, '"Come back at 12:30." Dr. Giba.'::text)
) as v(i, d, b, g, n);

-- Heights Family Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Heights Family Dental', 'Cleveland Heights, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Heights Family Dental' and city is not distinct from 'Cleveland Heights, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Linda, jar.'::text)
) as v(i, d, b, g, n);

-- Angel Dental Care Cleveland
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Angel Dental Care Cleveland', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Angel Dental Care Cleveland' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, false, null::numeric, 'Valerie at the front, jar.'::text)
) as v(i, d, b, g, n);

-- Andrew Johnson Inc.
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Andrew Johnson Inc.', 'Cleveland, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Andrew Johnson Inc.' and city is not distinct from 'Cleveland, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-04-14'::date, true, 20::numeric, 'Willy is my guy.'::text)
) as v(i, d, b, g, n);

-- Downtown Dental Services
insert into public.scrappy_offices (name, city, notes)
select 'Downtown Dental Services', 'Cleveland, OH', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Downtown Dental Services' and city is not distinct from 'Cleveland, OH');

-- Don Shumaker DDS
insert into public.scrappy_offices (name, city, notes)
select 'Don Shumaker DDS', 'Cleveland, OH', 'No visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Don Shumaker DDS' and city is not distinct from 'Cleveland, OH');

-- Carlson Family Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Carlson Family Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Carlson Family Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-05'::date, true, 126::numeric, 'Enjoyed the song, liked my price.'::text),
    (1, '2026-07-08'::date, false, null::numeric, 'Closed.'::text),
    (2, '2026-10-12'::date, false, null::numeric, 'Come back at the end of January.'::text)
) as v(i, d, b, g, n);

-- Western Lake Erie Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Western Lake Erie Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Western Lake Erie Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-05'::date, false, null::numeric, 'Try a different time.'::text)
) as v(i, d, b, g, n);

-- Dental Excellence of Sylvania
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dental Excellence of Sylvania', 'Sylvania, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dental Excellence of Sylvania' and city is not distinct from 'Sylvania, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-05'::date, true, 62::numeric, 'Very accommodating. The doc came in and played the uke (maybe try a CD next time?).'::text),
    (1, '2026-07-08'::date, true, 26::numeric, null::text)
) as v(i, d, b, g, n);

-- Periodontics of Toledo
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Periodontics of Toledo', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Periodontics of Toledo' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'Follow up.'::text)
) as v(i, d, b, g, n);

-- Sylvania Smile Design
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Sylvania Smile Design', 'Sylvania, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Sylvania Smile Design' and city is not distinct from 'Sylvania, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'No follow-up.'::text)
) as v(i, d, b, g, n);

-- Oak Openings Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Oak Openings Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Oak Openings Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'Follow up.'::text)
) as v(i, d, b, g, n);

-- Wildwood Family & Cosmetic Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Wildwood Family & Cosmetic Dentistry', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Wildwood Family & Cosmetic Dentistry' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, true, 14::numeric, null::text),
    (1, '2026-07-08'::date, true, 28::numeric, null::text)
) as v(i, d, b, g, n);

-- Merit Dental Toledo
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Merit Dental Toledo', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Merit Dental Toledo' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'No follow-up.'::text)
) as v(i, d, b, g, n);

-- Brookview Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Brookview Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Brookview Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'No follow-up.'::text)
) as v(i, d, b, g, n);

-- Dental Health Associates
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dental Health Associates', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dental Health Associates' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'No follow-up.'::text)
) as v(i, d, b, g, n);

-- Corner Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Corner Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Corner Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'Follow up by phone with Jules.'::text),
    (1, '2026-08-27'::date, false, null::numeric, 'Jules will call me when they have some. Follow up in 6 months.'::text)
) as v(i, d, b, g, n);

-- Maley Health
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Maley Health', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Maley Health' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'No follow-up.'::text)
) as v(i, d, b, g, n);

-- Tomase Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Tomase Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Tomase Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'No follow-up.'::text)
) as v(i, d, b, g, n);

-- Smiles of Toledo
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Smiles of Toledo', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Smiles of Toledo' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'No follow-up.'::text)
) as v(i, d, b, g, n);

-- Dental Group West
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dental Group West', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dental Group West' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'No follow-up.'::text)
) as v(i, d, b, g, n);

-- Zimmerman The Art of Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Zimmerman The Art of Dentistry', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Zimmerman The Art of Dentistry' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'Follow up with Brooke.'::text)
) as v(i, d, b, g, n);

-- Kastner Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Kastner Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Kastner Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-09'::date, false, null::numeric, 'Offered $4,160 on 400-some grams. Tiffany (I think) said not today.'::text)
) as v(i, d, b, g, n);

-- River East Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'River East Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'River East Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, false, null::numeric, 'Corporate.'::text)
) as v(i, d, b, g, n);

-- Point Place Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Point Place Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Point Place Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, false, null::numeric, 'Follow up.'::text)
) as v(i, d, b, g, n);

-- Corner Dental Lewis
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Corner Dental Lewis', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Corner Dental Lewis' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, false, null::numeric, 'Haley. Try later for the office assistant.'::text)
) as v(i, d, b, g, n);

-- Toledo Dental Care
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Toledo Dental Care', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Toledo Dental Care' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, false, null::numeric, 'Follow up.'::text)
) as v(i, d, b, g, n);

-- Tower Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Tower Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Tower Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, true, 2.5::numeric, null::text),
    (1, '2026-07-08'::date, true, 36::numeric, null::text)
) as v(i, d, b, g, n);

-- Toledo Dental Arts
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Toledo Dental Arts', 'Toledo, OH', 'Contact: Amanda (amanda@toledodentalarts.com).'
  where not exists (select 1 from public.scrappy_offices where name = 'Toledo Dental Arts' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, true, 165::numeric, null::text),
    (1, '2026-07-08'::date, false, null::numeric, 'Closed.'::text)
) as v(i, d, b, g, n);

-- Kozy Perio
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Kozy Perio', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Kozy Perio' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, true, 23::numeric, 'Cindy.'::text),
    (1, '2026-07-08'::date, false, null::numeric, 'Too soon.'::text)
) as v(i, d, b, g, n);

-- Ted Beitelshees DDS
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Ted Beitelshees DDS', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Ted Beitelshees DDS' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, false, null::numeric, 'On lunch.'::text),
    (1, '2026-07-08'::date, true, 52::numeric, 'Jess has been there 20 years, from Oklahoma, moved here for love.'::text)
) as v(i, d, b, g, n);

-- Hires Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Hires Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Hires Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, false, null::numeric, 'None today.'::text)
) as v(i, d, b, g, n);

-- Toledo Dental Team
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Toledo Dental Team', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Toledo Dental Team' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, false, null::numeric, 'Upstairs, 3 offices. Bad timing, try again.'::text),
    (1, '2026-08-27'::date, false, null::numeric, 'They will be in touch.'::text)
) as v(i, d, b, g, n);

-- Haven Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Haven Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Haven Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, true, 12::numeric, 'All gold.'::text),
    (1, '2026-08-27'::date, false, null::numeric, 'Don''t have any.'::text)
) as v(i, d, b, g, n);

-- Laskey Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Laskey Dental', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Laskey Dental' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-03-12'::date, false, null::numeric, 'Corporate.'::text)
) as v(i, d, b, g, n);

-- Second Dental Associates
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Second Dental Associates', 'Toledo, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Second Dental Associates' and city is not distinct from 'Toledo, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-07-08'::date, false, null::numeric, 'Try again.'::text)
) as v(i, d, b, g, n);

-- Frankel Dentistry
insert into public.scrappy_offices (name, city, notes)
select 'Frankel Dentistry', 'Toledo, OH', 'Planned 3/24/26 and 8/27/26: next time.'
where not exists (select 1 from public.scrappy_offices where name = 'Frankel Dentistry' and city is not distinct from 'Toledo, OH');

-- Advanced Dental Care Toledo
insert into public.scrappy_offices (name, city, notes)
select 'Advanced Dental Care Toledo', 'Toledo, OH', 'Planned 3/24/26 and 8/27/26: next time.'
where not exists (select 1 from public.scrappy_offices where name = 'Advanced Dental Care Toledo' and city is not distinct from 'Toledo, OH');

-- Walbridge Dental
insert into public.scrappy_offices (name, city, notes)
select 'Walbridge Dental', 'Walbridge, OH', 'On the list, no visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Walbridge Dental' and city is not distinct from 'Walbridge, OH');

-- Woodville Dental Care
insert into public.scrappy_offices (name, city, notes)
select 'Woodville Dental Care', 'Toledo, OH', 'On the list, no visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Woodville Dental Care' and city is not distinct from 'Toledo, OH');

-- Perrysburg Family Dentistry (Jon B. Dove)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Perrysburg Family Dentistry (Jon B. Dove)', 'Perrysburg, OH', null
  where not exists (select 1 from public.scrappy_offices where name = 'Perrysburg Family Dentistry (Jon B. Dove)' and city is not distinct from 'Perrysburg, OH')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, null::date, false, null::numeric, '200-some grams. Follow up.'::text)
) as v(i, d, b, g, n);

-- Monarch Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Monarch Dental', 'Cambridge, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Monarch Dental' and city is not distinct from 'Cambridge, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-03'::date, false, null::numeric, 'Very nice, recorded me singing. Left a jar.'::text)
) as v(i, d, b, g, n);

-- Faruqui Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Faruqui Dental', 'Cambridge, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Faruqui Dental' and city is not distinct from 'Cambridge, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-03'::date, false, null::numeric, 'Dr. Ibrahim was very nice, hopefully he will call.'::text)
) as v(i, d, b, g, n);

-- Dr. K. Motomura
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. K. Motomura', 'Cambridge, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. K. Motomura' and city is not distinct from 'Cambridge, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-03'::date, false, null::numeric, 'Monica was nice, but no song. Left a jar.'::text)
) as v(i, d, b, g, n);

-- Mehan Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Mehan Dental', 'Cambridge, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Mehan Dental' and city is not distinct from 'Cambridge, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-03'::date, false, null::numeric, '"None."'::text)
) as v(i, d, b, g, n);

-- Coronation Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Coronation Dental', 'Cambridge, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Coronation Dental' and city is not distinct from 'Cambridge, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-03'::date, false, null::numeric, '"Disposes of it." Sierra took a photo of my jar and will try! Left her my business card for music.'::text)
) as v(i, d, b, g, n);

-- Bathurst Dupont Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Bathurst Dupont Dental', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Bathurst Dupont Dental' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-04'::date, false, null::numeric, 'Porshe at the front, will keep me in mind.'::text)
) as v(i, d, b, g, n);

-- Word of Mouth Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Word of Mouth Dental', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Word of Mouth Dental' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-04'::date, false, null::numeric, 'Ahman, Fela Kuti fan dentist, will call 🤞'::text)
) as v(i, d, b, g, n);

-- Bloor Dental Clinic
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Bloor Dental Clinic', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Bloor Dental Clinic' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-04'::date, false, null::numeric, 'Emily & D''ella at the front.'::text)
) as v(i, d, b, g, n);

-- Sussex Dental (Dr. Jenna Lee)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Sussex Dental (Dr. Jenna Lee)', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Sussex Dental (Dr. Jenna Lee)' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-04'::date, false, null::numeric, 'Tseiring ("tsee-ring") at the front.'::text)
) as v(i, d, b, g, n);

-- Bloor Dental Health Centre
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Bloor Dental Health Centre', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Bloor Dental Health Centre' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-04'::date, false, null::numeric, 'Farah will talk to her manager on Monday.'::text)
) as v(i, d, b, g, n);

-- Chaplin Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Chaplin Dental', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Chaplin Dental' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Davisville. Check back. Andrea at the front was having a tough day.'::text)
) as v(i, d, b, g, n);

-- Dr. Jonathan Adam
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Jonathan Adam', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Jonathan Adam' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, '4th floor. Osana at the front, jar, very kind.'::text)
) as v(i, d, b, g, n);

-- Dr. Maryam Adibfar
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Maryam Adibfar', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Maryam Adibfar' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Not today.'::text)
) as v(i, d, b, g, n);

-- Delisle Dental Group
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Delisle Dental Group', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Delisle Dental Group' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Anastasia took my name and number.'::text)
) as v(i, d, b, g, n);

-- Yorkville Dental Arts
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Yorkville Dental Arts', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Yorkville Dental Arts' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Grace will call 🤞'::text)
) as v(i, d, b, g, n);

-- Dr. Brian Friedman & Dr. Lidia Opris Family Dentistry
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Brian Friedman & Dr. Lidia Opris Family Dentistry', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Brian Friedman & Dr. Lidia Opris Family Dentistry' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Ishita (beautiful smile) kindly took my info.'::text)
) as v(i, d, b, g, n);

-- St. Clair Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'St. Clair Dental', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'St. Clair Dental' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Sang for Maryana, she will call 🤞'::text)
) as v(i, d, b, g, n);

-- Deer Park Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Deer Park Dental', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Deer Park Dental' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, '6th floor. Vidi at the front, check back. Seemed unsure of what it was.'::text)
) as v(i, d, b, g, n);

-- Dental Care Centre in the Towne
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dental Care Centre in the Towne', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dental Care Centre in the Towne' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Katarina from Ukraine was sweet, loved the song. Left a jar.'::text)
) as v(i, d, b, g, n);

-- Dr. Gita Tarvida
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dr. Gita Tarvida', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dr. Gita Tarvida' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Come back in June. Karen (assistant).'::text)
) as v(i, d, b, g, n);

-- Balmoral Dental Arts
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Balmoral Dental Arts', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Balmoral Dental Arts' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Not today.'::text)
) as v(i, d, b, g, n);

-- Summerhill Dental Centre
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Summerhill Dental Centre', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Summerhill Dental Centre' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Bridget gave me $2 and took a jar :)'::text)
) as v(i, d, b, g, n);

-- Dental Land Summerhill
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dental Land Summerhill', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dental Land Summerhill' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Neletti loved the song, will call 🤞'::text)
) as v(i, d, b, g, n);

-- Galloro Dental Group
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Galloro Dental Group', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Galloro Dental Group' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Try again.'::text)
) as v(i, d, b, g, n);

-- Rosedale Dental Centre
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Rosedale Dental Centre', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Rosedale Dental Centre' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Flor "will collect" 🤞'::text)
) as v(i, d, b, g, n);

-- Downtown Dental Clinic
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Downtown Dental Clinic', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Downtown Dental Clinic' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Moved.'::text)
) as v(i, d, b, g, n);

-- Atlas Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Atlas Dental', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Atlas Dental' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Olivia will check with the Doc.'::text)
) as v(i, d, b, g, n);

-- Yonge & Bloor Dental Centre
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Yonge & Bloor Dental Centre', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Yonge & Bloor Dental Centre' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, true, 17::numeric, null::text)
) as v(i, d, b, g, n);

-- Midtown Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Midtown Dental', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Midtown Dental' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Mails it to a refinery.'::text)
) as v(i, d, b, g, n);

-- Dawson Dental Rosedale
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Dawson Dental Rosedale', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Dawson Dental Rosedale' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Uses a refinery.'::text)
) as v(i, d, b, g, n);

-- Archer Dental Rosedale
insert into public.scrappy_offices (name, city, notes)
select 'Archer Dental Rosedale', 'Toronto, ON', 'On the 12/7/26 list, no visit yet.'
where not exists (select 1 from public.scrappy_offices where name = 'Archer Dental Rosedale' and city is not distinct from 'Toronto, ON');

-- Brush Dental (Church St.)
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Brush Dental (Church St.)', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Brush Dental (Church St.)' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, 'Mohammed was kind, check back.'::text)
) as v(i, d, b, g, n);

-- Bay Wellesley Dental
with o as (
  insert into public.scrappy_offices (name, city, notes)
  select 'Bay Wellesley Dental', 'Toronto, ON', null
  where not exists (select 1 from public.scrappy_offices where name = 'Bay Wellesley Dental' and city is not distinct from 'Toronto, ON')
  returning id
)
insert into public.scrappy_visits (office_id, visited_on, bought, grams, note, created_at)
select o.id, v.d, v.b, v.g, v.n, now() + make_interval(secs => v.i)
from o, (values
    (0, '2026-12-07'::date, false, null::numeric, '"Don''t do that here."'::text)
) as v(i, d, b, g, n);
