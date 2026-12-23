// /live — one place to watch Davis's livestreams and pick your platform.
// Turn it on/off from this same page: sign in at /room with the studio email,
// then open /live and the controls appear at the bottom.
import Head from "next/head";
import { useCallback, useEffect, useState } from "react";
import { useLang } from "../components/i18n";
import { LIVE_LINKS, LiveState, youtubeId } from "../lib/live";

const T = {
  en: {
    liveNow: "LIVE NOW",
    offAir: "Not live right now",
    pick: "Watch on whichever app you like",
    pickNote: "The chat is separate on each one — say hi wherever you are.",
    next: "Next live",
    noNext: "Follow along and you'll hear when the next one starts.",
    follow: "Follow",
    stay: "Stay in touch",
    stayNote: "Get a free song and hear about shows first.",
    back: "← Gallery",
    openYouTube: "Open the stream on YouTube",
  },
  es: {
    liveNow: "EN VIVO AHORA",
    offAir: "No estoy en vivo ahora",
    pick: "Míralo en la app que prefieras",
    pickNote: "Cada app tiene su propio chat — saluda desde donde estés.",
    next: "Próximo en vivo",
    noNext: "Sígueme y te enterarás cuando empiece el próximo.",
    follow: "Sígueme",
    stay: "Mantengámonos en contacto",
    stayNote: "Recibe una canción gratis y entérate primero de los shows.",
    back: "← Galería",
    openYouTube: "Abrir la transmisión en YouTube",
  },
};

function whenText(iso: string, lang: "en" | "es") {
  return new Date(iso).toLocaleString(lang === "es" ? "es-US" : "en-US", {
    weekday: "long",
    month: "long",
    day: "numeric",
    hour: "numeric",
    minute: "2-digit",
    timeZone: "America/Detroit",
    timeZoneName: "short",
  });
}

