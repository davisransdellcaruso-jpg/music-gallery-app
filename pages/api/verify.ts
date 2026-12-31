// pages/api/verify.ts
import type { NextApiRequest, NextApiResponse } from "next";
import { supabaseAdmin } from "../../lib/supabaseAdmin";
import { SONG_BUCKET, SONGS, songTitle } from "../../lib/songs";
import { recordSignupEvent } from "../../lib/signupEventsServer";
import { isNoTrackRequest } from "../../lib/noTrack";
import { syncConfirmed } from "../../lib/resendList";

const TOKEN_LIFETIME_MS = 7 * 24 * 60 * 60 * 1000;
const DOWNLOAD_LINK_SECONDS = 60 * 60; // each download link works for 1 hour

type Lang = "en" | "es" | "pt" | "id"; // pt / id come from ad pages

const COPY: Record<
  Lang,
  {
    expiredTitle: string;
    expiredH1: string;
    expiredP: string;
    backBtn: string;
    almostH1: string;
    almostP: string;
    welcomeH1: string;
    confirmed: string;
    download: string;
    next: string;
  }
> = {
  en: {
    expiredTitle: "Link expired",
    expiredH1: "This link has expired",
    expiredP: "Head back to the site and request your song again.",
    backBtn: "BACK TO THE SITE",
    almostH1: "Almost there",
    almostP:
      "Your email is confirmed, but the song isn't available right now. Please check back soon.",
    welcomeH1: "Welcome to la famiglia",
    confirmed: "You're in. Here's your unreleased song from Periwinkle:",
    download: "DOWNLOAD YOUR SONG",
    next: "Continue to the listener map",
  },
  es: {
    expiredTitle: "Enlace caducado",
    expiredH1: "Este enlace ha caducado",
    expiredP: "Vuelve al sitio y solicita tu canción de nuevo.",
    backBtn: "VOLVER AL SITIO",
    almostH1: "Casi listo",
    almostP:
      "Tu correo está confirmado, pero la canción no está disponible en este momento. Vuelve a intentarlo pronto.",
    welcomeH1: "Te doy la bienvenida a la famiglia",
    confirmed: "Ya estás dentro. Aquí está tu canción inédita de Periwinkle:",
    download: "DESCARGAR MI CANCIÓN",
    next: "Continuar al mapa de oyentes",
  },
  pt: {
    expiredTitle: "Link expirado",
    expiredH1: "Este link expirou",
    expiredP: "Volte ao site e peça sua música de novo.",
    backBtn: "VOLTAR AO SITE",
    almostH1: "Quase lá",
    almostP:
      "Seu e-mail foi confirmado, mas a música não está disponível agora. Volte em breve.",
    welcomeH1: "Bem-vindo à famiglia",
    confirmed: "Pronto, você está dentro. Aqui está sua música inédita de Periwinkle:",
    download: "BAIXAR MINHA MÚSICA",
    next: "Continuar para o mapa de ouvintes",
  },
  id: {
    expiredTitle: "Tautan kedaluwarsa",
    expiredH1: "Tautan ini sudah kedaluwarsa",
    expiredP: "Kembali ke situs dan minta lagumu lagi.",
    backBtn: "KEMBALI KE SITUS",
    almostH1: "Hampir selesai",
    almostP:
      "Emailmu sudah dikonfirmasi, tapi lagunya belum tersedia sekarang. Coba lagi nanti.",
    welcomeH1: "Selamat datang di la famiglia",
    confirmed: "Kamu sudah bergabung. Ini lagu Periwinkle yang belum dirilis untukmu:",
    download: "UNDUH LAGUKU",
    next: "Lanjut ke peta pendengar",
  },
};

function page(lang: Lang, title: string, body: string, head = "") {
  return `<!doctype html>
<html lang="${lang}"><head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>${title}</title>
<link href="https://fonts.googleapis.com/css2?family=Fraunces:ital,wght@0,600;1,600&display=swap" rel="stylesheet" />
<style>
  @font-face{font-family:"Davis Hand Text";src:url(/fonts/DavisHandText.woff2) format("woff2");font-display:swap;size-adjust:132%}
  body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;padding:20px;box-sizing:border-box;
       background:linear-gradient(180deg,#fbf5f0,#f3d7d3);font-family:"Davis Hand Text","Fraunces",Georgia,serif;font-synthesis:none;color:#715a99;text-align:center}
  .card{max-width:440px;width:100%;padding:40px 32px;border:1px solid rgba(212,173,86,.65);background:rgba(251,245,240,.8)}
  h1{font-style:italic;font-size:1.7rem;margin:0 0 12px}
  p{line-height:1.6;margin:0 0 24px}
  .song{font-style:italic;font-size:1.25rem;margin:0 0 24px}
  a.btn{display:block;padding:16px;border:1px solid #9680b8;background:linear-gradient(135deg,#a08bc0,#8068a7);
        color:#fffaf7;text-decoration:none;letter-spacing:.02em;font-size:.95rem;font-weight:600}
  a.home{color:#9680b8;font-size:.85rem}
</style>${head}</head>
<body><div class="card">${body}</div></body></html>`;
}

