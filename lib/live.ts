// Shared bits for /live and the gallery's LIVE NOW banner (safe to use in components).

export type LiveState = {
  is_live: boolean;
  title?: string | null;
  youtube_url?: string | null;
  substack_url?: string | null;
  next_show_at?: string | null;
  next_show_note?: string | null;
  started_at?: string | null;
};

// Where each platform's live lives. TikTok and Instagram open the live if one is on,
// otherwise the profile. YouTube and Substack use the links set for each show, if any.
export const LIVE_LINKS = {
  tiktok: "https://www.tiktok.com/@daviscaruso_/live",
  instagram: "https://www.instagram.com/daviscaruso_/live/",
  youtube: "https://www.youtube.com/@daviscaruso/live",
  substack: "https://substack.com/@daviscaruso",
};

// Pulls the video ID out of any YouTube link: watch?v=, youtu.be/, /live/, /embed/.
export function youtubeId(url?: string | null): string | null {
  if (!url) return null;
  try {
    const u = new URL(url);
    if (u.hostname.includes("youtu.be")) return u.pathname.slice(1).split("/")[0] || null;
    if (!u.hostname.includes("youtube.com")) return null;
    const v = u.searchParams.get("v");
    if (v) return v;
    const m = u.pathname.match(/\/(live|embed|shorts)\/([\w-]{6,})/);
    return m ? m[2] : null;
  } catch {
    return null;
  }
}
