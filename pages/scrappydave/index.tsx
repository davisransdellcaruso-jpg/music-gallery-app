// /scrappydave: private, password-protected map of the dental offices Scrappy Dave works with.
// Pin colour = where things stand (from the visit log). Tap a pin for its notes and to log a visit.
// The public business info page lives at /scrappydave/info.
import Head from "next/head";
import dynamic from "next/dynamic";
import { useCallback, useEffect, useMemo, useRef, useState } from "react";
import { STATUS, type Status } from "../../lib/scrappyStatus";
import { AREAS, inArea, placeOf, stateCode } from "../../lib/scrappyPlace";

const ScrappyMap = dynamic(() => import("../../components/ScrappyMap"), { ssr: false });

type Visit = { id: string; visited_on: string | null; bought: boolean; grams: number | null; note: string | null; created_at: string };
type Office = {
  id: string;
  name: string;
  city: string | null;
  address: string | null;
  phone: string | null;
  contact: string | null;
  notes: string | null;
  latitude: number | null;
  longitude: number | null;
  approx: boolean;
  visits: Visit[];
};

const REGIONS = [
  { name: "Michigan", lat: 43.6, lng: -84.6, zoom: 6.2 },
  { name: "Toledo", lat: 41.654, lng: -83.537, zoom: 11 },
  { name: "Fort Wayne", lat: 41.079, lng: -85.139, zoom: 11 },
  { name: "Chicago", lat: 41.878, lng: -87.63, zoom: 10 },
  { name: "Cleveland", lat: 41.499, lng: -81.694, zoom: 10 },
  { name: "Toronto", lat: 43.653, lng: -79.383, zoom: 10 },
];

const ink = "#1d2a33";
const line = "#e3ddd2";
const dim = "#66737d";

function statusOf(o: Office): Status {
  if (!o.visits.length) return "new";
  const buys = o.visits.filter((v) => v.bought).length;
  return buys >= 2 ? "repeat" : buys === 1 ? "once" : "visited";
}

const today = () => {
  const d = new Date();
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;
};
const pretty = (day: string | null) =>
  day ? new Date(`${day}T12:00:00`).toLocaleDateString(undefined, { month: "short", day: "numeric", year: "numeric" }) : "Date unknown";
const fmtG = (g: number) => `${Math.round(g * 10) / 10} g`;
const totalG = (o: Office) => o.visits.reduce((t, v) => t + (v.grams || 0), 0);

const PARKED = { lat: 43.6, lng: -84.6 }; // where the old server lookup left offices it couldn't find
const wait = (ms: number) => new Promise((r) => setTimeout(r, ms));
async function lookup(q: string, details = false): Promise<{ lat: number; lng: number; state?: string } | null> {
  try {
    const r = await fetch(
      `https://nominatim.openstreetmap.org/search?format=json&limit=1&countrycodes=us,ca${details ? "&addressdetails=1" : ""}&q=${encodeURIComponent(q)}`
    );
    if (!r.ok) return null;
    const [hit] = await r.json();
    return hit ? { lat: parseFloat(hit.lat), lng: parseFloat(hit.lon), state: hit.address?.state } : null;
  } catch {
    return null;
  }
}

async function lookupIn(q: string, state: string | null) {
  const hit = await lookup(q, !!state);
  if (hit && state && hit.state && hit.state.toLowerCase() !== state.toLowerCase()) return null;
  return hit;
}

// Distance in km between two points
function km(a: { lat: number; lng: number }, b: { lat: number; lng: number }) {
  const r = Math.PI / 180;
  const x = Math.sin(((b.lat - a.lat) * r) / 2) ** 2 +
    Math.cos(a.lat * r) * Math.cos(b.lat * r) * Math.sin(((b.lng - a.lng) * r) / 2) ** 2;
  return 12742 * Math.asin(Math.sqrt(x));
}

// Offices whose pin location has already been checked, remembered in this browser
// (v2: re-check everything after the state-name fix, so Canton, MI pins come back from Mississippi)
const CHECKED_KEY = "scrappy_pins_checked_v2";
function readChecked(): Set<string> {
  try {
    return new Set(JSON.parse(localStorage.getItem(CHECKED_KEY) || "[]"));
  } catch {
    return new Set();
  }
}
function writeChecked(ids: Set<string>) {
  try {
    localStorage.setItem(CHECKED_KEY, JSON.stringify(Array.from(ids)));
  } catch {
    /* storage blocked: it'll just check again next time */
  }
}

async function api(path: string, method = "GET", body?: unknown) {
  const r = await fetch(path, {
    method,
    headers: body ? { "Content-Type": "application/json" } : undefined,
    body: body ? JSON.stringify(body) : undefined,
  });
  const data = await r.json().catch(() => ({}));
  return { ok: r.ok, status: r.status, data };
}

const input: React.CSSProperties = {
  width: "100%", boxSizing: "border-box", padding: "10px 12px", border: `1px solid ${line}`,
  borderRadius: 10, font: "inherit", fontSize: 15, background: "#fff", color: ink,
};
const btn = (bg: string, fg = "#fff"): React.CSSProperties => ({
  background: bg, color: fg, border: "none", borderRadius: 999, padding: "10px 18px",
  font: "inherit", fontWeight: 600, fontSize: 14, cursor: "pointer",
});
const chip: React.CSSProperties = {
  ...btn("rgba(255,255,255,.95)", ink), padding: "7px 12px", fontSize: 13, boxShadow: "0 1px 4px rgba(0,0,0,.15)",
};

