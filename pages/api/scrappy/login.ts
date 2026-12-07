// /api/scrappy/login
//   GET    → { signedIn }
//   POST   { password } → sets the session cookie
//   DELETE → signs this device out
import type { NextApiRequest, NextApiResponse } from "next";
import { parseBody } from "../../../lib/room";
import { clearCookie, passwordOk, sessionCookie, signedIn } from "../../../lib/scrappyAuth";

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  res.setHeader("Cache-Control", "no-store");
  if (req.method === "GET") return res.json({ signedIn: signedIn(req) });
  if (req.method === "DELETE") {
    res.setHeader("Set-Cookie", clearCookie());
    return res.json({ ok: true });
  }
  if (req.method === "POST") {
    if (!process.env.SCRAPPY_PASSWORD) return res.status(503).json({ error: "SCRAPPY_PASSWORD isn't set yet." });
    if (!passwordOk(parseBody(req).password)) {
      await new Promise((r) => setTimeout(r, 800)); // slow down guessing
      return res.status(401).json({ error: "Wrong password." });
    }
    res.setHeader("Set-Cookie", sessionCookie());
    return res.json({ ok: true });
  }
  res.setHeader("Allow", "GET, POST, DELETE");
  return res.status(405).end();
}
