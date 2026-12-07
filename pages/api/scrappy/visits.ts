// /api/scrappy/visits: visit notes for the Scrappy Dave office map. Password protected (lib/scrappyAuth).
//   POST   { office_id, visited_on?, bought?, grams?, note? } → log a visit (blank date = unknown)
//   DELETE ?id=… → remove a visit logged by mistake
import type { NextApiRequest, NextApiResponse } from "next";
import { parseBody, roomDb } from "../../../lib/room";
import { signedIn } from "../../../lib/scrappyAuth";

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  res.setHeader("Cache-Control", "no-store");
  if (!signedIn(req)) return res.status(401).json({ error: "signin" });

  if (req.method === "POST") {
    const body = parseBody(req);
    if (!body.office_id) return res.status(400).json({ error: "office_id required" });
    // A blank date means "date unknown"
    const day = typeof body.visited_on === "string" && /^\d{4}-\d{2}-\d{2}$/.test(body.visited_on) ? body.visited_on : null;
    const note = typeof body.note === "string" ? body.note.trim().slice(0, 4000) || null : null;
    const g = Number(body.grams);
    const grams = body.grams !== "" && body.grams != null && Number.isFinite(g) && g >= 0 ? g : null;
    const { error } = await roomDb
      .from("scrappy_visits")
      .insert({ office_id: body.office_id, visited_on: day, bought: !!body.bought || !!grams, grams, note });
    if (error) return res.status(500).json({ error: error.message });
    return res.json({ ok: true });
  }

  if (req.method === "DELETE") {
    const id = req.query.id as string;
    if (!id) return res.status(400).json({ error: "id required" });
    const { error } = await roomDb.from("scrappy_visits").delete().eq("id", id);
    if (error) return res.status(500).json({ error: error.message });
    return res.json({ ok: true });
  }

  res.setHeader("Allow", "POST, DELETE");
  return res.status(405).end();
}
