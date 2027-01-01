// lib/resendList.ts  (server only: import from pages/api/)
//
// Keeps Resend's contact list in step with the Supabase `mailing_list` table.
// Supabase is the master list. Resend sends the blasts and handles unsubscribes.
//
// - Someone confirms their email   -> syncConfirmed() adds them to Resend (pages/api/verify.ts)
// - Someone unsubscribes in Resend -> pages/api/resend-webhook.ts marks them in Supabase
// - Everyone confirmed before this -> the Sync button on /mailing-list
//
// Needs RESEND_API_KEY with "Full access" (a "Sending access" key can't manage contacts).
import { supabaseAdmin } from "./supabaseAdmin";
import { TOPICS, type TopicKey } from "./blastEmail";

const API = "https://api.resend.com";

export type Audience = "everyone" | "spanish" | "michigan";

// Resend calls these segments. The free plan allows three. New Resend accounts
// may come with one called "General"; if it's there, it's used for everyone.
const SEGMENT_NAMES: Record<Audience, string[]> = {
  everyone: ["Everyone", "General"],
  spanish: ["Spanish"],
  michigan: ["Michigan"],
};

const sleep = (ms: number) => new Promise((r) => setTimeout(r, ms));

export async function resend(
  method: "GET" | "POST" | "PATCH",
  path: string,
  body?: unknown
): Promise<{ status: number; data: any }> {
  for (let attempt = 0; ; attempt++) {
    const res = await fetch(API + path, {
      method,
      headers: {
        Authorization: `Bearer ${process.env.RESEND_API_KEY}`,
        "Content-Type": "application/json",
      },
      body: body === undefined ? undefined : JSON.stringify(body),
      signal: AbortSignal.timeout(6000),
    });
    // Too many requests: wait a moment and try again
    if (res.status === 429 && attempt < 3) {
      await sleep(1000);
      continue;
    }
    return { status: res.status, data: await res.json().catch(() => null) };
  }
}

export function resendError(what: string, r: { status: number; data: any }): Error {
  if (r.status === 401 || r.status === 403) {
    return new Error(
      `${what}: Resend refused the API key (${r.data?.message ?? r.status}). RESEND_API_KEY needs "Full access".`
    );
  }
  return new Error(`${what}: Resend answered ${r.status} ${r.data?.message ?? ""}`.trim());
}

type SegmentIds = Partial<Record<Audience, string>>;
let cachedSegments: SegmentIds | null = null;

// Finds the segments by name. With `create`, makes the missing ones.
export async function getSegments(create = false): Promise<SegmentIds> {
  const keys = Object.keys(SEGMENT_NAMES) as Audience[];
  if (cachedSegments && keys.every((k) => cachedSegments![k])) return cachedSegments;

  const list = await resend("GET", "/segments");
  if (list.status !== 200) throw resendError("Couldn't read segments", list);
  const existing: { id: string; name: string }[] = list.data?.data ?? [];

  const ids: SegmentIds = {};
  for (const key of keys) {
    for (const name of SEGMENT_NAMES[key]) {
      ids[key] ??= existing.find((s) => s.name.toLowerCase() === name.toLowerCase())?.id;
    }
    if (!ids[key] && create) {
      const made = await resend("POST", "/segments", { name: SEGMENT_NAMES[key][0] });
      if (made.status >= 300 || !made.data?.id) {
        throw resendError(`Couldn't create the "${SEGMENT_NAMES[key][0]}" segment`, made);
      }
      ids[key] = made.data.id;
    }
  }
  cachedSegments = ids;
  return ids;
}

// The preference checkboxes, made in Resend the first time they're needed.
// Found by the English half of their name, so the Spanish half can be reworded there.
export async function getTopics(): Promise<Record<TopicKey, string>> {
  const english = (name: string) => name.split("·")[0].trim().toLowerCase();
  const list = await resend("GET", "/topics?limit=100");
  if (list.status !== 200) throw resendError("Couldn't read topics", list);
  const existing: { id: string; name: string }[] = list.data?.data ?? [];

  const ids = {} as Record<TopicKey, string>;
  for (const key of Object.keys(TOPICS) as TopicKey[]) {
    const { name, description } = TOPICS[key];
    let id = existing.find((t) => english(t.name) === english(name))?.id;
    if (!id) {
      const made = await resend("POST", "/topics", {
        name,
        description,
        default_subscription: "opt_in", // ticked until someone unticks it
        visibility: "public", // shown on everyone's preferences page
      });
      if (made.status >= 300 || !made.data?.id) throw resendError(`Couldn't create the "${name}" topic`, made);
      id = made.data.id as string;
    }
    ids[key] = id;
  }
  return ids;
}

