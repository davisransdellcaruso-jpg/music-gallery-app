// lib/blastEmail.ts
// Builds the emails written on /mailing-list.
// Used by the page (live preview) and by pages/api/mailing-list.ts (the real thing).

export type BlastKind = "hello" | "release" | "event" | "merch" | "news";

// What fans can tick on their preferences page (Resend calls these topics, and
// hosts the page). Everyone starts with every box ticked. Each kind of email
// below only goes to people who still want that topic.
export type TopicKey = "releases" | "events" | "merch" | "news";
export const TOPICS: Record<TopicKey, { name: string; description: string }> = {
  releases: {
    name: "New Releases · Música nueva",
    description: "New songs and albums. Canciones y álbumes nuevos.",
  },
  merch: {
    name: "Merchandise Drops · Mercancía nueva",
    description: "New merchandise when it comes out. Mercancía nueva cuando sale.",
  },
  events: {
    name: "Events · Eventos",
    description: "Shows, livestreams and gatherings. Conciertos, transmisiones y encuentros.",
  },
  news: {
    name: "News & Updates · Noticias y novedades",
    description: "Stories and what's coming next. Historias y lo que viene.",
  },
};
export const TOPIC_FOR: Record<BlastKind, TopicKey> = {
  hello: "news",
  release: "releases",
  event: "events",
  merch: "merch",
  news: "news",
};

export type Blast = {
  kind: BlastKind;
  subject: string;
  headline: string;
  details: string; // one line under the headline: date, place, price...
  // Blank line = new paragraph. Lines starting with "- " make a list, lines starting
  // with "|" make a table, "# " makes a heading, and {button} on its own line puts
  // the button there instead of at the end.
  message: string;
  messageEs: string; // optional Spanish version, shown under the English one
  buttonLabel: string;
  buttonLabelEs: string; // for a {button} inside the Spanish version
  buttonUrl: string;
  imageUrl: string;
  address: string; // US law requires a mailing address in marketing emails
};

// Resend swaps this for each person's own unsubscribe link
export const UNSUBSCRIBE = "{{{RESEND_UNSUBSCRIBE_URL}}}";

export const STARTERS: Record<BlastKind, Omit<Blast, "address" | "kind">> = {
  // Its button opens each person's own preferences page, so it has no link to fill in
  hello: {
    subject: "Happy New Year!!",
    headline: "Happy New Year!!",
    details: "",
    message: `I'm so excited for this one. I believe 2027 will be the year my music business really begins to grow and reach a new level of sustainability, and it's already starting to move. Here's what has happened since October:

| | October | Now | Growth |
| TikTok followers | 44 | 233 | +429.5% |
| Spotify monthly active listeners | 167 | 694 | +315.6% |
| Substack subscribers | 13 | 34 | +161.5% |
| Apple Music plays (last 4 weeks) | 239 | 512 | +114.2% |
| Spotify followers | 514 | 597 | +16.1% |
| Email list (that's you!) | 171 | 197 | +15.2% |
| YouTube subscribers | 360 | 395 | +9.7% |
| Instagram followers | 2,081 | 2,235 | +7.4% |

I'm rolling out new music every two weeks, starting the year with "Peonies" on January 6. I also have three newer projects in the pipeline that I can't wait to share with you.

Thank you for being a part of this list. I'm truly grateful you're here.

I also want to send you only what you care about. You can choose any of these:

- New Releases
- Merchandise Drops
- Events
- News & Updates
- All of the above

{button}

If you don't change anything, you'll get all of the above.

With love and gratitude,
Davis`,
    messageEs: `# ¡¡Feliz Año Nuevo!!

Este año me emociona muchísimo. Creo que 2027 será el año en que mi negocio musical de verdad empiece a crecer y alcance un nuevo nivel de sostenibilidad, y ya se está empezando a mover. Esto es lo que ha pasado desde octubre:

| | Octubre | Ahora | Aumento |
| Seguidores en TikTok | 44 | 233 | +429.5% |
| Oyentes activos mensuales en Spotify | 167 | 694 | +315.6% |
| Suscriptores en Substack | 13 | 34 | +161.5% |
| Reproducciones en Apple Music (últimas 4 semanas) | 239 | 512 | +114.2% |
| Seguidores en Spotify | 514 | 597 | +16.1% |
| Lista de correo (¡ahí estás tú!) | 171 | 197 | +15.2% |
| Suscriptores en YouTube | 360 | 395 | +9.7% |
| Seguidores en Instagram | 2,081 | 2,235 | +7.4% |

Voy a sacar música nueva cada dos semanas, y empiezo el año con "Peonies" el 6 de enero. También tengo en camino tres proyectos más recientes que me muero de ganas de compartir contigo.

Gracias por ser parte de esta lista. Agradezco de corazón que estés aquí.

Además, quiero enviarte solo lo que te interesa. Puedes elegir cualquiera de estas opciones:

- Música nueva
- Mercancía nueva
- Eventos
- Noticias y novedades
- Todo lo anterior

{button}

Si no cambias nada, recibirás todo lo anterior.

Con amor y gratitud,
Davis`,
    buttonLabel: "Choose what I hear about",
    buttonLabelEs: "Elegir lo que quiero recibir",
    buttonUrl: "",
    imageUrl: "",
  },
  news: {
    subject: "[What's new]",
    headline: "[What's new]",
    details: "",
    message: "[Your update.]",
    messageEs: "",
    buttonLabel: "READ MORE",
    buttonLabelEs: "",
    buttonUrl: "https://daviscaruso.com/story",
    imageUrl: "",
  },
  release: {
    subject: "[Album] is out now",
    headline: "[Album] is here",
    details: "Out now everywhere",
    message:
      "My new album is out today.\n\n[A sentence or two about what it means to you.]\n\nThank you for being here for it.",
    messageEs: "",
    buttonLabel: "LISTEN NOW",
    buttonLabelEs: "",
    buttonUrl: "https://daviscaruso.com/newrelease",
    imageUrl: "",
  },
  merch: {
    subject: "New merch: [item]",
    headline: "[Item] just dropped",
    details: "[Price] · [how many were made]",
    message: "[What it is, and the story behind it.]\n\nYou're hearing about it first.",
    messageEs: "",
    buttonLabel: "SEE IT",
    buttonLabelEs: "",
    buttonUrl: "https://daviscaruso.com",
    imageUrl: "",
  },
  event: {
    subject: "[Event], [date]",
    headline: "Come see me at [place]",
    details: "[Day, date, time] · [venue, city]",
    message: "[What the night will be like, who's playing, tickets or free.]\n\nI'd love to see you there.",
    messageEs: "",
    buttonLabel: "GET THE DETAILS",
    buttonLabelEs: "",
    buttonUrl: "https://daviscaruso.com",
    imageUrl: "",
  },
};

