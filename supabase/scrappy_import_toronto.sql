-- Scrappy Dave: Cambridge & Toronto trips (12/3, 12/4, 12/7/2026). 33 offices.
-- Paste into Supabase → SQL Editor → New query → Run. Safe to run twice.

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