// Locations look like "Ann Arbor, MI, United States". The country matters:
// "Milan, MI, Italy" isn't Michigan.
export function isMichigan(location: string | null | undefined): boolean {
  return /(^|,)\s*(MI|Michigan)\s*,\s*(US|USA|United States)\b/i.test(location ?? "");
}

export function audiencesFor(lang: string | null, location: string | null): Audience[] {
  const list: Audience[] = ["everyone"];
  if (lang === "es") list.push("spanish");
  if (isMichigan(location)) list.push("michigan");
  return list;
}

// Adds one person to Resend. Never re-subscribes someone who opted out unless
// `resubscribe` says they signed up again afterwards.
async function addContact(
  email: string,
  audiences: Audience[],
  resubscribe: boolean,
  name: { first_name?: string; last_name?: string }
): Promise<"added" | "opted-out"> {
  const segments = await getSegments();
  if (!segments.everyone) {
    throw new Error("The Resend segments don't exist yet. Press Sync on /mailing-list once.");
  }
  const ids = audiences.map((a) => segments[a]).filter((id): id is string => Boolean(id));
  const path = `/contacts/${encodeURIComponent(email)}`;

  const found = await resend("GET", path);
  if (found.status === 404) {
    const made = await resend("POST", "/contacts", {
      email,
      ...name,
      unsubscribed: false,
      segments: ids.map((id) => ({ id })),
    });
    if (made.status >= 300) throw resendError(`Couldn't add ${email}`, made);
    return "added";
  }
  if (found.status !== 200) throw resendError(`Couldn't look up ${email}`, found);

  if (found.data?.unsubscribed) {
    if (!resubscribe) return "opted-out";
    const back = await resend("PATCH", path, { unsubscribed: false });
    if (back.status >= 300) throw resendError(`Couldn't re-subscribe ${email}`, back);
  }
  for (const id of ids) {
    const r = await resend("POST", `${path}/segments/${id}`);
    if (r.status >= 300) throw resendError(`Couldn't put ${email} in a segment`, r);
  }
  return "added";
}

// Who may be emailed: confirmed on the site, or added by Davis
export const CAN_EMAIL = "verified.is.true,imported_at.not.is.null";

// Sends one such person from Supabase to Resend. Throws if it can't.
export async function syncConfirmed(email: string, lang?: string): Promise<void> {
  const { data: row, error } = await supabaseAdmin
    .from("mailing_list")
    .select("first_name, last_name, lang, location, verified, imported_at, token_sent_at, unsubscribed_at, resend_synced_at")
    .eq("email", email)
    .maybeSingle();
  if (error) throw new Error(`mailing_list: ${error.message}`);
  // Only people who confirmed on the site, or who Davis added from his own list
  if (!row || (!row.verified && !row.imported_at)) return;

  // Signing up again after unsubscribing counts as coming back. Re-opening an
  // old confirmation link doesn't.
  const cameBack = Boolean(
    row.unsubscribed_at &&
      row.token_sent_at &&
      new Date(row.token_sent_at) > new Date(row.unsubscribed_at)
  );
  if (row.unsubscribed_at && !cameBack) return;

  const newLang = lang || row.lang || null;
  if (row.resend_synced_at && !cameBack && newLang === row.lang) return;

  const result = await addContact(email, audiencesFor(newLang, row.location), cameBack, {
    first_name: row.first_name ?? undefined,
    last_name: row.last_name ?? undefined,
  });
  const now = new Date().toISOString();
  const { error: saveError } = await supabaseAdmin
    .from("mailing_list")
    .update({
      lang: newLang,
      resend_synced_at: now,
      unsubscribed_at: result === "opted-out" ? now : null,
    })
    .eq("email", email);
  if (saveError) throw new Error(`mailing_list: ${saveError.message}`);
}