const esc = (s: string) =>
  s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");

const paragraphs = (s: string) =>
  s
    .trim()
    .split(/\n\s*\n/)
    .filter(Boolean);

const BUTTON = "{button}";
const rows = (t: string) =>
  t
    .split("\n")
    .map((l) => l.trim().replace(/^\||\|$/g, "").split("|").map((c) => c.trim()))
    .filter((cells) => !cells.every((c) => /^:?-+:?$/.test(c))); // a pasted |---|---| line

// One blank-line-separated chunk of the message, as email-safe HTML
function block(t: string): string {
  const lines = t.trim().split("\n");
  if (lines.every((l) => l.trim().startsWith("|"))) {
    const [head, ...body] = rows(t);
    const cell = (tag: string, c: string, i: number, style: string) =>
      `<${tag} style="padding:8px 0 8px ${i ? 8 : 0}px;text-align:${i ? "right" : "left"};border-bottom:1px solid #ead9b0;font-size:14px;line-height:1.35;${style}">${esc(c)}</${tag}>`;
    return `<table width="100%" cellpadding="0" cellspacing="0" style="width:100%;border-collapse:collapse;margin:0 0 20px;color:#5f4a86">
<tr>${head.map((c, i) => cell("th", c, i, "font-size:13px;color:#94601c")).join("")}</tr>
${body.map((r) => `<tr>${r.map((c, i) => cell("td", c, i, i === r.length - 1 ? "font-weight:bold" : "")).join("")}</tr>`).join("\n")}
</table>`;
  }
  if (lines.every((l) => /^\s*- /.test(l)))
    return `<ul style="margin:0 0 20px;padding:0 0 0 22px;font-size:16px;line-height:1.7">${lines.map((l) => `<li>${esc(l.replace(/^\s*- /, ""))}</li>`).join("")}</ul>`;
  if (lines.length === 1 && t.startsWith("# "))
    return `<h2 style="font-style:italic;font-size:26px;line-height:1.25;margin:0 0 12px;text-align:center">${esc(t.slice(2))}</h2>`;
  return `<p style="line-height:1.6;margin:0 0 18px;font-size:16px">${esc(t).replace(/\n/g, "<br>")}</p>`;
}

