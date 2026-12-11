// The one device allowed to edit Scrappy Dave office details and past visits.
// The first signed-in device to claim it gets a long-lived secret cookie; only its hash is
// stored (table scrappy_editor, see supabase/scrappy_editor.sql). Server-only.
import crypto from "crypto";
import type { NextApiRequest } from "next";
import { roomDb } from "./room";

const COOKIE = "scrappy_editor";
const YEARS = 5;
const hash = (t: string) => crypto.createHash("sha256").update(t).digest("hex");

export type EditorState = { setup: boolean; claimed: boolean; editor: boolean };

export async function editorState(req: NextApiRequest): Promise<EditorState> {
  const { data, error } = await roomDb.from("scrappy_editor").select("token_hash").eq("id", 1).maybeSingle();
  if (error) return { setup: false, claimed: false, editor: false }; // table not created yet
  if (!data) return { setup: true, claimed: false, editor: false };
  const mine = req.cookies[COOKIE];
  const a = Buffer.from(hash(mine || "x"));
  const b = Buffer.from(data.token_hash);
  const editor = !!mine && a.length === b.length && crypto.timingSafeEqual(new Uint8Array(a), new Uint8Array(b));
  return { setup: true, claimed: true, editor };
}

export const isEditor = async (req: NextApiRequest) => (await editorState(req)).editor;

// Claim editing for this device. Only works while nobody has claimed it yet.
export async function claimEditor(): Promise<{ cookie: string } | { error: string }> {
  const token = crypto.randomBytes(32).toString("base64url");
  const { error } = await roomDb.from("scrappy_editor").insert({ id: 1, token_hash: hash(token) });
  if (error) {
    return { error: error.code === "23505" ? "Editing is already locked to another device." : "Run scrappy_editor.sql in Supabase first." };
  }
  const age = YEARS * 365 * 86400;
  return { cookie: `${COOKIE}=${token}; Path=/; HttpOnly; Secure; SameSite=Lax; Max-Age=${age}` };
}
