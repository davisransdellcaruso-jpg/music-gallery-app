// Private: daviscaruso.com/mailing-list?key=YOUR_STATS_KEY  (same key as /signup-stats)
// See who's on the email list, sync it to Resend, and write album / merch / event
// emails. This page can't send to the list. It makes a draft; you send it in Resend.
import type { GetServerSideProps } from "next";
import Head from "next/head";
import { useEffect, useMemo, useState } from "react";
import { supabaseAdmin } from "../lib/supabaseAdmin";
import { CAN_EMAIL } from "../lib/resendList";
import { blastProblems, buildBlast, STARTERS, TOPIC_FOR, TOPICS, type Blast, type BlastKind } from "../lib/blastEmail";

type Props = {
  statsKey: string;
  ready: number;
  waiting: number;
  unconfirmed: number;
  unsubscribed: number;
  needsSql: boolean;
};

export const getServerSideProps: GetServerSideProps<Props> = async ({ query, res }) => {
  const expected = process.env.STATS_KEY;
  if (!expected || query.key !== expected) return { notFound: true };
  res.setHeader("Cache-Control", "no-store, max-age=0");
  res.setHeader("X-Robots-Tag", "noindex");

  const list = () =>
    supabaseAdmin.from("mailing_list").select("email", { count: "exact", head: true });
  const [ready, waiting, unconfirmed, unsubscribed] = await Promise.all([
    list().or(CAN_EMAIL).is("unsubscribed_at", null).not("resend_synced_at", "is", null),
    list().or(CAN_EMAIL).is("unsubscribed_at", null).is("resend_synced_at", null),
    list().not("verified", "is", true).is("imported_at", null),
    list().not("unsubscribed_at", "is", null),
  ]);
  return {
    props: {
      statsKey: String(query.key),
      ready: ready.count ?? 0,
      waiting: waiting.count ?? 0,
      unconfirmed: unconfirmed.count ?? 0,
      unsubscribed: unsubscribed.count ?? 0,
      needsSql: Boolean(ready.error),
    },
  };
};

const KINDS: { id: BlastKind; label: string }[] = [
  { id: "hello", label: "Hello + preferences" },
  { id: "release", label: "New release" },
  { id: "event", label: "Event" },
  { id: "merch", label: "Merchandise drop" },
  { id: "news", label: "News & updates" },
];

const ADDRESS_KEY = "dc_mail_address";

