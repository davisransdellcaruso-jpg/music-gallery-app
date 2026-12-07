// /api/scrappy/locate: places one office that has no map position yet (e.g. from an SQL import).
//   POST → { placed: name | null, remaining }
// Tries "name, city" (finds the practice itself when OpenStreetMap knows it), then the address,
// then the city alone, which is saved as approximate so the page can ask you to move the pin.
// One office per call keeps each request short and respects Nominatim's 1-request-per-second rule.
import type { NextApiRequest, NextApiResponse } from "next";
import { roomDb, siteUrl } from "../../../lib/room";
import { signedIn } from "../../../lib/scrappyAuth";

const wait = (ms: number) => new Promise((r) => setTimeout(r, ms));
// City centres looked up while this server instance is warm (saves a lookup per office)
const cityCentres = new Map<string, { lat: number; lng: number }>();

async function geocode(q: string): Promise<{ lat: number; lng: number } | null> {
  try {
    const r = await fetch(
      `https://nominatim.openstreetmap.org/search?format=json&limit=1&countrycodes=us,ca&q=${encodeURIComponent(q)}`,
      { headers: { "User-Agent": `scrappydave-office-map (${siteUrl()})` } }
    );
    if (!r.ok) return null;
    const [hit] = await r.json();
    return hit ? { lat: parseFloat(hit.lat), lng: parseFloat(hit.lon) } : null;
  } catch {
    return null;
  }
}

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  res.setHeader("Cache-Control", "no-store");
  if (!signedIn(req)) return res.status(401).json({ error: "signin" });
  if (req.method !== "POST") {
    res.setHeader("Allow", "POST");
    return res.status(405).end();
  }

  const { data: todo, error } = await roomDb
    .from("scrappy_offices")
    .select("id, name, city, address")
    .is("latitude", null)
    .order("created_at")
    .limit(1);
  if (error) return res.status(500).json({ error: error.message });
  const o = todo?.[0];
  if (!o) return res.json({ placed: null, remaining: 0 });

  const tries: { q: string; approx: boolean }[] = [];
  if (o.city) tries.push({ q: `${o.name}, ${o.city}`, approx: false });
  if (o.address) tries.push({ q: o.address, approx: false });

  let spot: { lat: number; lng: number } | null = null;
  let approx = false;
  for (let i = 0; i < tries.length && !spot; i++) {
    if (i > 0) await wait(1100);
    spot = await geocode(tries[i].q);
  }

  // Fall back to the city centre (cached per city), nudged a few hundred metres at random
  // so offices in the same city don't stack on one spot.
  if (!spot && o.city) {
    approx = true;
    let c = cityCentres.get(o.city) ?? null;
    if (!c) {
      if (tries.length) await wait(1100);
      c = await geocode(o.city);
      if (c) cityCentres.set(o.city, c);
    }
    if (c) spot = { lat: c.lat + (Math.random() - 0.5) * 0.012, lng: c.lng + (Math.random() - 0.5) * 0.016 };
  }

  if (spot) {
    await roomDb.from("scrappy_offices").update({ latitude: spot.lat, longitude: spot.lng, approx }).eq("id", o.id);
  } else {
    // Nothing found at all: park it in central Michigan, flagged, so the loop can't get stuck
    await roomDb.from("scrappy_offices").update({ latitude: 43.6, longitude: -84.6, approx: true }).eq("id", o.id);
  }

  const { count } = await roomDb
    .from("scrappy_offices")
    .select("id", { count: "exact", head: true })
    .is("latitude", null);
  return res.json({ placed: o.name, remaining: count ?? 0 });
}
