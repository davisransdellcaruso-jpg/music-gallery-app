"use client";
// Small "LIVE NOW" pill on the gallery. Shows only while the live switch is on at /live.
import { useEffect, useState } from "react";
import { useLang } from "./i18n";

export default function LiveBanner() {
  const { lang } = useLang();
  const [live, setLive] = useState(false);

  useEffect(() => {
    let stop = false;
    const check = () =>
      fetch("/api/live")
        .then((r) => (r.ok ? r.json() : null))
        .then((d) => !stop && setLive(!!d?.live?.is_live))
        .catch(() => {});
    check();
    const t = setInterval(check, 60_000);
    return () => {
      stop = true;
      clearInterval(t);
    };
  }, []);

  if (!live) return null;

  return (
    <a href="/live" className="live-banner">
      <span className="dot" aria-hidden="true" />
      {lang === "es" ? "EN VIVO AHORA · VER" : "LIVE NOW · WATCH"}
      <style jsx>{`
        .live-banner {
          position: fixed;
          left: 50%;
          bottom: 22px;
          transform: translateX(-50%);
          z-index: 60;
          display: inline-flex;
          align-items: center;
          gap: 0.6rem;
          padding: 0.75rem 1.3rem;
          border-radius: 999px;
          background: linear-gradient(135deg, #b292ec, #7e57c9);
          color: #fdf9ff;
          font-family: "Fraunces", Georgia, serif;
          font-size: 0.78rem;
          font-weight: 600;
          letter-spacing: 0.18em;
          text-decoration: none;
          box-shadow: 0 10px 30px rgba(94, 61, 146, 0.45);
          white-space: nowrap;
        }
        .dot {
          width: 9px;
          height: 9px;
          border-radius: 50%;
          background: #e39a48;
          box-shadow: 0 0 0 0 rgba(227, 154, 72, 0.7);
          animation: pulse 1.6s infinite;
        }
        @keyframes pulse {
          0% { box-shadow: 0 0 0 0 rgba(227, 154, 72, 0.7); }
          70% { box-shadow: 0 0 0 10px rgba(227, 154, 72, 0); }
          100% { box-shadow: 0 0 0 0 rgba(227, 154, 72, 0); }
        }
      `}</style>
    </a>
  );
}
