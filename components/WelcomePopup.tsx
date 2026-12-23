// components/WelcomePopup.tsx
import { useEffect, useState } from "react";
import { useLang } from "./i18n";
import type { AdLang } from "../lib/adLang";
import { trackRedditCustom } from "../lib/redditPixel";
import { getSource, logSignupEvent } from "../lib/signupTracking";

const STORAGE_KEY = "dc_welcome_seen";

const en = {
  // Step 1: the offer (the song leads, staying in touch comes with it)
  kicker: "A SONG FOR YOU",
  title: "Hear an unreleased song from Periwinkle",
  // Used instead of `title` when a page offers one named song (ad pages)
  titleSong: (song: string) => `Hear “${song}”, unreleased, before anyone else`,
  listenNow: "Listen now while the email arrives:",
  copy: "Tell me where to send it. Every so often I'll also send new music, shows, and stories.",
  placeholder: "your email",
  emailAria: "Your email",
  submit: "SEND ME THE SONG",
  fine: "No spam. Unsubscribe anytime.",
  // Step 2: check your inbox
  doneTitle: "Check your inbox",
  doneBefore: "Your song is on its way to ",
  doneAfter: '. Open the email and tap "Get my song".',
  doneFine: "Nothing there in a minute? Check your spam or promotions folder.",
  close: "CLOSE",
  closeAria: "Close",
  errEmail: "Please enter a valid email.",
  errSend: "Couldn't send the email. Please try again.",
  errServer: "Something went wrong. Please try again.",
};

type Copy = typeof en;
type ErrKey = "errEmail" | "errSend" | "errServer";

const es: Copy = {
  kicker: "UNA CANCIÓN PARA TI",
  title: "Escucha una canción inédita de Periwinkle",
  titleSong: (song: string) => `Escucha “${song}”, inédita, antes que nadie`,
  listenNow: "Escúchala ya mientras llega el correo:",
  copy: "Dime a dónde enviártela. De vez en cuando también te enviaré música nueva, conciertos e historias.",
  placeholder: "tu correo electrónico",
  emailAria: "Tu correo electrónico",
  submit: "ENVÍAME LA CANCIÓN",
  fine: "Nada de spam. Puedes darte de baja cuando quieras.",
  doneTitle: "Revisa tu bandeja de entrada",
  doneBefore: "Tu canción va en camino a ",
  doneAfter: '. Abre el correo y toca "Quiero mi canción".',
  doneFine: "¿No llega en un minuto? Revisa tu carpeta de spam o de promociones.",
  close: "CERRAR",
  closeAria: "Cerrar",
  errEmail: "Escribe un correo electrónico válido.",
  errSend: "No pudimos enviar el correo. Inténtalo de nuevo.",
  errServer: "Algo salió mal. Inténtalo de nuevo.",
};

// Portuguese and Indonesian: only used on ad pages (see lib/adLang.ts)
const pt: Copy = {
  kicker: "UMA MÚSICA PARA VOCÊ",
  title: "Ouça uma música inédita de Periwinkle",
  titleSong: (song: string) => `Ouça “${song}”, inédita, antes de todo mundo`,
  listenNow: "Ouça agora enquanto o e-mail chega:",
  copy: "Me diga para onde enviar. De vez em quando também vou te mandar músicas novas, shows e histórias.",
  placeholder: "seu e-mail",
  emailAria: "Seu e-mail",
  submit: "ME ENVIE A MÚSICA",
  fine: "Sem spam. Cancele quando quiser.",
  doneTitle: "Confira seu e-mail",
  doneBefore: "Sua música está a caminho de ",
  doneAfter: '. Abra o e-mail e toque em "Quero minha música".',
  doneFine: "Não chegou em um minuto? Confira a pasta de spam ou promoções.",
  close: "FECHAR",
  closeAria: "Fechar",
  errEmail: "Digite um e-mail válido.",
  errSend: "Não foi possível enviar o e-mail. Tente novamente.",
  errServer: "Algo deu errado. Tente novamente.",
};

