// /api/scrappy/editor: which device may edit office details and past visits.
//   GET  → { setup, claimed, editor }
//   POST → claim editing for this device (only if no device has claimed it)
import type { NextApiRequest, NextApiResponse } from "next";
import { signedIn } from "../../../lib/scrappyAuth";
import { claimEditor, editorState } from "../../../lib/scrappyEditor";

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  res.setHeader("Cache-Control", "no-store");
  if (!signedIn(req)) return res.status(401).json({ error: "signin" });
  if (req.method === "GET") return res.json(await editorState(req));
  if (req.method === "POST") {
    const r = await claimEditor();
    if ("error" in r) return res.status(409).json({ error: r.error });
    res.setHeader("Set-Cookie", r.cookie);
    return res.json({ setup: true, claimed: true, editor: true });
  }
  res.setHeader("Allow", "GET, POST");
  return res.status(405).end();
}
