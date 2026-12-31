// lib/blastEmail.ts
// Builds the album / merch / event emails written on /mailing-list.
// Used by the page (live preview) and by pages/api/mailing-list.ts (the real thing).

export type BlastKind = "release" | "merch" | "event";

export type Blast = {
  kind: BlastKind;
  subject: string;
  headline: string;
  details: string; // one line under the headline: date, place, price...
  message: string; // blank line = new paragraph
  messageEs: string; // optional Spanish version, shown under the English one
  buttonLabel: string;
  buttonUrl: string;
  imageUrl: string;
  address: string; // US law requires a mailing address in marketing emails
};

// Resend swaps this for each person's own unsubscribe link
export const UNSUBSCRIBE = "{{{RESEND_UNSUBSCRIBE_URL}}}";

export const STARTERS: Record<BlastKind, Omit<Blast, "address" | "kind">> = {
  release: {
    subject: "[Album] is out now",
    headline: "[Album] is here",
    details: "Out now everywhere",
    message:
      "My new album is out today.\n\n[A sentence or two about what it means to you.]\n\nThank you for being here for it.",
    messageEs: "",
    buttonLabel: "LISTEN NOW",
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

// What still needs fixing before this can go out (empty = ready)
export function blastProblems(b: Blast): string[] {
  const out: string[] = [];
  if (!b.subject.trim()) out.push("Add a subject.");
  if (!b.headline.trim()) out.push("Add a headline.");
  if (!b.message.trim()) out.push("Add a message.");
  if (b.address.trim().length < 10) out.push("Add your mailing address (a PO box is fine).");
  if (!/^https:\/\/\S+$/.test(b.buttonUrl.trim())) out.push("The button link must start with https://");
  if (!b.buttonLabel.trim()) out.push("Add the button's words.");
  if (b.imageUrl.trim() && !/^https:\/\/\S+$/.test(b.imageUrl.trim()))
    out.push("The image address must start with https://");
  const words = [b.subject, b.headline, b.details, b.message, b.messageEs, b.buttonLabel].join(" ");
  if (/\[[^\]]+\]/.test(words)) out.push("Fill in the parts still in [brackets].");
  if (/\{\{/.test(words)) out.push("Take out the {{ }} characters.");
  return out;
}

export function buildBlast(b: Blast, unsubscribeUrl = UNSUBSCRIBE): { html: string; text: string } {
  const en = paragraphs(b.message);
  const es = paragraphs(b.messageEs);
  const p = (t: string) =>
    `<p style="line-height:1.6;margin:0 0 18px;font-size:16px">${esc(t).replace(/\n/g, "<br>")}</p>`;
  const image = b.imageUrl.trim()
    ? `<img src="${esc(b.imageUrl.trim())}" alt="${esc(b.headline)}" width="416" style="display:block;width:100%;height:auto;margin:0 0 24px;border:0">`
    : "";

  const html = `<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>${esc(b.subject)}</title></head>
<body style="margin:0;padding:20px 12px;background:#f3d7d3">
<div style="font-family:Georgia,serif;max-width:480px;margin:0 auto;padding:32px;box-sizing:border-box;color:#5f4a86;background:#fbf5f0;border:1px solid #d4ad56">
${image}<h1 style="font-style:italic;font-size:26px;line-height:1.25;margin:0 0 8px;text-align:center">${esc(b.headline)}</h1>
${b.details.trim() ? `<p style="margin:0 0 24px;text-align:center;font-size:15px;color:#94601c">${esc(b.details)}</p>` : ""}
${en.map(p).join("\n")}
${es.length ? `<div lang="es" style="border-top:1px solid #d4ad56;margin:6px 0 0;padding:20px 0 0">${es.map(p).join("\n")}</div>` : ""}
<a href="${esc(b.buttonUrl.trim())}" style="display:block;padding:18px 22px;margin:6px 0 24px;background:#8068a7;color:#fffaf7;text-decoration:none;text-align:center;letter-spacing:0.12em;font-size:16px;font-weight:bold">${esc(b.buttonLabel)}</a>
<p style="margin:0;font-style:italic;font-size:16px">— Davis</p>
</div>
<div style="font-family:Georgia,serif;max-width:480px;margin:16px auto 0;text-align:center;font-size:12px;line-height:1.6;color:#5f4a86">
You're getting this because you're on Davis Caruso's email list.<br>
<a href="${unsubscribeUrl}" style="color:#5f4a86">Unsubscribe · Darse de baja</a><br>
Davis Caruso, ${esc(b.address.trim()).replace(/\s*\n\s*/g, ", ")}
</div>
</body></html>`;

  const text = [
    b.headline,
    b.details,
    ...en,
    ...es,
    `${b.buttonLabel}: ${b.buttonUrl.trim()}`,
    "— Davis",
    `Unsubscribe / Darse de baja: ${unsubscribeUrl}`,
    `Davis Caruso, ${b.address.trim().replace(/\s*\n\s*/g, ", ")}`,
  ]
    .filter((s) => s.trim())
    .join("\n\n");

  return { html, text };
}
