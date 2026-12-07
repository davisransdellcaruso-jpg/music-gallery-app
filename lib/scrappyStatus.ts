// Pin colours for the Scrappy Dave office map (shared by the page and the map).
export type Status = "new" | "visited" | "once" | "repeat";

export const STATUS: Record<Status, { label: string; color: string }> = {
  new: { label: "Not visited yet", color: "#8f98a0" },
  visited: { label: "Visited", color: "#3b7dd8" },
  once: { label: "Sold to me once", color: "#d39b2a" },
  repeat: { label: "Repeat", color: "#2e9b5a" },
};

