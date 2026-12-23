// daviscaruso.com/newrelease: listen links for whichever song came out most recently.
// The song changes by itself on each release date (Detroit time). Its links and cover
// come from lib/releases.ts; a platform without a link yet goes to the artist page.
// Taps are counted on /newrelease-stats (and in Vercel Analytics as "New Release Link").
import type { GetServerSideProps } from "next";
import Head from "next/head";
import Link from "next/link";
import { track } from "@vercel/analytics";
import { ARTIST_LINKS, getCurrentRelease } from "../lib/releases";
import { isNoTrack } from "../lib/noTrack";
import { useLang, type Lang } from "../components/i18n";

type Stream = { id: string; label: string; url: string };
type Props = { title: string; release: string; cover: string | null; streams: Stream[] };

const COPY: Record<Lang, { listen: string; note: string; gallery: string }> = {
  en: { listen: "Listen on", note: "My newest song · out now", gallery: "Explore the gallery →" },
  es: { listen: "Escucha en", note: "Mi canción más nueva · ya disponible", gallery: "Explora la galería →" },
};

export const getServerSideProps: GetServerSideProps<Props> = async ({ res }) => {
  const { title, releaseDate, cover, links } = getCurrentRelease();
  res.setHeader("Cache-Control", "s-maxage=300, stale-while-revalidate=600");
  return {
    props: {
      title,
      release: releaseDate,
      cover: cover ?? null,
      streams: [
        { id: "spotify", label: "Spotify", url: links.spotify ?? ARTIST_LINKS.spotify },
        { id: "apple", label: "Apple Music", url: links.apple ?? ARTIST_LINKS.apple },
        { id: "youtube", label: "YouTube", url: links.youtube ?? ARTIST_LINKS.youtube },
      ],
    },
  };
};

// Sent in the background so the button still opens the Spotify, Apple Music or YouTube app directly
function countTap(release: string, platform: string) {
  if (isNoTrack()) return;
  try {
    const body = new Blob([JSON.stringify({ release, platform })], { type: "application/json" });
    if (navigator.sendBeacon?.("/api/release-click", body)) return;
    fetch("/api/release-click", { method: "POST", body, keepalive: true }).catch(() => {});
  } catch {}
}

export default function NewRelease({ title, release, cover, streams }: Props) {
  const { lang, setLang } = useLang();
  const c = COPY[lang];
  return (
    <>
      <Head>
        <title>{`${title} · Davis Caruso`}</title>
        <meta name="description" content={`${title}, the newest song from Davis Caruso. Listen on Spotify, Apple Music and YouTube.`} />
        <meta property="og:title" content={`${title} · Davis Caruso`} />
        <meta property="og:description" content="My newest song, out now." />
        {cover && <meta property="og:image" content={cover} />}
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <link
          href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,400;0,9..144,600;1,9..144,600&display=swap"
          rel="stylesheet"
        />
      </Head>

      <main className="page">
        <div className="langs">
          {(["en", "es"] as Lang[]).map((l) => (
            <button key={l} type="button" className={l === lang ? "on" : ""} onClick={() => setLang(l)}>
              {l.toUpperCase()}
            </button>
          ))}
        </div>

        {cover && (
          // eslint-disable-next-line @next/next/no-img-element
          <img className="cover" src={cover} alt={`${title} cover art`} width={320} height={320} />
        )}

        <p className="name">DAVIS CARUSO</p>
        <h1 className="hand">{title}</h1>
        <p className="note">{c.note}</p>

        <div className="buttons">
          {streams.map((s) => (
            <a
              key={s.id}
              href={s.url}
              className={`stream ${s.id}`}
              target="_blank"
              rel="noopener noreferrer"
              onClick={() => {
                countTap(release, s.id);
                track("New Release Link", { platform: s.id, song: title });
              }}
            >
              {c.listen} {s.label}
            </a>
          ))}
        </div>

        <Link href="/gallery" className="gallery-link">
          {c.gallery}
        </Link>
      </main>

      <style jsx global>{`
        html,
        body {
          margin: 0;
          padding: 0;
          background: #efe6f8;
        }
      `}</style>

      <style jsx>{`
        .page {
          position: relative;
          min-height: 100vh;
          box-sizing: border-box;
          display: flex;
          flex-direction: column;
          align-items: center;
          gap: 1rem;
          padding: 3rem 1.2rem 2.5rem;
          background: radial-gradient(circle at 50% 0%, rgba(250, 243, 255, 0.7), transparent 50%),
            linear-gradient(180deg, #efe6f8 0%, #ebdffa 100%);
          font-family: "Fraunces", Georgia, serif;
          color: #5e3d92;
          text-align: center;
        }
        .langs {
          position: absolute;
          top: 1rem;
          right: 1rem;
          display: flex;
          gap: 0.3rem;
        }
        .langs button {
          border: 1px solid rgba(94, 61, 146, 0.35);
          background: transparent;
          color: #5e3d92;
          border-radius: 3px;
          padding: 0.2rem 0.5rem;
          font-family: inherit;
          font-size: 0.75rem;
          cursor: pointer;
        }
        .langs button.on {
          background: #5e3d92;
          color: #fdf9ff;
        }
        .cover {
          width: min(280px, 78vw);
          height: auto;
          aspect-ratio: 1;
          border: 1px solid rgba(219, 164, 60, 0.65);
          border-radius: 4px;
          box-shadow: 0 18px 50px rgba(112, 72, 190, 0.25);
        }
        .name {
          margin: 0;
          color: #c45e22;
          font-size: 0.78rem;
          font-weight: 600;
          letter-spacing: 0.3em;
        }
        h1 {
          margin: 0;
          font-size: 3.2rem;
          font-style: italic;
          font-weight: 600;
          line-height: 1;
        }
        .note {
          margin: 0 0 0.6rem;
          font-size: 0.9rem;
          opacity: 0.8;
        }
        .buttons {
          width: 100%;
          max-width: 440px;
          display: flex;
          flex-direction: column;
          gap: 0.6rem;
        }
        .stream {
          display: block;
          padding: 0.95rem 1rem;
          border-radius: 4px;
          color: #fdf9ff;
          text-decoration: none;
          font-size: 1rem;
          font-weight: 600;
          letter-spacing: 0.06em;
        }
        .stream.spotify {
          background: #1db954;
          color: #0b2614;
        }
        .stream.apple {
          background: linear-gradient(135deg, #fa5c78, #e8364f);
        }
        .stream.youtube {
          background: #e62117;
        }
        .page :global(.gallery-link) {
          margin-top: 0.8rem;
          color: #9b7fd4;
          font-size: 0.9rem;
          text-underline-offset: 3px;
        }
      `}</style>
    </>
  );
}
