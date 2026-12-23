// pages/api/release-click.ts
// Counts one tap on a /newrelease button. Saved in the `ad_taps` table with
// ad_slug "release:<release date>", which /ad-stats ignores and /newrelease-stats reads.
// (The date is used rather than the title so renaming a song keeps its count.)
import type { NextApiRequest, NextApiResponse } from "next";
import { supabaseAdmin } from "../../lib/supabaseAdmin";
import { isNoTrackRequest } from "../../lib/noTrack";
import { RELEASES } from "../../lib/releases";

const BOT =
  /bot|crawl|spider|slurp|preview|facebookexternalhit|embedly|headless|lighthouse|pingdom|monitor/i;
const PLATFORMS = new Set(["spotify", "apple", "youtube"]);

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  if (req.method !== "POST") return res.status(405).end();

  const ua = String(req.headers["user-agent"] ?? "");
  const platform = String(req.body?.platform ?? "");
  const release = RELEASES.find((r) => r.releaseDate === req.body?.release);
  if (!ua || BOT.test(ua) || isNoTrackRequest(req) || !release || !PLATFORMS.has(platform)) {
    return res.status(204).end();
  }

  try {
    const { error } = await supabaseAdmin.from("ad_taps").insert({
      ad_slug: `release:${release.releaseDate}`,
      platform,
      country: (req.headers["x-vercel-ip-country"] as string) || null,
      user_agent: ua.slice(0, 300),
      referrer: ((req.headers["referer"] as string) ?? "").slice(0, 300) || null,
    });
    if (error) console.error("release click insert failed:", error.message);
  } catch (err) {
    console.error("release click insert failed:", err);
  }
  return res.status(204).end();
}