// <input type="datetime-local"> wants "YYYY-MM-DDTHH:mm" in the viewer's own time.
function toLocalInput(iso?: string | null) {
  if (!iso) return "";
  const d = new Date(iso);
  const pad = (n: number) => String(n).padStart(2, "0");
  return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}T${pad(d.getHours())}:${pad(d.getMinutes())}`;
}

export default function Live() {
  const { lang } = useLang();
  const t = T[lang];
  const [live, setLive] = useState<LiveState | null>(null);
  const [canEdit, setCanEdit] = useState(false);

  const load = useCallback(async (edit = false) => {
    const r = await fetch(`/api/live${edit ? "?edit=1" : ""}`).catch(() => null);
    if (!r?.ok) return;
    const d = await r.json();
    setLive(d.live);
    if (edit) setCanEdit(!!d.canEdit);
  }, []);

  useEffect(() => {
    load(true);
    // Flip to live (or back) on its own, without a refresh.
    const timer = setInterval(() => load(), 30_000);
    return () => clearInterval(timer);
  }, [load]);

  const ytId = youtubeId(live?.youtube_url);
  const platforms = [
    { name: "YouTube", href: live?.youtube_url || LIVE_LINKS.youtube },
    { name: "Instagram", href: LIVE_LINKS.instagram },
    { name: "TikTok", href: LIVE_LINKS.tiktok },
    { name: "Substack", href: live?.substack_url || LIVE_LINKS.substack },
  ];

  return (
    <>
      <Head>
        <title>{live?.is_live ? "● LIVE · Davis Caruso" : "Live · Davis Caruso"}</title>
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <meta name="description" content="Watch Davis Caruso live on YouTube, Instagram, TikTok or Substack." />
        <link
          href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,400;0,9..144,600;1,9..144,500&display=swap"
          rel="stylesheet"
        />
      </Head>

      <main className="live-page">
        <a href="/gallery" className="back">{t.back}</a>

        <header>
          <p className="name">DAVIS CARUSO</p>
          {live?.is_live ? (
            <h1 className="status on hand">
              <span className="dot" aria-hidden="true" /> {t.liveNow}
            </h1>
          ) : (
            <h1 className="status hand">{live ? t.offAir : "…"}</h1>
          )}
          {live?.is_live && live.title && <p className="title">{live.title}</p>}
        </header>

        {live?.is_live && (
          <>
            {ytId ? (
              <div className="player">
                <iframe
                  src={`https://www.youtube-nocookie.com/embed/${ytId}?autoplay=1&playsinline=1`}
                  title="Davis Caruso live on YouTube"
                  allow="autoplay; encrypted-media; picture-in-picture; fullscreen"
                  allowFullScreen
                />
              </div>
            ) : (
              <a className="yt-fallback" href={platforms[0].href} target="_blank" rel="noopener noreferrer">
                {t.openYouTube}
              </a>
            )}
          </>
        )}

        {!live?.is_live && live && (
          <section className="next">
            <p className="label">{t.next}</p>
            {live.next_show_at ? (
              <>
                <p className="when">{whenText(live.next_show_at, lang)}</p>
                {live.next_show_note && <p className="note">{live.next_show_note}</p>}
              </>
            ) : (
              <p className="note">{t.noNext}</p>
            )}
          </section>
        )}

        <section className="platforms">
          <p className="label">{live?.is_live ? t.pick : t.follow}</p>
          <div className="grid">
            {platforms.map((p) => (
              <a key={p.name} href={p.href} target="_blank" rel="noopener noreferrer" className="platform">
                {p.name}
              </a>
            ))}
          </div>
          {live?.is_live && <p className="note small">{t.pickNote}</p>}
        </section>

        <section className="stay">
          <a href="/gallery" className="stay-button">{t.stay} ✦</a>
          <p className="note small">{t.stayNote}</p>
        </section>

        {canEdit && live && <Controls live={live} onSaved={setLive} />}
      </main>

      <style jsx global>{`
        html, body { margin: 0; background: #efe6f8; }
      `}</style>
      <style jsx>{`
        .live-page {
          --lavender: #9b7fd4;
          --lavender-dark: #5e3d92;
          --gold: #dba43c;
          --ember: #e39a48;
          min-height: 100vh;
          box-sizing: border-box;
          padding: 28px 18px 80px;
          max-width: 860px;
          margin: 0 auto;
          font-family: "Fraunces", Georgia, serif;
          color: #3a2a55;
          text-align: center;
          background: radial-gradient(ellipse 70% 40% at 50% 0%, rgba(178, 146, 236, 0.35), transparent 70%);
        }
        .back { display: block; text-align: left; color: var(--lavender-dark); font-size: 0.85rem; text-decoration: none; }
        header { margin: 36px 0 26px; }
        .name { letter-spacing: 0.32em; font-size: 0.78rem; color: var(--lavender-dark); margin: 0 0 10px; }
        .status { font-weight: 400; font-size: 2rem; margin: 0; color: var(--lavender-dark); }
        .status.on { display: inline-flex; align-items: center; gap: 0.6rem; letter-spacing: 0.14em; font-weight: 600; color: #7e57c9; }
        .title { font-style: italic; font-size: 1.15rem; margin: 10px 0 0; }
        .dot { width: 12px; height: 12px; border-radius: 50%; background: var(--ember); animation: pulse 1.6s infinite; }
        @keyframes pulse {
          0% { box-shadow: 0 0 0 0 rgba(227, 154, 72, 0.7); }
          70% { box-shadow: 0 0 0 12px rgba(227, 154, 72, 0); }
          100% { box-shadow: 0 0 0 0 rgba(227, 154, 72, 0); }
        }
        .player { position: relative; width: 100%; aspect-ratio: 16 / 9; border-radius: 10px; overflow: hidden; box-shadow: 0 18px 50px rgba(94, 61, 146, 0.3); background: #1b1226; }
        .player iframe { position: absolute; inset: 0; width: 100%; height: 100%; border: 0; }
        .yt-fallback { display: inline-block; padding: 1rem 1.4rem; border-radius: 6px; background: #1b1226; color: #fdf9ff; text-decoration: none; }
        .label { letter-spacing: 0.2em; text-transform: uppercase; font-size: 0.75rem; color: var(--lavender-dark); margin: 34px 0 14px; }
        .when { font-size: 1.35rem; margin: 0; }
        .note { margin: 8px 0 0; color: #5b4a75; }
        .small { font-size: 0.85rem; }
        .grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 10px; }
        .platform {
          padding: 0.95rem 0.5rem; border: 1px solid var(--lavender); border-radius: 4px;
          color: var(--lavender-dark); text-decoration: none; font-weight: 600; letter-spacing: 0.06em;
          background: rgba(255, 255, 255, 0.55); transition: background 0.2s, color 0.2s;
        }
        .platform:hover { background: var(--lavender-dark); color: #fdf9ff; }
        .stay { margin-top: 40px; }
        .stay-button {
          display: inline-block; padding: 0.85rem 1.4rem; border-radius: 3px;
          background: linear-gradient(135deg, #b292ec, #7e57c9); color: #fdf9ff; text-decoration: none;
          font-size: 0.8rem; font-weight: 600; letter-spacing: 0.18em; text-transform: uppercase;
          box-shadow: 0 8px 26px rgba(126, 87, 201, 0.38);
        }
        @media (max-width: 560px) {
          .grid { grid-template-columns: repeat(2, 1fr); }
          .status { font-size: 1.6rem; }
        }
      `}</style>
    </>
  );
}