// The same chunk for the plain-text version
function plain(t: string): string {
  if (t.trim().startsWith("|")) {
    const [head, ...body] = rows(t);
    return body.map((r) => `${r[0]}: ${r.slice(1).map((c, i) => `${head[i + 1]} ${c}`).join(", ")}`).join("\n");
  }
  return t.replace(/^# /, "");
}

// What still needs fixing before this can go out (empty = ready)
export function blastProblems(b: Blast): string[] {
  const out: string[] = [];
  if (!b.subject.trim()) out.push("Add a subject.");
  if (!b.headline.trim()) out.push("Add a headline.");
  if (!b.message.trim()) out.push("Add a message.");
  if (b.address.trim().length < 10) out.push("Add your mailing address (a PO box is fine).");
  if (b.kind !== "hello" && !/^https:\/\/\S+$/.test(b.buttonUrl.trim())) out.push("The button link must start with https://");
  if (!b.buttonLabel.trim()) out.push("Add the button's words.");
  if (b.messageEs.includes(BUTTON) && !b.buttonLabelEs.trim()) out.push("Add the button's words in Spanish.");
  if (b.imageUrl.trim() && !/^https:\/\/\S+$/.test(b.imageUrl.trim()))
    out.push("The image address must start with https://");
  const words = [b.subject, b.headline, b.details, b.message, b.messageEs, b.buttonLabel, b.buttonLabelEs].join(" ");
  if (/\[[^\]]+\]/.test(words)) out.push("Fill in the parts still in [brackets].");
  if (/\{\{/.test(words)) out.push("Take out the {{ }} characters.");
  return out;
}

export function buildBlast(b: Blast, unsubscribeUrl = UNSUBSCRIBE): { html: string; text: string } {
  const buttonUrl = b.kind === "hello" ? unsubscribeUrl : b.buttonUrl.trim();
  const en = paragraphs(b.message);
  const es = paragraphs(b.messageEs);
  const button = (label: string) =>
    `<a href="${b.kind === "hello" ? buttonUrl : esc(buttonUrl)}" style="display:block;padding:18px 22px;margin:6px 0 24px;background:#8068a7;color:#fffaf7;text-decoration:none;text-align:center;letter-spacing:0.06em;font-size:16px;font-weight:bold">${esc(label)}</a>`;
  const render = (chunks: string[], label: string) =>
    chunks.map((t) => (t.trim() === BUTTON ? button(label) : block(t))).join("\n");
  const renderText = (chunks: string[], label: string) =>
    chunks.map((t) => (t.trim() === BUTTON ? `${label}: ${buttonUrl}` : plain(t)));
  const placed = [...en, ...es].some((t) => t.trim() === BUTTON);
  const signOff = b.kind !== "hello"; // the hello message signs itself off
  const image = b.imageUrl.trim()
    ? `<img src="${esc(b.imageUrl.trim())}" alt="${esc(b.headline)}" width="416" style="display:block;width:100%;height:auto;margin:0 0 24px;border:0">`
    : "";

  const html = `<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>${esc(b.subject)}</title></head>
<body style="margin:0;padding:20px 12px;background:#f3d7d3">
<div style="font-family:Georgia,serif;max-width:480px;margin:0 auto;padding:32px;box-sizing:border-box;color:#5f4a86;background:#fbf5f0;border:1px solid #d4ad56">
${image}<h1 style="font-style:italic;font-size:26px;line-height:1.25;margin:0 0 8px;text-align:center">${esc(b.headline)}</h1>
${b.details.trim() ? `<p style="margin:0 0 24px;text-align:center;font-size:15px;color:#94601c">${esc(b.details)}</p>` : ""}
${render(en, b.buttonLabel)}
${es.length ? `<div lang="es" style="border-top:1px solid #d4ad56;margin:6px 0 0;padding:20px 0 0">${render(es, b.buttonLabelEs || b.buttonLabel)}</div>` : ""}
${placed ? "" : button(b.buttonLabel)}
${signOff ? `<p style="margin:0;font-style:italic;font-size:16px">— Davis</p>` : ""}
</div>
<div style="font-family:Georgia,serif;max-width:480px;margin:16px auto 0;text-align:center;font-size:12px;line-height:1.6;color:#5f4a86">
You're getting this because you're on Davis Caruso's email list.<br>
<a href="${unsubscribeUrl}" style="color:#5f4a86">Choose what you get, or unsubscribe · Elige qué recibir o date de baja</a><br>
Davis Caruso, ${esc(b.address.trim()).replace(/\s*\n\s*/g, ", ")}
</div>
</body></html>`;

  const text = [
    b.headline,
    b.details,
    ...renderText(en, b.buttonLabel),
    ...renderText(es, b.buttonLabelEs || b.buttonLabel),
    placed ? "" : `${b.buttonLabel}: ${buttonUrl}`,
    signOff ? "— Davis" : "",
    `Choose what you get, or unsubscribe / Elige qué recibir o date de baja: ${unsubscribeUrl}`,
    `Davis Caruso, ${b.address.trim().replace(/\s*\n\s*/g, ", ")}`,
  ]
    .filter((s) => s.trim())
    .join("\n\n");

  return { html, text };
}