export default function MailingList({
  statsKey, ready, waiting, unconfirmed, unsubscribed, needsSql,
}: Props) {
  const [blast, setBlast] = useState<Blast>({ kind: "hello", address: "", ...STARTERS.hello });
  const [audience, setAudience] = useState("everyone");
  const [busy, setBusy] = useState("");
  const [note, setNote] = useState("");
  const [syncNote, setSyncNote] = useState("");

  useEffect(() => {
    try {
      const saved = localStorage.getItem(ADDRESS_KEY);
      if (saved) setBlast((b) => ({ ...b, address: saved }));
    } catch {}
  }, []);

  const set = (field: keyof Blast) => (e: { target: { value: string } }) => {
    const value = e.target.value;
    setBlast((b) => ({ ...b, [field]: value }));
    setNote("");
    if (field === "address") {
      try {
        localStorage.setItem(ADDRESS_KEY, value);
      } catch {}
    }
  };

  const problems = blastProblems(blast);
  const preview = useMemo(() => buildBlast(blast, "#").html, [blast]);

  async function call(body: object) {
    const r = await fetch("/api/mailing-list", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ key: statsKey, ...body }),
    });
    const j = await r.json().catch(() => ({}));
    if (!r.ok) throw new Error(j.error || "Something went wrong.");
    return j;
  }

  async function sync() {
    setBusy("sync");
    let done = 0;
    const errors: string[] = [];
    try {
      let after: string | null = "";
      while (after !== null) {
        const j = await call({ action: "sync", after });
        done += j.done;
        errors.push(...j.errors);
        after = j.next;
        setSyncNote(`${done} synced so far…`);
      }
      setSyncNote(
        errors.length
          ? `${done} synced, ${errors.length} didn't go through. First problem: ${errors[0]}`
          : `Done: ${done} synced. Refresh to update the numbers.`
      );
    } catch (err: any) {
      setSyncNote(err.message);
    }
    setBusy("");
  }

  async function submit(action: "test" | "draft") {
    setBusy(action);
    setNote("");
    try {
      const j = await call({ action, blast, audience });
      setNote(
        action === "test"
          ? `Test sent to ${j.to}.`
          : "Draft made. Open Broadcasts in Resend to look it over and send or schedule it."
      );
    } catch (err: any) {
      setNote(err.message);
    }
    setBusy("");
  }

  return (
    <>
      <Head>
        <title>Mailing list</title>
        <meta name="robots" content="noindex" />
        <meta name="referrer" content="no-referrer" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
      </Head>
      <main className="wrap">
        <h1>Mailing list</h1>
        {needsSql && (
          <p className="warn">
            Run supabase/mailing_list_resend.sql in Supabase first, then refresh this page.
          </p>
        )}
        <dl className="counts">
          <div><dt>Ready to email</dt><dd>{ready}</dd></div>
          <div><dt>Waiting to sync</dt><dd>{waiting}</dd></div>
          <div><dt>Never confirmed</dt><dd>{unconfirmed}</dd></div>
          <div><dt>Unsubscribed</dt><dd>{unsubscribed}</dd></div>
        </dl>
        <div className="row">
          <button onClick={sync} disabled={Boolean(busy) || needsSql}>
            {busy === "sync" ? "Syncing…" : "Sync to Resend"}
          </button>
          <span role="status">{syncNote || "New people sync by themselves. Use this once now, or if some are waiting."}</span>
        </div>

        <h2>Write an email</h2>
        <div className="cols">
          <div>
            <div className="row kinds" role="group" aria-label="Kind of email">
              {KINDS.map((k) => (
                <button
                  key={k.id}
                  aria-pressed={blast.kind === k.id}
                  className={blast.kind === k.id ? "on" : "off"}
                  onClick={() => {
                    if (k.id === blast.kind) return;
                    const start = STARTERS[blast.kind];
                    const edited = (Object.keys(start) as (keyof typeof start)[]).some((f) => blast[f] !== start[f]);
                    if (edited && !window.confirm("Start over with this template? What you've written will be cleared.")) return;
                    setBlast((b) => ({ kind: k.id, address: b.address, ...STARTERS[k.id] }));
                    setNote("");
                  }}
                >
                  {k.label}
                </button>
              ))}
            </div>
            <label>Send to
              <select value={audience} onChange={(e) => setAudience(e.target.value)}>
                <option value="everyone">Everyone</option>
                <option value="spanish">People who signed up in Spanish</option>
                <option value="michigan">People in Michigan</option>
              </select>
            </label>
            <p className="hint">Skips anyone who turned off “{TOPICS[TOPIC_FOR[blast.kind]].name.split(" · ")[0]}”.</p>
            <label>Subject<input value={blast.subject} onChange={set("subject")} /></label>
            <label>Headline<input value={blast.headline} onChange={set("headline")} /></label>
            <label>Line under the headline<input value={blast.details} onChange={set("details")} /></label>
            <p className="hint">In the message, {"{button}"} on its own line is where the button goes. Lines starting with - make a list, and lines starting with | make a table.</p>
            <label>Message<textarea rows={8} value={blast.message} onChange={set("message")} /></label>
            <label>Message in Spanish (optional)<textarea rows={5} value={blast.messageEs} onChange={set("messageEs")} /></label>
            <label>Button words<input value={blast.buttonLabel} onChange={set("buttonLabel")} /></label>
            {blast.messageEs.includes("{button}") && (
              <label>Button words in Spanish<input value={blast.buttonLabelEs} onChange={set("buttonLabelEs")} /></label>
            )}
            {blast.kind === "hello" ? (
              <p className="hint">The button opens each person&apos;s own page of checkboxes. In a test, it just opens your site.</p>
            ) : (
              <label>Button link<input type="url" value={blast.buttonUrl} onChange={set("buttonUrl")} /></label>
            )}
            <label>Image address (optional)<input type="url" placeholder="https://" value={blast.imageUrl} onChange={set("imageUrl")} /></label>
            <label>Your mailing address (required by law, a PO box is fine)
              <input value={blast.address} onChange={set("address")} />
            </label>
            {problems.length > 0 && (
              <ul className="todo">{problems.map((p) => <li key={p}>{p}</li>)}</ul>
            )}
            <div className="row">
              <button className="off" onClick={() => submit("test")} disabled={Boolean(busy) || problems.length > 0}>
                {busy === "test" ? "Sending…" : "Send me a test"}
              </button>
              <button onClick={() => submit("draft")} disabled={Boolean(busy) || needsSql || problems.length > 0}>
                {busy === "draft" ? "Making…" : "Make draft in Resend"}
              </button>
            </div>
            <p role="status">{note}</p>
          </div>
          <iframe title="Email preview" srcDoc={preview} sandbox="" />
        </div>
      </main>
      <style jsx global>{`
        html, body { background: #f7efe9 !important; }
      `}</style>
      <style jsx>{`
        .wrap { min-height: 100vh; box-sizing: border-box; padding: 32px 20px 60px; max-width: 1060px; margin: 0 auto; color: #4b3a6e; font-family: system-ui, sans-serif; }
        h1 { font-size: 1.8rem; margin: 0 0 20px; }
        h2 { font-size: 1.3rem; margin: 40px 0 16px; }
        .warn { padding: 12px 14px; background: #fdebd2; border: 1px solid #b8862e; }
        .counts { display: grid; grid-template-columns: repeat(auto-fit, minmax(140px, 1fr)); gap: 12px; margin: 0 0 16px; }
        .counts div { padding: 14px; background: #fbf5f0; border: 1px solid #d4ad56; }
        dt { font-size: 0.85rem; }
        dd { margin: 4px 0 0; font-size: 1.7rem; font-weight: 600; }
        .row { display: flex; flex-wrap: wrap; align-items: center; gap: 10px; margin: 0 0 14px; font-size: 0.9rem; }
        .cols { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); gap: 28px; }
        label { display: block; margin: 0 0 14px; font-size: 0.9rem; font-weight: 600; }
        input, textarea, select { display: block; width: 100%; box-sizing: border-box; margin-top: 5px; padding: 10px; font: inherit; font-size: 16px; font-weight: 400; color: #2f2447; background: #fff; border: 1px solid #9680b8; }
        button { padding: 11px 16px; font: inherit; font-weight: 600; color: #fff; background: #6d5596; border: 1px solid #6d5596; cursor: pointer; }
        button.off { color: #4b3a6e; background: #fff; }
        button:disabled { opacity: 0.5; cursor: default; }
        .hint { margin: 0 0 14px; font-size: 0.9rem; }
        .todo { margin: 0 0 14px; padding-left: 20px; font-size: 0.9rem; color: #8a3d12; }
        iframe { width: 100%; height: 760px; border: 1px solid #d4ad56; background: #f3d7d3; position: sticky; top: 16px; }
        @media (max-width: 760px) { .cols { grid-template-columns: minmax(0, 1fr); } iframe { position: static; } }
      `}</style>
    </>
  );
}