const id: Copy = {
  kicker: "SEBUAH LAGU UNTUKMU",
  title: "Dengarkan lagu yang belum dirilis dari Periwinkle",
  titleSong: (song: string) => `Dengarkan “${song}”, belum dirilis, sebelum orang lain`,
  listenNow: "Dengarkan sekarang sambil menunggu emailnya:",
  copy: "Beri tahu aku ke mana harus mengirimnya. Sesekali aku juga akan mengirim musik baru, jadwal konser, dan cerita.",
  placeholder: "email kamu",
  emailAria: "Email kamu",
  submit: "KIRIMKAN LAGUNYA",
  fine: "Tanpa spam. Berhenti berlangganan kapan saja.",
  doneTitle: "Cek kotak masukmu",
  doneBefore: "Lagumu sedang dikirim ke ",
  doneAfter: '. Buka emailnya dan ketuk "Dapatkan laguku".',
  doneFine: "Belum masuk dalam semenit? Cek folder spam atau promosi.",
  close: "TUTUP",
  closeAria: "Tutup",
  errEmail: "Masukkan email yang valid.",
  errSend: "Email tidak dapat dikirim. Silakan coba lagi.",
  errServer: "Terjadi kesalahan. Silakan coba lagi.",
};

const COPY: Record<AdLang, Copy> = { en, es, pt, id };

// Language button labels. Portuguese and Indonesian show the country,
// written in its own language, since those ad pages target Brazil and Indonesia.
const LANG_LABEL: Record<AdLang, string> = {
  en: "EN",
  es: "ES",
  pt: "BRASIL",
  id: "INDONESIA",
};

// Error codes returned by /api/claim-song -> translated message keys
const ERROR_CODES: Record<string, ErrKey> = {
  email: "errEmail",
  send: "errSend",
  server: "errServer",
};

type Props = {
  // Pass in locationDetected from gallery.tsx so location is still captured
  location?: string;
  // "popup": shows once per visitor over the page (the gallery).
  // "inline": always-visible card for a page of its own (/song).
  variant?: "popup" | "inline";
  // Popup only: open right away, even if they've seen it before
  // (used when someone taps the "Get the song" button)
  forceOpen?: boolean;
  onClose?: () => void;
  // Ad pages (/s/<slug>): which ad this is, so the server unlocks its song
  adSlug?: string;
  // The song being offered, shown in the title when known
  songName?: string;
  // Ad pages: the page decides the language (it can also be pt or id),
  // which language buttons to show, and what a tap on one does
  langOverride?: AdLang;
  langOptions?: AdLang[];
  onLangChange?: (l: AdLang) => void;
};

function visitorId(): string | null {
  try {
    return localStorage.getItem("dc_visitor_id");
  } catch {
    return null;
  }
}