// ───────────────────────────── password gate ─────────────────────────────
function Gate({ onIn }: { onIn: () => void }) {
  const [pw, setPw] = useState("");
  const [err, setErr] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setBusy(true);
    setErr(null);
    const r = await api("/api/scrappy/login", "POST", { password: pw });
    setBusy(false);
    if (r.ok) onIn();
    else setErr(r.data.error || "Couldn't sign in.");
  };
  return (
    <main style={{ minHeight: "100vh", display: "grid", placeItems: "center", background: ink, padding: 24 }}>
      <form onSubmit={submit} style={{ background: "#f7f4ee", borderRadius: 16, padding: 28, width: "100%", maxWidth: 340 }}>
        <h1 style={{ fontFamily: "Georgia, serif", margin: "0 0 4px", fontSize: 28, color: ink }}>Scrappy Dave</h1>
        <p style={{ margin: "0 0 20px", color: dim, fontSize: 14 }}>Office map. Private.</p>
        <input type="password" autoFocus placeholder="Password" value={pw} onChange={(e) => setPw(e.target.value)} style={input} />
        {err && <p style={{ color: "#b3412e", fontSize: 14, margin: "10px 0 0" }}>{err}</p>}
        <button disabled={busy || !pw} style={{ ...btn(ink), width: "100%", marginTop: 14, opacity: busy || !pw ? 0.6 : 1 }}>
          {busy ? "…" : "Open map"}
        </button>
      </form>
    </main>
  );
}

