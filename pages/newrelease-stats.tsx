// Private: daviscaruso.com/newrelease-stats?key=YOUR_STATS_KEY
// How many taps each /newrelease button got, song by song.
// Taps are saved by pages/api/release-click.ts.
import type { GetServerSideProps } from "next";
import Head from "next/head";
import { supabaseAdmin } from "../lib/supabaseAdmin";
import { RELEASES, todayInDetroit } from "../lib/releases";

const PLATFORMS = [
  { id: "spotify", label: "Spotify", color: "#1db954" },
  { id: "apple", label: "Apple Music", color: "#fa5c78" },
  { id: "youtube", label: "YouTube", color: "#ff5a50" },
] as const;

type Song = {
  title: string;
  releaseDate: string;
  counts: Record<string, number>;
  total: number;
  last7: number;
  lastTap: string | null;
  countries: { code: string; n: number }[];
};
type Props = { songs: Song[]; failed: boolean };
type Tap = { ad_slug: string; platform: string; tapped_at: string; country: string | null };

// The first song /newrelease ever showed
const FIRST = "2026-12-23";

export const getServerSideProps: GetServerSideProps<Props> = async ({ query, res }) => {
  const expected = process.env.STATS_KEY;
  if (!expected || query.key !== expected) return { notFound: true };

  res.setHeader("Cache-Control", "no-store, max-age=0");
  res.setHeader("X-Robots-Tag", "noindex");

  const taps: Tap[] = [];
  let failed = false;
  for (let from = 0; ; from += 1000) {
    const { data, error } = await supabaseAdmin
      .from("ad_taps")
      .select("ad_slug, platform, tapped_at, country")
      .like("ad_slug", "release:%")
      .order("tapped_at", { ascending: false })
      .order("id", { ascending: false })
      .range(from, from + 999);
    if (error) {
      console.error("newrelease-stats read failed:", error.message);
      failed = true;
      break;
    }
    taps.push(...((data ?? []) as Tap[]));
    if (!data || data.length < 1000) break;
  }

  const today = todayInDetroit();
  const weekAgo = Date.now() - 7 * 864e5;
  const songs = RELEASES.filter((r) => r.releaseDate >= FIRST && r.releaseDate <= today)
    .reverse()
    .map((r) => {
      const mine = taps.filter((t) => t.ad_slug === `release:${r.releaseDate}`);
      const counts: Record<string, number> = {};
      const byCountry: Record<string, number> = {};
      for (const t of mine) {
        counts[t.platform] = (counts[t.platform] ?? 0) + 1;
        if (t.country) byCountry[t.country] = (byCountry[t.country] ?? 0) + 1;
      }
      return {
        title: r.title,
        releaseDate: r.releaseDate,
        counts,
        total: mine.length,
        last7: mine.filter((t) => new Date(t.tapped_at).getTime() >= weekAgo).length,
        lastTap: mine[0]?.tapped_at ?? null,
        countries: Object.entries(byCountry)
          .map(([code, n]) => ({ code, n }))
          .sort((a, b) => b.n - a.n)
          .slice(0, 5),
      };
    });

  return { props: { songs, failed } };
};

const day = (d: string) =>
  new Date(`${d}T12:00:00Z`).toLocaleDateString("en-US", { month: "short", day: "numeric", year: "numeric", timeZone: "UTC" });
const when = (iso: string) =>
  new Date(iso).toLocaleString("en-US", { month: "short", day: "numeric", hour: "numeric", minute: "2-digit", timeZone: "America/Detroit" });
const clicks = (n: number) => `${n} click${n === 1 ? "" : "s"}`;

export default function NewReleaseStats({ songs, failed }: Props) {
  const all = songs.reduce((s, r) => s + r.total, 0);
  return (
    <>
      <Head>
        <title>New Release Stats</title>
        <meta name="robots" content="noindex" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
      </Head>
      <main className="wrap">
        <h1>New releases</h1>
        <p className="sub">
          {clicks(all)} from <a href="/newrelease">daviscaruso.com/newrelease</a>. Your own devices aren&apos;t counted
          once you&apos;ve opened the site with ?notrack=1.
        </p>
        {failed && <p className="failed">Couldn&apos;t load the clicks just now. Refresh to try again.</p>}

        {!failed &&
          songs.map((s, i) => {
            const max = Math.max(1, ...PLATFORMS.map((p) => s.counts[p.id] ?? 0));
            return (
              <section className="song" key={s.releaseDate}>
                <header>
                  <div>
                    <h2>{s.title}</h2>
                    <p className="meta">
                      Out {day(s.releaseDate)}
                      {i === 0 && " · on the page now"}
                    </p>
                  </div>
                  <p className="total">
                    <b>{s.total}</b> {s.total === 1 ? "click" : "clicks"}
                  </p>
                </header>

                {PLATFORMS.map((p) => {
                  const n = s.counts[p.id] ?? 0;
                  return (
                    <div className="row" key={p.id}>
                      <span>{p.label}</span>
                      <span className="track">
                        <span className="bar" style={{ width: `${(n / max) * 100}%`, background: p.color }} />
                      </span>
                      <b>{n}</b>
                    </div>
                  );
                })}

                <p className="foot">
                  {s.lastTap
                    ? `${s.last7} in the last 7 days · last click ${when(s.lastTap)}`
                    : "No clicks yet"}
                  {s.countries.length > 0 && ` · ${s.countries.map((c) => `${c.code} ${c.n}`).join(", ")}`}
                </p>
              </section>
            );
          })}
      </main>

      <style jsx global>{`
        body {
          margin: 0;
          background: #1c1410;
        }
      `}</style>
      <style jsx>{`
        .wrap {
          min-height: 100vh;
          box-sizing: border-box;
          max-width: 680px;
          margin: 0 auto;
          padding: 40px 16px;
          color: #f1e6d6;
          font-family: system-ui, sans-serif;
          font-size: 15px;
        }
        h1,
        h2 {
          font-family: Georgia, "Times New Roman", serif;
          font-weight: normal;
          color: #c9a45c;
          margin: 0;
        }
        h1 {
          font-size: 32px;
        }
        h2 {
          font-size: 22px;
        }
        .sub {
          margin: 8px 0 28px;
          line-height: 1.5;
          color: #c3b6a4;
        }
        .sub a {
          color: #e8c77f;
        }
        .failed {
          color: #ffb4a6;
        }
        .song {
          border: 1px solid #4a3a2c;
          border-radius: 8px;
          padding: 20px;
          margin-bottom: 16px;
        }
        header {
          display: flex;
          justify-content: space-between;
          align-items: flex-start;
          gap: 16px;
          margin-bottom: 14px;
        }
        .meta,
        .foot {
          margin: 4px 0 0;
          font-size: 13px;
          line-height: 1.5;
          color: #b5a793;
        }
        .foot {
          margin-top: 14px;
        }
        .total {
          margin: 0;
          white-space: nowrap;
        }
        .total b {
          font-size: 26px;
          color: #e8c77f;
        }
        .row {
          display: grid;
          grid-template-columns: 96px 1fr 44px;
          align-items: center;
          gap: 12px;
          padding: 7px 0;
        }
        .row b {
          text-align: right;
          font-variant-numeric: tabular-nums;
        }
        .track {
          height: 10px;
          border-radius: 3px;
          background: #2e231b;
          overflow: hidden;
        }
        .bar {
          display: block;
          height: 100%;
          border-radius: 3px;
        }
      `}</style>
    </>
  );
}