// Studio-only switchboard. Only shows for the STUDIO_EMAIL account.
function Controls({ live, onSaved }: { live: LiveState; onSaved: (l: LiveState) => void }) {
  const [form, setForm] = useState({
    title: live.title || "",
    youtube_url: live.youtube_url || "",
    substack_url: live.substack_url || "",
    next_show_at: toLocalInput(live.next_show_at),
    next_show_note: live.next_show_note || "",
  });
  const [msg, setMsg] = useState("");
  const set = (k: keyof typeof form) => (e: React.ChangeEvent<HTMLInputElement>) =>
    setForm((f) => ({ ...f, [k]: e.target.value }));

  const save = async (isLive: boolean) => {
    setMsg("Saving…");
    const r = await fetch("/api/live", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        ...form,
        is_live: isLive,
        next_show_at: form.next_show_at ? new Date(form.next_show_at).toISOString() : null,
      }),
    });
    const d = await r.json().catch(() => ({}));
    if (!r.ok) return setMsg(d.error || "Couldn't save.");
    onSaved(d.live);
    setMsg(isLive ? "You're live on the site ✦" : "Saved.");
  };

  return (
    <section className="controls">
      <p className="h">Studio controls</p>
      <label>Show title<input value={form.title} onChange={set("title")} placeholder="Friday night set from the studio" /></label>
      <label>YouTube live link<input value={form.youtube_url} onChange={set("youtube_url")} placeholder="https://youtube.com/live/…" /></label>
      <label>Substack live link<input value={form.substack_url} onChange={set("substack_url")} placeholder="https://daviscaruso.substack.com/p/…" /></label>
      <label>Next live (your time)<input type="datetime-local" value={form.next_show_at} onChange={set("next_show_at")} /></label>
      <label>Next live note<input value={form.next_show_note} onChange={set("next_show_note")} placeholder="Live from Sweetwaters, Kerrytown" /></label>
      <div className="row">
        {live.is_live ? (
          <>
            <button onClick={() => save(true)}>Update</button>
            <button className="end" onClick={() => save(false)}>End live</button>
          </>
        ) : (
          <>
            <button className="go" onClick={() => save(true)}>● Go live on the site</button>
            <button onClick={() => save(false)}>Save next show</button>
          </>
        )}
      </div>
      {msg && <p className="msg">{msg}</p>}
      <style jsx>{`
        .controls { margin-top: 60px; padding: 20px; border: 1px dashed #9b7fd4; border-radius: 10px; text-align: left; background: rgba(255,255,255,0.5); }
        .h { margin: 0 0 14px; letter-spacing: 0.2em; text-transform: uppercase; font-size: 0.75rem; color: #5e3d92; }
        label { display: block; font-size: 0.8rem; color: #5b4a75; margin-bottom: 12px; }
        input { display: block; width: 100%; box-sizing: border-box; margin-top: 4px; padding: 0.6rem; border: 1px solid #c7b2ec; border-radius: 4px; font: inherit; font-size: 0.95rem; background: #fff; }
        .row { display: flex; gap: 10px; flex-wrap: wrap; margin-top: 6px; }
        button { padding: 0.7rem 1.1rem; border: 1px solid #5e3d92; border-radius: 4px; background: #fff; color: #5e3d92; font: inherit; font-weight: 600; cursor: pointer; }
        .go { background: #7e57c9; color: #fff; border-color: #7e57c9; }
        .end { background: #a8412a; color: #fff; border-color: #a8412a; }
        .msg { margin: 10px 0 0; font-size: 0.85rem; color: #5e3d92; }
      `}</style>
    </section>
  );
}