// ───────────────────────────── page ─────────────────────────────
export default function ScrappyDaveMap() {
  const [authed, setAuthed] = useState<boolean | null>(null);
  const [offices, setOffices] = useState<Office[]>([]);
  const [selectedId, setSelectedId] = useState<string | null>(null);
  const [flyTo, setFlyTo] = useState<{ lat: number; lng: number; zoom?: number; key: number } | null>(null);
  const [fitAllKey, setFitAllKey] = useState(0);
  const [panel, setPanel] = useState<"office" | "add" | null>(null);
  const [placing, setPlacing] = useState<null | { kind: "new" } | { kind: "move"; id: string }>(null);
  const [search, setSearch] = useState("");
  const [filter, setFilter] = useState<Status | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [locating, setLocating] = useState<{ label: string; n: number } | null>(null); // placement progress

  // new-office form
  const [form, setForm] = useState({ name: "", address: "", phone: "", contact: "" });
  // visit form
  const [visit, setVisit] = useState({ day: today(), bought: false, grams: "", note: "" });
  const [busy, setBusy] = useState(false);
  const [notesDraft, setNotesDraft] = useState<string | null>(null); // editing office notes
  // Editing office details / past visits: only on the one claimed editing device
  const [editor, setEditor] = useState<{ setup: boolean; claimed: boolean; editor: boolean } | null>(null);
  const [details, setDetails] = useState<null | { name: string; city: string; address: string; phone: string; contact: string }>(null);
  const [visitEdit, setVisitEdit] = useState<null | { id: string; day: string; grams: string; bought: boolean; note: string }>(null);

  const load = useCallback(async () => {
    const r = await api("/api/scrappy/offices");
    if (r.status === 401) return setAuthed(false);
    if (!r.ok) return setError(r.data.error || "Couldn't load offices. Has scrappy.sql been run in Supabase?");
    setAuthed(true);
    setOffices(r.data.offices);
    const e = await api("/api/scrappy/editor");
    if (e.ok) setEditor(e.data);
  }, []);

  // Offices added by import have no map position yet. Your browser looks each one up on
  // OpenStreetMap and saves it, dropping the pin straight away. A name match only counts if
  // it's within 40 km of the office's own city (otherwise e.g. "Walter Phillips DDS" lands in
  // Mississippi); if not, the pin goes near the city centre, flagged as approximate.
  // Pins placed earlier are checked once the same way (remembered per browser), so ones that
  // landed in the wrong place get pulled back to their city. Lookups are 1 second apart.
  const needsPlacing = (o: Office) =>
    o.latitude == null || (o.approx && o.latitude === PARKED.lat && o.longitude === PARKED.lng);
  const hasTodo = offices.some(needsPlacing);
  const loaded = offices.length > 0;
  const placingRun = useRef(false);
  useEffect(() => {
    if (!loaded || placingRun.current) return;
    const checked = readChecked();
    const codeOf = (o: Office) => stateCode(o.city, o.address);
    const outside = (o: Office) =>
      o.latitude != null && o.longitude != null && !inArea(codeOf(o), o.latitude, o.longitude);
    const todo = offices.filter(needsPlacing);
    // Pins sitting outside their own state are always re-checked; others once per browser
    const toCheck = offices.filter(
      (o) => !needsPlacing(o) && o.latitude != null && (outside(o) || (o.city && !checked.has(o.id)))
    );
    if (!todo.length && !toCheck.length) return;
    placingRun.current = true;
    let stop = false;
    (async () => {
      const centres = new Map<string, { lat: number; lng: number } | null>();
      const centreOf = async (o: Office) => {
        const town = o.city || o.address;
        if (!town) return null;
        if (!centres.has(town)) {
          const p = placeOf(town);
          let c = await lookupIn(p.q, p.state);
          await wait(1100);
          if (!c && p.state && o.city) {
            // Some Michigan places are townships, not cities (Canton, Shelby, Clinton…)
            c = await lookupIn(`${o.city.split(",")[0].trim()} Township, ${p.state}`, p.state);
            await wait(1100);
          }
          if (c && !inArea(codeOf(o), c.lat, c.lng)) c = null;
          centres.set(town, c);
        }
        return centres.get(town) ?? null;
      };
      const near = (c: { lat: number; lng: number }) => ({
        lat: c.lat + (Math.random() - 0.5) * 0.012,
        lng: c.lng + (Math.random() - 0.5) * 0.016,
      });
      const save = async (id: string, lat: number, lng: number, approx: boolean) => {
        await api("/api/scrappy/offices", "PATCH", { id, latitude: lat, longitude: lng, approx });
        setOffices((prev) => prev.map((x) => (x.id === id ? { ...x, latitude: lat, longitude: lng, approx } : x)));
      };
      // Last resort: park it in its own state (flagged approximate) instead of somewhere else
      const parkHome = async (o: Office) => {
        const a = AREAS[codeOf(o) || ""];
        if (!a) return false;
        const p = near(a.home);
        await save(o.id, p.lat, p.lng, true);
        return true;
      };

      // 1) Place offices with no position yet
      let left = todo.length;
      let missed = 0;
      for (const o of todo) {
        if (stop) break;
        setLocating({ label: "Placing", n: left });
        const c = await centreOf(o);
        const p = o.city ? placeOf(o.city) : null;
        let hit = p ? await lookupIn(`${o.name}, ${p.q}`, p.state) : null;
        await wait(1100);
        if (hit && c && km(hit, c) > 40) hit = null; // matched a same-named place elsewhere
        if (hit && !inArea(codeOf(o), hit.lat, hit.lng)) hit = null;
        if (hit) await save(o.id, hit.lat, hit.lng, false);
        else if (c) {
          const q = near(c);
          await save(o.id, q.lat, q.lng, true);
        } else if (!(await parkHome(o))) missed++;
        left--;
      }

      // 2) Check pins placed earlier: pull far-off ones back to their city
      left = toCheck.length;
      for (const o of toCheck) {
        if (stop) break;
        setLocating({ label: "Checking pin locations", n: left });
        const c = await centreOf(o);
        const pin = { lat: o.latitude as number, lng: o.longitude as number };
        if (c && (outside(o) || km(pin, c) > 40)) {
          const q = near(c);
          await save(o.id, q.lat, q.lng, true);
        } else if (!c && outside(o)) await parkHome(o);
        if (c || outside(o)) checked.add(o.id);
        left--;
      }
      writeChecked(checked);

      setLocating(null);
      placingRun.current = false;
      if (stop) return;
      setFitAllKey((k) => k + 1);
      if (missed) setError(`${missed} office${missed === 1 ? "" : "s"} couldn't be found. Reload the page to try again.`);
    })();
    return () => {
      stop = true;
      placingRun.current = false;
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [loaded, hasTodo]);

  useEffect(() => {
    load();
  }, [load]);

  const withStatus = useMemo(() => offices.map((o) => ({ ...o, status: statusOf(o) })), [offices]);
  const shown = useMemo(
    () =>
      withStatus
        .filter((o) => o.latitude != null && o.longitude != null && (!filter || o.status === filter))
        .map((o) => ({ ...o, latitude: o.latitude as number, longitude: o.longitude as number })),
    [withStatus, filter]
  );
  const counts = useMemo(() => {
    const c: Record<Status, number> = { new: 0, visited: 0, once: 0, repeat: 0 };
    withStatus.forEach((o) => c[o.status]++);
    return c;
  }, [withStatus]);
  const matches = useMemo(() => {
    const q = search.trim().toLowerCase();
    if (!q) return [];
    return withStatus
      .filter((o) => `${o.name} ${o.city || ""} ${o.address || ""} ${o.contact || ""} ${o.notes || ""}`.toLowerCase().includes(q))
      .slice(0, 8);
  }, [search, withStatus]);
  const selected = withStatus.find((o) => o.id === selectedId) || null;

  // When Buys or Rebuys is highlighted: those offices, biggest total grams first
  const [rankOpen, setRankOpen] = useState(true);
  const ranked = useMemo(() => {
    if (filter !== "once" && filter !== "repeat") return [];
    return withStatus
      .filter((o) => o.status === filter)
      .map((o) => ({ o, g: totalG(o) }))
      .sort((a, b) => b.g - a.g || a.o.name.localeCompare(b.o.name));
  }, [withStatus, filter]);

  const select = (id: string | null) => {
    if (placing) return;
    setSelectedId(id);
    setPanel(id ? "office" : null);
    setVisit({ day: today(), bought: false, grams: "", note: "" });
    setNotesDraft(null);
    setDetails(null);
    setVisitEdit(null);
    setError(null);
  };
  const goTo = (o: Office) => {
    select(o.id);
    if (o.latitude != null && o.longitude != null) setFlyTo({ lat: o.latitude, lng: o.longitude, key: Date.now() });
    setSearch("");
  };

  async function saveOffice(coords?: { lat: number; lng: number }) {
    setBusy(true);
    setError(null);
    const r = await api("/api/scrappy/offices", "POST", {
      ...form,
      ...(coords ? { latitude: coords.lat, longitude: coords.lng } : {}),
    });
    setBusy(false);
    if (r.status === 422) {
      setPlacing({ kind: "new" });
      return;
    }
    if (!r.ok) return setError(r.data.error || "Couldn't save.");
    setPlacing(null);
    setForm({ name: "", address: "", phone: "", contact: "" });
    await load();
    setSelectedId(r.data.id);
    setPanel("office");
    if (coords) setFlyTo({ ...coords, key: Date.now() });
  }

  async function onPlace(lat: number, lng: number) {
    if (!placing) return;
    if (placing.kind === "new") return saveOffice({ lat, lng });
    const id = placing.id;
    setPlacing(null);
    await api("/api/scrappy/offices", "PATCH", { id, latitude: lat, longitude: lng });
    await load();
  }

  async function logVisit() {
    if (!selected) return;
    setBusy(true);
    const r = await api("/api/scrappy/visits", "POST", {
      office_id: selected.id, visited_on: visit.day, bought: visit.bought, grams: visit.grams, note: visit.note,
    });
    setBusy(false);
    if (!r.ok) return setError(r.data.error || "Couldn't save the visit.");
    setVisit({ day: today(), bought: false, grams: "", note: "" });
    load();
  }

  async function saveNotes() {
    if (!selected || notesDraft === null) return;
    setBusy(true);
    const r = await api("/api/scrappy/offices", "PATCH", { id: selected.id, notes: notesDraft });
    setBusy(false);
    if (!r.ok) return setError(r.data.error || "Couldn't save the notes.");
    setNotesDraft(null);
    load();
  }

  async function claimEditing() {
    if (!window.confirm("Make this the only device that can edit office details and past visits?")) return;
    const r = await api("/api/scrappy/editor", "POST");
    if (!r.ok) return setError(r.data.error || "Couldn't set this device.");
    setEditor(r.data);
  }

  async function saveDetails() {
    if (!selected || !details) return;
    if (!details.name.trim()) return setError("Name is required.");
    setBusy(true);
    const r = await api("/api/scrappy/offices", "PATCH", { id: selected.id, ...details });
    setBusy(false);
    if (!r.ok) return setError(r.data.error || "Couldn't save the details.");
    setDetails(null);
    setError(null);
    load();
  }

  async function saveVisitEdit() {
    if (!visitEdit) return;
    setBusy(true);
    const r = await api("/api/scrappy/visits", "PATCH", {
      id: visitEdit.id, visited_on: visitEdit.day, grams: visitEdit.grams, bought: visitEdit.bought, note: visitEdit.note,
    });
    setBusy(false);
    if (!r.ok) return setError(r.data.error || "Couldn't save the visit.");
    setVisitEdit(null);
    setError(null);
    load();
  }

  async function deleteVisit(id: string) {
    if (!window.confirm("Delete this visit note?")) return;
    await api(`/api/scrappy/visits?id=${id}`, "DELETE");
    load();
  }

  async function deleteOffice() {
    if (!selected || !window.confirm(`Delete ${selected.name} and all its visit notes? This can't be undone.`)) return;
    await api(`/api/scrappy/offices?id=${selected.id}`, "DELETE");
    select(null);
    load();
  }

  async function signOut() {
    await api("/api/scrappy/login", "DELETE");
    setAuthed(false);
    setOffices([]);
  }

  const head = (
    <Head>
      <title>Scrappy Dave · Office map</title>
      <meta name="robots" content="noindex, nofollow" />
      <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
    </Head>
  );

  if (authed === null && !error) return <>{head}<main style={{ minHeight: "100vh", background: ink }} /></>;
  if (authed === false) return <>{head}<Gate onIn={load} /></>;

  return (
    <>
      {head}
      <div className="sdm">
        <ScrappyMap
          offices={shown}
          selectedId={selectedId}
          onSelect={select}
          placing={!!placing}
          onPlace={onPlace}
          flyTo={flyTo}
          fitAllKey={fitAllKey}
          holdFit={hasTodo}
        />

        {/* Top bar: search + regions */}
        <div className="top">
          <div className="searchwrap">
            <input
              style={{ ...input, borderRadius: 999, boxShadow: "0 1px 6px rgba(0,0,0,.18)", border: "none" }}
              placeholder="Find an office…"
              value={search}
              onChange={(e) => setSearch(e.target.value)}
            />
            {matches.length > 0 && (
              <div className="results">
                {matches.map((o) => (
                  <button key={o.id} onClick={() => goTo(o)} className="result">
                    <span className="dot" style={{ background: STATUS[o.status].color }} />
                    <span>
                      <b>{o.name}</b>
                      {(o.address || o.city) && <small>{o.address || o.city}</small>}
                    </span>
                  </button>
                ))}
              </div>
            )}
          </div>
          <div className="regions">
            <button style={chip} onClick={() => setFitAllKey((k) => k + 1)}>All</button>
            {REGIONS.map((r) => (
              <button key={r.name} style={chip} onClick={() => setFlyTo({ lat: r.lat, lng: r.lng, zoom: r.zoom, key: Date.now() })}>
                {r.name}
              </button>
            ))}
          </div>
        </div>

        {/* Legend: tap a status to show only those pins, or All for everything */}
        <div className="legend">
          <button className={`leg ${filter ? "off" : "on"}`} onClick={() => setFilter(null)}>
            <span className="dot all" />
            All
            <b>{withStatus.length}</b>
          </button>
          {(Object.keys(STATUS) as Status[]).map((s) => (
            <button
              key={s}
              className={`leg ${filter === s ? "on" : filter ? "off" : ""}`}
              onClick={() => { setFilter((f) => (f === s ? null : s)); setRankOpen(true); }}
            >
              <span className="dot" style={{ background: STATUS[s].color }} />
              {STATUS[s].label}
              <b>{counts[s]}</b>
            </button>
          ))}
          {ranked.length > 0 && (
            <div className="rank">
              <button className="rankhead" onClick={() => setRankOpen((v) => !v)} aria-expanded={rankOpen}>
                {STATUS[filter as Status].label}: biggest to smallest
                <span className={`caret ${rankOpen ? "up" : ""}`}>▾</span>
              </button>
              {rankOpen && (
                <ol className="ranklist">
                  {ranked.map(({ o, g }, i) => (
                    <li key={o.id}>
                      <button onClick={() => goTo(o)} className={o.id === selectedId ? "sel" : ""}>
                        <span className="rn">{i + 1}</span>
                        <span className="rname">
                          {o.name}
                          {o.city && <small>{o.city}</small>}
                        </span>
                        <b>{g > 0 ? fmtG(g) : "—"}</b>
                      </button>
                    </li>
                  ))}
                </ol>
              )}
            </div>
          )}
          <div className="legfoot">
            <button style={{ ...btn(ink), padding: "8px 14px" }} onClick={() => { setSelectedId(null); setPanel("add"); setError(null); }}>
              + Add office
            </button>
            <button onClick={signOut} className="link">Sign out</button>
          </div>
        </div>

        {locating && locating.n > 0 && (
          <div className="banner">
            {locating.label === "Placing"
              ? `Placing ${locating.n} office${locating.n === 1 ? "" : "s"} on the map…`
              : `Checking pin locations… ${locating.n} left`}
          </div>
        )}

        {/* Tap-to-place banner */}
        {placing && (
          <div className="banner">
            {placing.kind === "new"
              ? "Couldn't find that address. Tap the spot on the map where the office is."
              : "Tap the new spot for this pin."}
            <button className="link light" onClick={() => setPlacing(null)}>Cancel</button>
          </div>
        )}

        {/* Side panel */}
        {panel && !placing && (
          <aside className="panel">
            <button className="close" onClick={() => select(null)} aria-label="Close">×</button>

            {panel === "add" && (
              <>
                <h2>Add an office</h2>
                <form
                  onSubmit={(e) => { e.preventDefault(); saveOffice(); }}
                  style={{ display: "grid", gap: 10 }}
                >
                  <input style={input} placeholder="Office name *" value={form.name} onChange={(e) => setForm({ ...form, name: e.target.value })} required />
                  <input style={input} placeholder="Street address, city, state" value={form.address} onChange={(e) => setForm({ ...form, address: e.target.value })} />
                  <input style={input} placeholder="Phone" value={form.phone} onChange={(e) => setForm({ ...form, phone: e.target.value })} />
                  <input style={input} placeholder="Contact person" value={form.contact} onChange={(e) => setForm({ ...form, contact: e.target.value })} />
                  <div style={{ display: "flex", gap: 8, flexWrap: "wrap" }}>
                    <button disabled={busy || !form.name.trim()} style={{ ...btn(ink), opacity: busy || !form.name.trim() ? 0.6 : 1 }}>
                      {busy ? "Finding it…" : "Save & place pin"}
                    </button>
                    <button type="button" disabled={!form.name.trim()} style={btn("#efe8db", ink)} onClick={() => setPlacing({ kind: "new" })}>
                      Tap it on the map
                    </button>
                  </div>
                  <p className="hint">New offices start gray until you log a visit.</p>
                </form>
              </>
            )}

            {panel === "office" && selected && (
              <>
                <span className="status" style={{ background: STATUS[selected.status].color }}>{STATUS[selected.status].label}</span>
                {details ? (
                  <div className="editbox">
                    <h3 style={{ marginTop: 4 }}>Edit office details</h3>
                    <label>Name<input style={input} value={details.name} onChange={(e) => setDetails({ ...details, name: e.target.value })} /></label>
                    <label>City<input style={input} placeholder="Canton, MI" value={details.city} onChange={(e) => setDetails({ ...details, city: e.target.value })} /></label>
                    <label>Address<input style={input} value={details.address} onChange={(e) => setDetails({ ...details, address: e.target.value })} /></label>
                    <label>Phone<input style={input} value={details.phone} onChange={(e) => setDetails({ ...details, phone: e.target.value })} /></label>
                    <label>Contact<input style={input} value={details.contact} onChange={(e) => setDetails({ ...details, contact: e.target.value })} /></label>
                    <p className="hint">Changed the location? Use <b>Move pin</b> below to put the pin on it.</p>
                    <div style={{ display: "flex", gap: 12, alignItems: "center" }}>
                      <button disabled={busy} style={{ ...btn(ink), padding: "8px 16px" }} onClick={saveDetails}>{busy ? "Saving…" : "Save details"}</button>
                      <button className="link" onClick={() => setDetails(null)}>Cancel</button>
                    </div>
                  </div>
                ) : (
                  <div className="namerow">
                    <h2>{selected.name}</h2>
                    {editor?.editor && (
                      <button className="link" onClick={() => setDetails({
                        name: selected.name, city: selected.city || "", address: selected.address || "",
                        phone: selected.phone || "", contact: selected.contact || "",
                      })}>Edit details</button>
                    )}
                  </div>
                )}
                {selected.approx && (
                  <p className="warn">
                    Approximate spot ({selected.city || "city center"}). Use <b>Move pin</b> below to put it on the office.
                  </p>
                )}
                <a className="meta" target="_blank" rel="noreferrer"
                   href={
                     selected.approx || selected.latitude == null
                       ? `https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(`${selected.name} ${selected.address || selected.city || ""}`)}`
                       : `https://www.google.com/maps/dir/?api=1&destination=${selected.latitude},${selected.longitude}`
                   }>
                  {selected.address || selected.city || "Directions"} ↗
                </a>
                {selected.phone && <a className="meta" href={`tel:${selected.phone}`}>{selected.phone}</a>}
                {selected.contact && <p className="meta">Contact: {selected.contact}</p>}
                <p className="meta">
                  {selected.visits.length} visit{selected.visits.length === 1 ? "" : "s"} ·{" "}
                  {selected.visits.filter((v) => v.bought).length} bought
                  {totalG(selected) > 0 && <> · <b style={{ color: ink }}>{fmtG(totalG(selected))} total</b></>}
                </p>

                {notesDraft === null ? (
                  <div className="onotes" onClick={() => setNotesDraft(selected.notes || "")} title="Tap to edit">
                    {selected.notes ? <p>{selected.notes}</p> : <p className="hint">+ Add office notes</p>}
                  </div>
                ) : (
                  <div style={{ marginTop: 10 }}>
                    <textarea
                      autoFocus
                      style={{ ...input, minHeight: 70, resize: "vertical" }}
                      placeholder="Who handles scrap, best day to come by…"
                      value={notesDraft}
                      onChange={(e) => setNotesDraft(e.target.value)}
                    />
                    <div style={{ display: "flex", gap: 12, alignItems: "center", marginTop: 6 }}>
                      <button disabled={busy} style={{ ...btn(ink), padding: "7px 14px" }} onClick={saveNotes}>Save notes</button>
                      <button className="link" onClick={() => setNotesDraft(null)}>Cancel</button>
                    </div>
                  </div>
                )}

                <div className="logbox">
                  <h3>Log a visit</h3>
                  <div style={{ display: "flex", gap: 8, alignItems: "center", flexWrap: "wrap" }}>
                    <input type="date" style={{ ...input, width: "auto" }} value={visit.day} onChange={(e) => setVisit({ ...visit, day: e.target.value })} />
                    <input
                      type="number" inputMode="decimal" min="0" step="0.1" placeholder="Grams"
                      style={{ ...input, width: 96 }} value={visit.grams}
                      onChange={(e) => setVisit({ ...visit, grams: e.target.value, bought: visit.bought || !!e.target.value })}
                    />
                    <label style={{ display: "flex", gap: 6, alignItems: "center", fontSize: 15 }}>
                      <input type="checkbox" checked={visit.bought} onChange={(e) => setVisit({ ...visit, bought: e.target.checked })} />
                      Bought scrap
                    </label>
                  </div>
                  <textarea
                    style={{ ...input, minHeight: 84, marginTop: 8, resize: "vertical" }}
                    placeholder="Notes: who you talked to, what they had, follow-up…"
                    value={visit.note}
                    onChange={(e) => setVisit({ ...visit, note: e.target.value })}
                  />
                  <p className="hint">Clear the date if you don&apos;t know it.</p>
                  <button disabled={busy} style={{ ...btn(ink), marginTop: 8 }} onClick={logVisit}>
                    {busy ? "Saving…" : "Save visit"}
                  </button>
                </div>

                <h3>Visits</h3>
                {selected.visits.length === 0 && <p className="hint">No visits yet.</p>}
                <ul className="visits">
                  {selected.visits.map((v) =>
                    visitEdit?.id === v.id ? (
                      <li key={v.id} className="vedit">
                        <div style={{ display: "flex", gap: 8, alignItems: "center", flexWrap: "wrap" }}>
                          <input type="date" style={{ ...input, width: "auto" }} value={visitEdit.day} onChange={(e) => setVisitEdit({ ...visitEdit, day: e.target.value })} />
                          <input
                            type="number" inputMode="decimal" min="0" step="0.1" placeholder="Grams"
                            style={{ ...input, width: 96 }} value={visitEdit.grams}
                            onChange={(e) => setVisitEdit({ ...visitEdit, grams: e.target.value, bought: visitEdit.bought || !!e.target.value })}
                          />
                          <label style={{ display: "flex", gap: 6, alignItems: "center", fontSize: 14 }}>
                            <input type="checkbox" checked={visitEdit.bought} onChange={(e) => setVisitEdit({ ...visitEdit, bought: e.target.checked })} />
                            Bought
                          </label>
                        </div>
                        <textarea
                          style={{ ...input, minHeight: 70, marginTop: 8, resize: "vertical" }}
                          value={visitEdit.note}
                          onChange={(e) => setVisitEdit({ ...visitEdit, note: e.target.value })}
                        />
                        <div style={{ display: "flex", gap: 12, alignItems: "center", marginTop: 8 }}>
                          <button disabled={busy} style={{ ...btn(ink), padding: "7px 14px" }} onClick={saveVisitEdit}>{busy ? "Saving…" : "Save"}</button>
                          <button className="link" onClick={() => setVisitEdit(null)}>Cancel</button>
                          <button className="link danger" style={{ marginLeft: "auto" }} onClick={() => deleteVisit(v.id)}>Delete</button>
                        </div>
                      </li>
                    ) : (
                      <li
                        key={v.id}
                        className={editor?.editor ? "editable" : ""}
                        title={editor?.editor ? "Tap to edit" : undefined}
                        onClick={() => editor?.editor && setVisitEdit({
                          id: v.id, day: v.visited_on || "", grams: v.grams != null ? String(v.grams) : "", bought: v.bought, note: v.note || "",
                        })}
                      >
                        <div className="vhead">
                          <b>{pretty(v.visited_on)}</b>
                          {v.bought && <span className="bought">{v.grams != null ? fmtG(v.grams) : "Bought"}</span>}
                          {editor?.editor ? (
                            <span className="edithint">Edit</span>
                          ) : (
                            <button className="link" onClick={(e) => { e.stopPropagation(); deleteVisit(v.id); }}>Delete</button>
                          )}
                        </div>
                        {v.note && <p>{v.note}</p>}
                      </li>
                    )
                  )}
                </ul>

                <div style={{ display: "flex", gap: 16, marginTop: 24 }}>
                  <button className="link" onClick={() => setPlacing({ kind: "move", id: selected.id })}>Move pin</button>
                  <button className="link danger" onClick={deleteOffice}>Delete office</button>
                </div>
                {editor?.editor && <p className="hint" style={{ marginTop: 14 }}>✎ This is your editing device. Tap a visit to edit it.</p>}
                {editor?.setup && !editor.claimed && (
                  <button className="link" style={{ marginTop: 14 }} onClick={claimEditing}>Make this my editing device</button>
                )}
              </>
            )}

            {error && <p style={{ color: "#b3412e", fontSize: 14 }}>{error}</p>}
          </aside>
        )}
        {!panel && error && <div className="banner">{error}</div>}
      </div>

      <style jsx global>{`
        body { background: ${ink}; }
      `}</style>
      <style jsx>{`
        .sdm {
          position: fixed; inset: 0; overflow: hidden; color: ${ink};
          font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Helvetica, Arial, sans-serif;
        }
        .top { position: absolute; top: 12px; left: 12px; right: 12px; z-index: 10; display: flex; flex-direction: column; gap: 8px; pointer-events: none; }
        .top > * { pointer-events: auto; }
        .searchwrap { position: relative; max-width: 360px; }
        .results { position: absolute; top: 46px; left: 0; right: 0; background: #fff; border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,.2); overflow: hidden; }
        .result { display: flex; gap: 10px; align-items: center; width: 100%; padding: 10px 12px; border: none; background: none; text-align: left; font: inherit; cursor: pointer; color: ${ink}; }
        .result:hover { background: #f4efe6; }
        .result small { display: block; color: ${dim}; font-size: 12px; }
        .regions { display: flex; gap: 6px; flex-wrap: wrap; }
        .dot { width: 12px; height: 12px; border-radius: 50%; flex: none; display: inline-block; border: 2px solid #fff; box-shadow: 0 0 0 1px rgba(0,0,0,.15); }
        .legend {
          position: absolute; left: 12px; bottom: 24px; z-index: 10; background: rgba(255,255,255,.96);
          border-radius: 14px; padding: 10px; box-shadow: 0 2px 10px rgba(0,0,0,.2); display: grid; gap: 2px; min-width: 200px;
        }
        .leg { display: flex; align-items: center; gap: 8px; border: none; background: none; font: inherit; font-size: 14px; padding: 5px 6px; border-radius: 8px; cursor: pointer; color: ${ink}; text-align: left; }
        .leg:hover { background: #f4efe6; }
        .leg b { margin-left: auto; padding-left: 12px; }
        .leg.off { opacity: .35; }
        .leg.on { background: #efe8db; }
        .dot.all { background: conic-gradient(#8f98a0 0 25%, #3b7dd8 0 50%, #d39b2a 0 75%, #2e9b5a 0); }
        .rank { border-top: 1px solid ${line}; margin-top: 6px; padding-top: 6px; }
        .rankhead { display: flex; align-items: center; gap: 8px; width: 100%; border: none; background: none; font: inherit; font-size: 13px; font-weight: 600; color: ${ink}; padding: 5px 6px; cursor: pointer; text-align: left; border-radius: 8px; }
        .rankhead:hover { background: #f4efe6; }
        .caret { margin-left: auto; transition: transform .15s; }
        .caret.up { transform: rotate(180deg); }
        .ranklist { list-style: none; margin: 2px 0 0; padding: 0; max-height: 38vh; overflow-y: auto; max-width: 300px; }
        .ranklist button { display: flex; align-items: center; gap: 8px; width: 100%; border: none; background: none; font: inherit; font-size: 13px; color: ${ink}; padding: 6px; cursor: pointer; text-align: left; border-radius: 8px; }
        .ranklist button:hover, .ranklist button.sel { background: #efe8db; }
        .rn { color: ${dim}; font-size: 12px; width: 18px; text-align: right; flex: none; }
        .rname { flex: 1; min-width: 0; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
        .rname small { color: ${dim}; margin-left: 6px; font-size: 11px; }
        .ranklist b { flex: none; padding-left: 8px; }
        .legfoot { display: flex; justify-content: space-between; align-items: center; margin-top: 6px; gap: 12px; }
        .link { background: none; border: none; padding: 0; font: inherit; font-size: 13px; color: ${dim}; text-decoration: underline; cursor: pointer; }
        .link.light { color: #fff; margin-left: 12px; }
        .link.danger { color: #b3412e; }
        .banner {
          position: absolute; top: 108px; left: 50%; transform: translateX(-50%); z-index: 20; background: ${ink}; color: #fff;
          padding: 10px 16px; border-radius: 999px; font-size: 14px; box-shadow: 0 2px 10px rgba(0,0,0,.3); max-width: 90vw; text-align: center;
        }
        .panel {
          position: absolute; top: 12px; right: 12px; bottom: 12px; width: 380px; z-index: 15; background: #f7f4ee;
          border-radius: 16px; box-shadow: 0 4px 24px rgba(0,0,0,.25); padding: 22px; overflow-y: auto; box-sizing: border-box;
        }
        .panel h2 { font-family: Georgia, serif; font-size: 24px; margin: 8px 0 8px; }
        .namerow { display: flex; align-items: baseline; gap: 12px; }
        .namerow h2 { flex: 1; }
        .editbox { background: #fff; border: 1px solid ${line}; border-radius: 12px; padding: 6px 14px 14px; margin: 8px 0 12px; display: grid; gap: 8px; }
        .editbox label { display: grid; gap: 4px; font-size: 12px; color: ${dim}; }
        .visits li.editable { cursor: pointer; }
        .visits li.editable:hover { border-color: #cdbf9f; }
        .edithint { margin-left: auto; font-size: 12px; color: ${dim}; text-decoration: underline; }
        .vedit { border-color: #cdbf9f !important; }
        .panel h3 { font-size: 15px; margin: 20px 0 8px; }
        .close { position: absolute; top: 10px; right: 12px; border: none; background: none; font-size: 26px; cursor: pointer; color: ${dim}; }
        .status { display: inline-block; color: #fff; font-size: 12px; font-weight: 600; padding: 3px 10px; border-radius: 999px; }
        .meta { display: block; margin: 0 0 4px; color: ${dim}; font-size: 14px; text-decoration: none; }
        a.meta:hover { color: ${ink}; }
        .hint { color: ${dim}; font-size: 13px; margin: 4px 0; }
        .onotes { margin-top: 10px; background: #fff; border: 1px dashed ${line}; border-radius: 10px; padding: 8px 12px; cursor: text; }
        .onotes p { margin: 0; font-size: 14px; white-space: pre-wrap; }
        .warn { background: #fff4dc; border: 1px solid #ecd39a; color: #6b5214; font-size: 13px; border-radius: 10px; padding: 8px 10px; margin: 4px 0 8px; }
        .logbox { background: #fff; border: 1px solid ${line}; border-radius: 12px; padding: 4px 14px 14px; margin-top: 16px; }
        .visits { list-style: none; padding: 0; margin: 0; display: grid; gap: 10px; }
        .visits li { background: #fff; border: 1px solid ${line}; border-radius: 12px; padding: 12px 14px; }
        .visits p { margin: 6px 0 0; font-size: 14px; white-space: pre-wrap; line-height: 1.45; }
        .vhead { display: flex; align-items: center; gap: 8px; font-size: 14px; }
        .vhead .link { margin-left: auto; font-size: 12px; }
        .bought { background: #2e9b5a; color: #fff; font-size: 11px; font-weight: 600; padding: 2px 8px; border-radius: 999px; }
        @media (max-width: 760px) {
          .panel { top: auto; left: 0; right: 0; bottom: 0; width: auto; max-height: 72vh; border-radius: 16px 16px 0 0; }
          .legend { bottom: 16px; min-width: 0; }
          .regions { flex-wrap: nowrap; overflow-x: auto; padding-bottom: 4px; }
          .regions button { flex: none; }
        }
      `}</style>
    </>
  );
}
