// pages/api/mailing-list.ts
// The buttons on the private /mailing-list page (same key as /signup-stats).
// Nothing here can send to the list: it only makes drafts in Resend, and you
// press Send there.
import type { NextApiRequest, NextApiResponse } from "next";
import { supabaseAdmin } from "../../lib/supabaseAdmin";
import { sendEmail } from "../../lib/sendEmail";
import { CAN_EMAIL, getSegments, getTopics, resend, resendError, syncConfirmed, type Audience } from "../../lib/resendList";
import { blastProblems, buildBlast, TOPIC_FOR, type Blast } from "../../lib/blastEmail";

export const config = { maxDuration: 60 };

const BATCH = 10;
const REPLY_TO = "wavis123@gmail.com";
const TEXT_FIELDS = [
  "subject", "headline", "details", "message", "messageEs",
  "buttonLabel", "buttonLabelEs", "buttonUrl", "imageUrl", "address",
] as const;

function readBlast(input: any): Blast {
  const kind = ["hello", "release", "event", "merch", "news"].includes(input?.kind) ? input.kind : "release";
  const b: any = { kind };
  for (const f of TEXT_FIELDS) b[f] = typeof input?.[f] === "string" ? input[f].slice(0, 10000) : "";
  b.subject = b.subject.replace(/\s+/g, " ").trim();
  return b as Blast;
}

// Adds the next few people who aren't in Resend yet
async function syncBatch(after: string) {
  await getSegments(true);
  const { data: rows, error } = await supabaseAdmin
    .from("mailing_list")
    .select("email")
    .or(CAN_EMAIL)
    .is("unsubscribed_at", null)
    .is("resend_synced_at", null)
    .gt("email", after)
    .order("email")
    .limit(BATCH);
  if (error) throw new Error(`${error.message}. Has supabase/mailing_list_resend.sql been run?`);

  let done = 0;
  const errors: string[] = [];
  for (const row of rows ?? []) {
    try {
      await syncConfirmed(row.email);
      done++;
    } catch (err: any) {
      errors.push(err.message);
    }
  }
  const last = rows?.length === BATCH ? rows[rows.length - 1].email : null;
  return { done, errors, next: last };
}

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  if (req.method !== "POST") {
    res.setHeader("Allow", "POST");
    return res.status(405).json({ error: "Method not allowed" });
  }
  const expected = process.env.STATS_KEY;
  if (!expected || req.body?.key !== expected) return res.status(404).json({ error: "Not found" });
  res.setHeader("Cache-Control", "no-store");

  try {
    const { action } = req.body;
    if (action === "sync") {
      return res.status(200).json(await syncBatch(String(req.body.after ?? "")));
    }

    if (action === "test" || action === "draft") {
      const blast = readBlast(req.body.blast);
      const problems = blastProblems(blast);
      if (problems.length) return res.status(400).json({ error: problems.join(" ") });

      if (action === "test") {
        const { html, text } = buildBlast(blast, "https://daviscaruso.com");
        await sendEmail({ to: REPLY_TO, subject: `[Test] ${blast.subject}`, html, text });
        return res.status(200).json({ ok: true, to: REPLY_TO });
      }

      const audience: Audience = ["spanish", "michigan"].includes(req.body.audience)
        ? req.body.audience
        : "everyone";
      const segment = (await getSegments(true))[audience];
      const topics = await getTopics();
      const made = await resend("POST", "/broadcasts", {
        segment_id: segment,
        topic_id: topics[TOPIC_FOR[blast.kind]], // skips people who unticked this topic
        from: process.env.EMAIL_FROM,
        reply_to: REPLY_TO,
        subject: blast.subject,
        name: `${blast.subject} (${audience})`,
        ...buildBlast(blast),
        // no `send`, so this only ever makes a draft
      });
      if (made.status >= 300) throw resendError("Couldn't make the draft", made);
      return res.status(200).json({ ok: true });
    }
    return res.status(400).json({ error: "Unknown action" });
  } catch (err: any) {
    console.error("mailing-list failed:", err);
    return res.status(500).json({ error: err?.message ?? "Something went wrong." });
  }
}
