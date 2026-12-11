// /api/scrappy/offices: the private Scrappy Dave office map. Password protected (lib/scrappyAuth).
//   GET    → every office with its visits (newest first)
//   POST   { name, address?, phone?, contact?, latitude?, longitude? } → new office.
//          Without coordinates the address is looked up; 422 { error: "notfound" } means
//          it couldn't be found, so the page asks you to tap the spot on the map.
//   PATCH  { id, name?, city?, address?, phone?, contact?, notes?, latitude?, longitude? } → edit an office
//   DELETE ?id=… → remove an office and its visits
import type { NextApiRequest, NextApiResponse } from "next";
import { parseBody, roomDb, siteUrl } from "../../../lib/room";
import { signedIn } from "../../../lib/scrappyAuth";
import { isEditor } from "../../../lib/scrappyEditor";
import { inArea, placeOf, stateCode } from "../../../lib/scrappyPlace";

const clean = (v: unknown, max = 300) => (typeof v === "string" ? v.trim().slice(0, max) || null : null);
const num = (v: unknown) => (typeof v === "number" && Number.isFinite(v) ? v : null);

// Address → coordinates via OpenStreetMap's Nominatim (free; asks for an identifying User-Agent).
// State codes are spelled out ("MI" → "Michigan") and a hit outside that state is rejected.
async function geocode(text: string): Promise<{ lat: number; lng: number } | null> {
  try {
    const { q, state } = placeOf(text);
    const r = await fetch(
      `https://nominatim.openstreetmap.org/search?format=json&limit=1&countrycodes=us,ca&addressdetails=1&q=${encodeURIComponent(q)}`,
      { headers: { "User-Agent": `scrappydave-office-map (${siteUrl()})` } }
    );
    if (!r.ok) return null;
    const [hit] = await r.json();
    if (!hit) return null;
    const lat = parseFloat(hit.lat), lng = parseFloat(hit.lon);
    if (state && hit.address?.state && hit.address.state.toLowerCase() !== state.toLowerCase()) return null;
    if (!inArea(stateCode(text), lat, lng)) return null;
    return { lat, lng };
  } catch {
    return null;
  }
}

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  res.setHeader("Cache-Control", "no-store");
  if (!signedIn(req)) return res.status(401).json({ error: "signin" });

  if (req.method === "GET") {
    const { data, error } = await roomDb
      .from("scrappy_offices")
      .select("id, name, city, address, phone, contact, notes, latitude, longitude, approx, created_at, visits:scrappy_visits(id, visited_on, bought, grams, note, created_at)")
      .order("name");
    if (error) return res.status(500).json({ error: error.message });
    // Newest dated visits first, then the ones with an unknown date (newest logged first)
    for (const o of data || []) {
      (o.visits as any[]).sort((a, b) => {
        if (!!a.visited_on !== !!b.visited_on) return a.visited_on ? -1 : 1;
        return ((b.visited_on || "") + b.created_at).localeCompare((a.visited_on || "") + a.created_at);
      });
    }
    return res.json({ offices: data || [] });
  }

  const body = parseBody(req);

  if (req.method === "POST") {
    const name = clean(body.name, 120);
    if (!name) return res.status(400).json({ error: "Name is required." });
    const address = clean(body.address);
    let lat = num(body.latitude);
    let lng = num(body.longitude);
    if (lat === null || lng === null) {
      const hit = address ? await geocode(address) : null;
      if (!hit) return res.status(422).json({ error: "notfound" });
      ({ lat, lng } = hit);
    }
    const { data, error } = await roomDb
      .from("scrappy_offices")
      .insert({ name, address, phone: clean(body.phone, 40), contact: clean(body.contact, 120), latitude: lat, longitude: lng })
      .select("id")
      .single();
    if (error) return res.status(500).json({ error: error.message });
    return res.json({ id: data.id });
  }

  if (req.method === "PATCH") {
    if (!body.id) return res.status(400).json({ error: "id required" });
    const patch: Record<string, unknown> = {};
    // Office details (name, city, address, phone, contact) can only be changed from the editing device
    const details = ["name", "city", "address", "phone", "contact"].filter((k) => k in body);
    if (details.length && !(await isEditor(req))) return res.status(403).json({ error: "Only your editing device can change office details." });
    for (const k of details) patch[k] = clean(body[k]);
    if ("notes" in body) patch.notes = clean(body.notes, 4000);
    if (num(body.latitude) !== null && num(body.longitude) !== null) {
      patch.latitude = body.latitude;
      patch.longitude = body.longitude;
      patch.approx = body.approx === true; // true = city-centre guess, false = exact / placed by hand
    }
    if (patch.name === null) return res.status(400).json({ error: "Name is required." });
    const { error } = await roomDb.from("scrappy_offices").update(patch).eq("id", body.id);
    if (error) return res.status(500).json({ error: error.message });
    return res.json({ ok: true });
  }

  if (req.method === "DELETE") {
    const id = req.query.id as string;
    if (!id) return res.status(400).json({ error: "id required" });
    const { error } = await roomDb.from("scrappy_offices").delete().eq("id", id);
    if (error) return res.status(500).json({ error: error.message });
    return res.json({ ok: true });
  }

  res.setHeader("Allow", "GET, POST, PATCH, DELETE");
  return res.status(405).end();
}
