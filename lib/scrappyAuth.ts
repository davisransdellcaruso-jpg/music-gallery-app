// Password lock for the private Scrappy Dave office map (/scrappydave).
// Server-only: import from pages/api only.
//
// Set SCRAPPY_PASSWORD in Vercel (Project → Settings → Environment Variables) and redeploy.
// Changing the password signs out every device that was signed in.
import crypto from "crypto";
import type { NextApiRequest } from "next";

const COOKIE = "scrappy_session";
const DAYS = 60; // stay signed in on a device for 60 days
const secret = () => `${process.env.SCRAPPY_PASSWORD || ""}|${process.env.ROOM_SECRET || ""}`;
const sign = (body: string) => crypto.createHmac("sha256", secret()).update(body).digest("base64url");

const same = (a: string, b: string) => {
  const x = crypto.createHash("sha256").update(a).digest();
  const y = crypto.createHash("sha256").update(b).digest();
  return crypto.timingSafeEqual(new Uint8Array(x), new Uint8Array(y));
};

export function passwordOk(pw: unknown): boolean {
  const real = process.env.SCRAPPY_PASSWORD || "";
  return !!real && typeof pw === "string" && same(pw, real);
}

export function sessionCookie(): string {
  const exp = String(Math.floor(Date.now() / 1000) + DAYS * 86400);
  return `${COOKIE}=${exp}.${sign(exp)}; Path=/; HttpOnly; Secure; SameSite=Lax; Max-Age=${DAYS * 86400}`;
}

export const clearCookie = () => `${COOKIE}=; Path=/; HttpOnly; Secure; SameSite=Lax; Max-Age=0`;

export function signedIn(req: NextApiRequest): boolean {
  if (!process.env.SCRAPPY_PASSWORD) return false;
  const [exp, sig] = (req.cookies[COOKIE] || "").split(".");
  if (!exp || !sig || !same(sig, sign(exp))) return false;
  return Number(exp) > Date.now() / 1000;
}