export default function WelcomePopup({
  location = "",
  variant = "popup",
  forceOpen = false,
  onClose,
  adSlug,
  songName,
  langOverride,
  langOptions = ["en", "es"],
  onLangChange,
}: Props) {
  const { lang: siteLang, setLang: setSiteLang } = useLang();
  const lang: AdLang = langOverride ?? siteLang;
  const setLang = (l: AdLang) => {
    if (onLangChange) onLangChange(l);
    else if (l === "en" || l === "es") setSiteLang(l);
  };
  const c = COPY[lang];
  const inline = variant === "inline";

  const [open, setOpen] = useState(inline || forceOpen);
  const [email, setEmail] = useState("");
  const [status, setStatus] = useState<"idle" | "loading" | "done">("idle");
  const [errKey, setErrKey] = useState<ErrKey | null>(null);
  const [listenUrl, setListenUrl] = useState<string | null>(null);

  // Popup: show once per visitor, after the gallery's fade-in has settled
  useEffect(() => {
    if (inline) {
      logSignupEvent("shown");
      return;
    }
    if (forceOpen) {
      logSignupEvent("shown");
      trackRedditCustom("Popup Shown");
      return;
    }
    try {
      if (localStorage.getItem(STORAGE_KEY)) return;
      if (localStorage.getItem("dc_subscribed")) return;
    } catch {}
    const t = setTimeout(() => {
      setOpen(true);
      logSignupEvent("shown");
      trackRedditCustom("Popup Shown");
    }, 400);
    return () => clearTimeout(t);
  }, [inline, forceOpen]);

  const close = () => {
    // Closed without giving an email
    if (status !== "done") {
      logSignupEvent("dismissed");
      trackRedditCustom("Popup Dismissed");
    }
    setOpen(false);
    try {
      localStorage.setItem(STORAGE_KEY, "1");
    } catch {}
    onClose?.();
  };

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setErrKey(null);
    setStatus("loading");

    try {
      const res = await fetch("/api/claim-song", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        // lang decides which language the confirmation email is written in
        body: JSON.stringify({
          email,
          location,
          lang,
          source: getSource(),
          visitorId: visitorId(),
          page: window.location.pathname,
          adSlug,
        }),
      });
      const data = await res.json().catch(() => ({}));

      if (!res.ok) {
        setErrKey(ERROR_CODES[data.code] ?? "errServer");
        setStatus("idle");
        return;
      }

      // The email is saved and the song email is on its way
      if (typeof data.listenUrl === "string") setListenUrl(data.listenUrl);
      setStatus("done");
      trackRedditCustom("Email Signup");
      try {
        localStorage.setItem(STORAGE_KEY, "1");
        // Tells the map form this device already signed up, so it skips the email field
        localStorage.setItem("dc_subscribed", "1");
      } catch {}
    } catch {
      setErrKey("errServer");
      setStatus("idle");
    }
  };

  if (!open) return null;

  return (
    <>
      {/* styled-jsx only styles elements written inside this return,
          so the card lives here and only the wrapper changes */}
      <div
        className={inline ? "welcome-inline-wrap" : "welcome-backdrop"}
        onClick={inline ? undefined : close}
      >
        <div
          className={inline ? "welcome-card inline" : "welcome-card"}
          role={inline ? undefined : "dialog"}
          aria-modal={inline ? undefined : true}
          aria-labelledby="welcome-title"
          onClick={(e) => e.stopPropagation()}
        >
          <div className="welcome-lang">
            {langOptions.map((l) => (
              <button
                key={l}
                type="button"
                onClick={() => setLang(l)}
                aria-pressed={lang === l}
                className={lang === l ? "lang-btn active" : "lang-btn"}
              >
                {LANG_LABEL[l]}
              </button>
            ))}
          </div>

          {!inline && (
            <button
              type="button"
              className="welcome-close"
              onClick={close}
              aria-label={c.closeAria}
            >
              ×
            </button>
          )}

          <div className="welcome-ornament" aria-hidden="true">
            <span className="line" />
            <span className="star">✦</span>
            <span className="line" />
          </div>

          {status !== "done" ? (
            <>
              <p className="welcome-kicker">{c.kicker}</p>
              <h2 id="welcome-title" className="hand">
                {songName ? c.titleSong(songName) : c.title}
              </h2>
              <p className="welcome-copy">{c.copy}</p>

              <form onSubmit={submit}>
                <input
                  type="email"
                  inputMode="email"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  placeholder={c.placeholder}
                  aria-label={c.emailAria}
                  autoComplete="email"
                  required
                />
                <button type="submit" disabled={status === "loading"}>
                  {status === "loading" ? "..." : c.submit}
                </button>
              </form>

              {errKey && <p className="welcome-error">{c[errKey]}</p>}

              <p className="welcome-fine">{c.fine}</p>
            </>
          ) : (
            <>
              <h2 id="welcome-title" className="hand">{c.doneTitle}</h2>
              <p className="welcome-copy">
                {c.doneBefore}
                <strong>{email}</strong>
                {c.doneAfter}
              </p>
              {listenUrl && (
                <div className="welcome-listen">
                  <p className="welcome-copy">{c.listenNow}</p>
                  <audio controls autoPlay preload="auto" src={listenUrl} />
                </div>
              )}
              <p className="welcome-fine">{c.doneFine}</p>
              {!inline && (
                <button type="button" className="welcome-done" onClick={close}>
                  {c.close}
                </button>
              )}
            </>
          )}
        </div>
      </div>

      <style jsx>{`
        .welcome-backdrop {
          position: fixed;
          inset: 0;
          z-index: 10001;
          display: flex;
          align-items: center;
          justify-content: center;
          padding: 1.25rem;
          background: rgba(46, 22, 82, 0.5);
          backdrop-filter: blur(5px);
          animation: welcomeFade 0.5s ease;
        }

        .welcome-card {
          position: relative;
          width: 100%;
          max-width: 440px;
          padding: 2.4rem 2rem 1.8rem;
          text-align: center;
          border: 1px solid rgba(219, 164, 60, 0.65);
          border-radius: 4px;
          background: linear-gradient(180deg, #f8f2fd 0%, #ebdffa 100%);
          box-shadow: 0 24px 70px rgba(112, 72, 190, 0.35);
          font-family: "Fraunces", Georgia, serif;
          color: #5e3d92;
        }

        .welcome-listen audio {
          width: 100%;
          margin: 0 0 0.9rem;
        }

        .welcome-inline-wrap {
          width: 100%;
          display: flex;
          justify-content: center;
        }

        .welcome-kicker {
          margin: 0 0 0.5rem;
          color: #c45e22;
          font-size: 0.7rem;
          font-weight: 600;
          letter-spacing: 0.24em;
        }

        .welcome-close {
          position: absolute;
          top: 8px;
          right: 14px;
          border: 0;
          background: none;
          color: #9b7fd4;
          font-size: 1.8rem;
          line-height: 1;
          cursor: pointer;
        }

        .welcome-lang {
          position: absolute;
          top: 12px;
          left: 14px;
          display: flex;
          gap: 4px;
        }

        .lang-btn {
          padding: 2px 8px;
          border: 1px solid rgba(155, 127, 212, 0.7);
          border-radius: 3px;
          background: transparent;
          color: #9b7fd4;
          font-family: inherit;
          font-size: 0.7rem;
          font-weight: 600;
          letter-spacing: 0.1em;
          cursor: pointer;
        }

        .lang-btn.active {
          background: #9b7fd4;
          color: #fdf9ff;
        }

        .welcome-ornament {
          display: flex;
          align-items: center;
          justify-content: center;
          gap: 0.9rem;
          margin-bottom: 1.2rem;
        }

        .line {
          display: block;
          width: 60px;
          height: 1px;
          background: linear-gradient(
            90deg,
            transparent,
            rgba(155, 127, 212, 0.6)
          );
        }

        .line:last-child {
          background: linear-gradient(
            90deg,
            rgba(155, 127, 212, 0.6),
            transparent
          );
        }

        .star {
          color: #c45e22;
          font-size: 1.3rem;
        }

        h2 {
          margin: 0 0 0.7rem;
          font-size: 1.7rem;
          font-weight: 600;
          font-style: italic;
        }

        .welcome-copy {
          margin: 0 0 1.5rem;
          line-height: 1.55;
          font-size: 1.02rem;
        }

        form {
          display: grid;
          gap: 0.75rem;
        }

        input {
          width: 100%;
          padding: 1rem 1.1rem;
          border: 1px solid rgba(155, 127, 212, 0.72);
          border-radius: 3px;
          outline: none;
          background: rgba(255, 255, 255, 0.4);
          color: #5e3d92;
          font-family: inherit;
          font-size: 1.05rem;
          font-style: italic;
          font-weight: 600;
          letter-spacing: 0.04em;
          box-sizing: border-box;
        }

        input::placeholder {
          color: rgba(94, 61, 146, 0.7);
        }

        input:focus {
          border-color: #c45e22;
          background: rgba(255, 255, 255, 0.65);
        }

        form button,
        .welcome-done {
          width: 100%;
          display: block;
          padding: 1rem 1.1rem;
          border: 1px solid #9b7fd4;
          border-radius: 3px;
          background: linear-gradient(135deg, #b292ec, #7e57c9);
          color: #fdf9ff;
          font-family: inherit;
          font-size: 0.95rem;
          font-weight: 600;
          letter-spacing: 0.15em;
          text-decoration: none;
          cursor: pointer;
        }

        .welcome-skip {
          display: block;
          margin: 0.9rem auto 0;
          padding: 0.4rem 0.8rem;
          border: 0;
          background: none;
          color: #9b7fd4;
          font-family: inherit;
          font-size: 0.9rem;
          font-style: italic;
          text-decoration: underline;
          text-underline-offset: 3px;
          cursor: pointer;
        }

        .welcome-done:disabled,
        .welcome-skip:disabled,
        form button:disabled {
          opacity: 0.6;
          cursor: default;
        }

        .welcome-error {
          margin: 0.9rem 0 0;
          color: #c45e22;
          font-style: italic;
        }

        .welcome-fine {
          margin: 1.1rem 0 0;
          font-size: 0.76rem;
          opacity: 0.75;
        }

        @media (max-width: 420px) {
          .welcome-card {
            padding: 2.4rem 1.4rem 1.5rem;
          }

          h2 {
            font-size: 1.45rem;
          }
        }

        @keyframes welcomeFade {
          from {
            opacity: 0;
          }
          to {
            opacity: 1;
          }
        }
      `}</style>
    </>
  );
}