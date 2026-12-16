// GET  → current live status for /live and the gallery banner (public).
//        Also says whether the visitor is the studio account, so /live can show the controls.
// POST → update the status. Studio account only (signed in at /room with STUDIO_EMAIL).
import type { NextApiRequest, NextApiResponse } from "next";
import { getSupporter, isStudio, parseBody, roomDb } from "../../lib/room";

const FIELDS = "id, is_live, title, youtube_url, substack_url, next_show_at, next_show_note, started_at, updated_at";

async function currentRow() {
  const { data } = await roomDb.from("live_stream").select(FIELDS).order("id").limit(1).maybeSingle();
  return data;
}

const clean = (v: unknown, max = 300) =>
  typeof v === "string" && v.trim() ? v.trim().slice(0, max) : null;

const cleanUrl = (v: unknown) => {
  const s = clean(v, 500);
  return s && /^https:\/\//i.test(s) ? s : null;
};

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  res.setHeader("Cache-Control", "no-store");

  if (req.method === "GET") {
    const row = await currentRow();
    const email = req.query.edit ? await getSupporter(req) : null;
    return res.json({ live: row || { is_live: false }, canEdit: isStudio(email) });
  }

  if (req.method === "POST") {
    const email = await getSupporter(req);
    if (!email) return res.status(401).json({ error: "signin" });
    if (!isStudio(email)) return res.status(403).json({ error: "studio only" });

    const body = parseBody(req) || {};
    const row = await currentRow();
    const isLive = !!body.is_live;

    const update = {
      is_live: isLive,
      title: clean(body.title, 140),
      youtube_url: cleanUrl(body.youtube_url),
      substack_url: cleanUrl(body.substack_url),
      next_show_at: clean(body.next_show_at) ? new Date(body.next_show_at).toISOString() : null,
      next_show_note: clean(body.next_show_note, 200),
      started_at: isLive ? (row?.is_live ? row.started_at : new Date().toISOString()) : null,
      updated_at: new Date().toISOString(),
    };

    const q = row
      ? roomDb.from("live_stream").update(update).eq("id", row.id)
      : roomDb.from("live_stream").insert(update);
    const { error } = await q;
    if (error) return res.status(500).json({ error: error.message });
    return res.json({ live: await currentRow(), canEdit: true });
  }

  res.setHeader("Allow", "GET, POST");
  return res.status(405).end();
}
