// pages/api/resend-webhook.ts
// Resend calls this when someone unsubscribes, comes back, or marks an email as
// spam, so the Supabase `mailing_list` always agrees with Resend.
//
// Setup: Resend -> Webhooks -> Add. Address: https://daviscaruso.com/api/resend-webhook
// Events: contact.updated and email.complained. Put the signing secret in Vercel
// as RESEND_WEBHOOK_SECRET.
import type { NextApiRequest, NextApiResponse } from "next";
import { createHmac, timingSafeEqual } from "crypto";
import { supabaseAdmin } from "../../lib/supabaseAdmin";
import { resend, resendError } from "../../lib/resendList";

// The signature covers the exact bytes sent, so read the body ourselves
export const config = { api: { bodyParser: false } };

const MAX_AGE_SECONDS = 5 * 60;

async function rawBody(req: NextApiRequest): Promise<string> {
  const chunks: Buffer[] = [];
  for await (const chunk of req) chunks.push(Buffer.from(chunk));
  return Buffer.concat(chunks as unknown as Uint8Array[]).toString("utf8");
}

function signatureOk(
  body: string,
  headers: { id?: string; timestamp?: string; signature?: string },
  secret: string,
  nowSeconds = Date.now() / 1000
): boolean {
  const { id, timestamp, signature } = headers;
  if (!id || !timestamp || !signature) return false;
  const sentAt = Number(timestamp);
  if (!Number.isFinite(sentAt) || Math.abs(nowSeconds - sentAt) > MAX_AGE_SECONDS) return false;
  const key = Uint8Array.from(Buffer.from(secret.replace(/^whsec_/, ""), "base64"));
  const expected = createHmac("sha256", key)
    .update(`${id}.${timestamp}.${body}`)
    .digest("base64");
  // The header can hold several signatures: "v1,abc v1,def"
  return signature.split(" ").some((part) => {
    const [version, value] = part.split(",");
    if (version !== "v1" || !value || value.length !== expected.length) return false;
    const enc = new TextEncoder();
    return timingSafeEqual(enc.encode(value), enc.encode(expected));
  });
}

async function applyStatus(rawEmail: string, unsubscribed: boolean, when: string) {
  const email = rawEmail.trim().toLowerCase();
  const { data: row, error } = await supabaseAdmin
    .from("mailing_list")
    .select("token_sent_at, unsubscribed_at")
    .eq("email", email)
    .maybeSingle();
  if (error) throw new Error(error.message);
  if (!row) return;

  const at = new Date(when);
  let value: string | null;
  if (unsubscribed) {
    if (row.unsubscribed_at) return; // already marked
    // A late notice about an opt-out from before they signed up again
    if (row.token_sent_at && new Date(row.token_sent_at) > at) return;
    value = at.toISOString();
  } else {
    if (!row.unsubscribed_at || new Date(row.unsubscribed_at) > at) return;
    value = null;
  }
  const { error: saveError } = await supabaseAdmin
    .from("mailing_list")
    .update({ unsubscribed_at: value })
    .eq("email", email);
  if (saveError) throw new Error(saveError.message);
}

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  if (req.method !== "POST") {
    res.setHeader("Allow", "POST");
    return res.status(405).json({ error: "Method not allowed" });
  }
  const secret = process.env.RESEND_WEBHOOK_SECRET;
  if (!secret) return res.status(500).json({ error: "RESEND_WEBHOOK_SECRET is not set" });

  const body = await rawBody(req);
  const header = (name: string) => {
    const v = req.headers[name];
    return Array.isArray(v) ? v[0] : v;
  };
  const ok = signatureOk(
    body,
    {
      id: header("svix-id"),
      timestamp: header("svix-timestamp"),
      signature: header("svix-signature"),
    },
    secret
  );
  if (!ok) return res.status(400).json({ error: "Bad signature" });

  try {
    const event = JSON.parse(body);
    const data = event.data ?? {};

    if (event.type === "contact.updated" && data.email && typeof data.unsubscribed === "boolean") {
      await applyStatus(data.email, data.unsubscribed, data.updated_at ?? event.created_at);
    }

    // "Mark as spam" means no more emails from us, everywhere
    if (event.type === "email.complained") {
      for (const to of ([] as string[]).concat(data.to ?? [])) {
        const r = await resend("PATCH", `/contacts/${encodeURIComponent(to)}`, { unsubscribed: true });
        if (r.status >= 300 && r.status !== 404) throw resendError("Couldn't unsubscribe", r);
        await applyStatus(to, true, event.created_at);
      }
    }
  } catch (err) {
    // A 500 makes Resend try again later
    console.error("resend-webhook failed:", err);
    return res.status(500).json({ error: "Failed" });
  }
  return res.status(200).json({ ok: true });
}
