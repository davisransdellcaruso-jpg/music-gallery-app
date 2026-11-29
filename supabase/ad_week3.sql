-- Run once in Supabase: Dashboard → SQL Editor → New query → paste → Run.
-- Week 3 (from Nov 29): Meta only, one ad set for English-speaking countries,
-- targeting Hozier fans, promoting Peace Of Mind with the pumpkin patch video.
-- Reddit ads are finished; their earlier stats stay on /ad-stats.

-- 1. The new ad set's page: daviscaruso.com/s/meta-en
--    Copies meta-na's settings (song, streaming links, landing behaviour),
--    then sets the pumpkin patch clip and English only.
insert into public.ad_landings
select (jsonb_populate_record(null::public.ad_landings,
          to_jsonb(l) || jsonb_build_object(
            'slug',           'meta-en',
            'platform',       'meta',
            'song',           'Peace Of Mind',
            'clip_file',      'POM Pumpkin Tracker.mp4',
            'languages',      '{en}'::text[],
            'active',         true,
            'hidden',         false,
            'stats_reset_at', null,
            'created_at',     now()
          ))).*
from public.ad_landings l
where l.slug = 'meta-na'
on conflict (slug) do nothing;

-- 2. The Week 3 folder
insert into public.ad_weeks (platform, week, label, starts_on)
values ('meta', 3, 'Week 3', '2026-11-29')
on conflict (platform, week) do update set starts_on = excluded.starts_on;

-- 3. Who it targets
insert into public.ad_audiences (slug, week, audience)
values ('meta-en', 3, 'Hozier')
on conflict (slug, week) do update set audience = excluded.audience;

-- Check
select slug, platform, song, clip_file, languages, active from public.ad_landings where slug = 'meta-en';
select * from public.ad_weeks order by week;
