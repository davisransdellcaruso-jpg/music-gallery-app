-- Run once in Supabase: Dashboard → SQL Editor → New query → paste → Run.
-- Week 3 (from Nov 29): Meta only, English-speaking countries, Peace Of Mind
-- with the pumpkin patch video. Three ad sets, one per artist audience:
--   daviscaruso.com/s/meta-hozier   → Hozier fans
--   daviscaruso.com/s/meta-bieber   → Justin Bieber fans
--   daviscaruso.com/s/meta-styles   → Harry Styles fans
-- Each copies meta-na's settings (song, streaming links, landing behaviour).
-- Safe to run even if the earlier single "meta-en" version was already run.

-- 1. The three ad set pages
insert into public.ad_landings
select (jsonb_populate_record(null::public.ad_landings,
          to_jsonb(l) || jsonb_build_object(
            'slug',           s.slug,
            'platform',       'meta',
            'song',           'Peace Of Mind',
            'clip_file',      'POM Pumpkin Tracker.mp4',
            'languages',      '{en}'::text[],
            'active',         true,
            'hidden',         false,
            'stats_reset_at', null,
            'created_at',     now()
          ))).*
from public.ad_landings l,
     (values ('meta-hozier'), ('meta-bieber'), ('meta-styles')) as s(slug)
where l.slug = 'meta-na'
on conflict (slug) do nothing;

-- 2. The Week 3 folder
insert into public.ad_weeks (platform, week, label, starts_on)
values ('meta', 3, 'Week 3', '2026-11-29')
on conflict (platform, week) do update set starts_on = excluded.starts_on;

-- 3. Who each one targets
insert into public.ad_audiences (slug, week, audience)
values ('meta-hozier', 3, 'Hozier'),
       ('meta-bieber', 3, 'Justin Bieber'),
       ('meta-styles', 3, 'Harry Styles')
on conflict (slug, week) do update set audience = excluded.audience;

-- 4. Retire the single "meta-en" set from the first version, if it was created
delete from public.ad_audiences where slug = 'meta-en';
update public.ad_landings set active = false, hidden = true where slug = 'meta-en';

-- Check
select slug, platform, song, clip_file, languages, active
from public.ad_landings where slug in ('meta-hozier', 'meta-bieber', 'meta-styles');
select * from public.ad_audiences where week = 3;