// Reddit Pixel for the confirmation page, which doesn't go through the rest of the site.
// The signup token doubles as the conversion ID, so a refresh isn't counted twice.
// (The token is checked to be only letters, numbers and dashes before this runs.)
const REDDIT_PIXEL_ID = "a2_dlt528w43ns9";

function redditConfirmScript(token: string) {
  return `<script>
try{var s=location.search;if(/notrack=1/.test(s))localStorage.dc_no_track=1;if(/notrack=0/.test(s)){delete localStorage.dc_no_track;document.cookie="dc_no_track=;path=/;max-age=0"}if(localStorage.dc_no_track){document.cookie="dc_no_track=1;path=/;max-age=31536000;samesite=lax;secure";window.rdt=function(){}}}catch(e){};!function(w,d){if(!w.rdt){var p=w.rdt=function(){p.sendEvent?p.sendEvent.apply(p,arguments):p.callQueue.push(arguments)};p.callQueue=[];var t=d.createElement("script");t.src="https://www.redditstatic.com/ads/pixel.js",t.async=!0;var s=d.getElementsByTagName("script")[0];s.parentNode.insertBefore(t,s)}}(window,document);
rdt("init","${REDDIT_PIXEL_ID}");
rdt("track","PageVisit");
rdt("track","Custom",{customEventName:"Email Confirmed",conversionId:"confirm-${token}"});
</script>`;
}

export default async function handler(
  req: NextApiRequest,
  res: NextApiResponse
) {
  const token = String(req.query.token || "");
  // Only ever "es" or "en" (safe to put into the page and links below)
  const lang: Lang = (["es", "pt", "id"] as const).find((l) => l === req.query.lang) ?? "en";
  const c = COPY[lang];

  res.setHeader("Content-Type", "text/html; charset=utf-8");
  res.setHeader("Cache-Control", "no-store");

  const invalid = () =>
    res.status(400).send(
      page(
        lang,
        c.expiredTitle,
        `<h1>${c.expiredH1}</h1>
         <p>${c.expiredP}</p>
         <a class="btn" href="/">${c.backBtn}</a>`
      )
    );

  if (!/^[0-9a-f-]{36}$/i.test(token)) return invalid();

  const { data: row } = await supabaseAdmin
    .from("mailing_list")
    .select("email, token_sent_at, song_index, verified")
    .eq("verify_token", token)
    .maybeSingle();

  if (
    !row ||
    !row.token_sent_at ||
    Date.now() - new Date(row.token_sent_at).getTime() > TOKEN_LIFETIME_MS
  ) {
    return invalid();
  }

  await supabaseAdmin
    .from("mailing_list")
    .update({ verified: true, verified_at: new Date().toISOString() })
    .eq("verify_token", token);

  // Count each address once, the first time it's confirmed
  if (!row.verified && !isNoTrackRequest(req)) {
    await recordSignupEvent({
      event: "confirmed",
      source: req.query.src,
      country: (req.headers["x-vercel-ip-country"] as string) || null,
      page: "/api/verify",
    });
  }

  // Add them to Resend, where the album / merch / event emails go out from.
  // It never holds up the song for long: if Resend is slow or down, they show as
  // "Waiting to sync" on /mailing-list instead.
  await Promise.race([
    syncConfirmed(row.email, lang).catch((err) => console.error("Resend sync failed:", err)),
    new Promise((done) => setTimeout(done, 4000)),
  ]);

  const file = SONGS[(row.song_index ?? 0) % SONGS.length];

  // A fresh, temporary download link made on the spot. The bucket can stay private.
  const { data: signed, error: signError } = await supabaseAdmin.storage
    .from(SONG_BUCKET)
    .createSignedUrl(file, DOWNLOAD_LINK_SECONDS, { download: true });

  if (signError || !signed?.signedUrl) {
    console.error(signError);
    return res.status(500).send(
      page(
        lang,
        c.almostH1,
        `<h1>${c.almostH1}</h1>
         <p>${c.almostP}</p>`
      )
    );
  }

  // A second link without the download flag, so the song plays right here
  const { data: stream } = await supabaseAdmin.storage
    .from(SONG_BUCKET)
    .createSignedUrl(file, DOWNLOAD_LINK_SECONDS);
  const player = stream?.signedUrl
    ? `<audio controls autoplay preload="auto" src="${stream.signedUrl}" style="width:100%;margin:0 0 20px"></audio>`
    : "";

  // After the download, the next step is the listener map (which leads on to /story)
  return res.status(200).send(
    page(
      lang,
      c.welcomeH1,
      `<h1>${c.welcomeH1}</h1>
       <p>${c.confirmed}</p>
       <p class="song">${songTitle(file)}</p>
       ${player}
       <a class="btn" href="${signed.signedUrl}">${c.download}</a>
       <p style="margin:24px 0 0"><a class="home" href="/welcome-map?lang=${lang}">${c.next}</a></p>`,
      redditConfirmScript(token)
    )
  );
}