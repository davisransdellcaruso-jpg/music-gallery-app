// Place-name helpers for the Scrappy Dave map (used by the page and the API).
//
// OpenStreetMap's search doesn't read two-letter state codes, so "Canton, MI" was matching
// Canton, Mississippi (by Jackson). We spell the state out, reject hits that come back in a
// different state, and treat any pin outside its own state's area as misplaced.

export const REGION_NAMES: Record<string, string> = {
  AL: "Alabama", AK: "Alaska", AZ: "Arizona", AR: "Arkansas", CA: "California", CO: "Colorado", CT: "Connecticut",
  DE: "Delaware", DC: "District of Columbia", FL: "Florida", GA: "Georgia", HI: "Hawaii", ID: "Idaho", IL: "Illinois",
  IN: "Indiana", IA: "Iowa", KS: "Kansas", KY: "Kentucky", LA: "Louisiana", ME: "Maine", MD: "Maryland",
  MA: "Massachusetts", MI: "Michigan", MN: "Minnesota", MS: "Mississippi", MO: "Missouri", MT: "Montana",
  NE: "Nebraska", NV: "Nevada", NH: "New Hampshire", NJ: "New Jersey", NM: "New Mexico", NY: "New York",
  NC: "North Carolina", ND: "North Dakota", OH: "Ohio", OK: "Oklahoma", OR: "Oregon", PA: "Pennsylvania",
  RI: "Rhode Island", SC: "South Carolina", SD: "South Dakota", TN: "Tennessee", TX: "Texas", UT: "Utah",
  VT: "Vermont", VA: "Virginia", WA: "Washington", WV: "West Virginia", WI: "Wisconsin", WY: "Wyoming",
  ON: "Ontario", QC: "Quebec", BC: "British Columbia", AB: "Alberta", MB: "Manitoba", SK: "Saskatchewan",
  NS: "Nova Scotia", NB: "New Brunswick", PE: "Prince Edward Island", NL: "Newfoundland and Labrador",
};

// Rough area of each state/province you work in: [south, north, west, east], plus a fallback
// spot (a main city) for pins whose town can't be found. Generous edges on purpose.
type Area = { box: [number, number, number, number]; home: { lat: number; lng: number } };
export const AREAS: Record<string, Area> = {
  MI: { box: [41.5, 48.4, -90.6, -82.0], home: { lat: 42.733, lng: -84.555 } },
  OH: { box: [38.3, 42.1, -85.0, -80.4], home: { lat: 39.961, lng: -82.999 } },
  IN: { box: [37.7, 41.9, -88.2, -84.7], home: { lat: 39.768, lng: -86.158 } },
  IL: { box: [36.9, 42.6, -91.6, -87.0], home: { lat: 41.878, lng: -87.63 } },
  ON: { box: [41.6, 57.0, -95.3, -74.3], home: { lat: 43.653, lng: -79.383 } },
  PA: { box: [39.6, 42.4, -80.6, -74.6], home: { lat: 40.441, lng: -79.996 } },
  NY: { box: [40.4, 45.1, -79.9, -71.8], home: { lat: 42.886, lng: -78.878 } },
  WI: { box: [42.4, 47.2, -92.9, -86.7], home: { lat: 43.039, lng: -87.906 } },
  KY: { box: [36.4, 39.2, -89.6, -81.9], home: { lat: 38.253, lng: -85.758 } },
  TN: { box: [34.9, 36.7, -90.4, -81.6], home: { lat: 36.163, lng: -86.781 } },
  NC: { box: [33.8, 36.6, -84.4, -75.4], home: { lat: 35.78, lng: -78.639 } },
  SC: { box: [32.0, 35.3, -83.4, -78.5], home: { lat: 32.777, lng: -79.931 } },
  DC: { box: [38.79, 39.0, -77.12, -76.9], home: { lat: 38.907, lng: -77.037 } },
  DE: { box: [38.4, 39.9, -75.8, -75.0], home: { lat: 39.158, lng: -75.524 } },
  ME: { box: [43.0, 47.5, -71.1, -66.9], home: { lat: 43.659, lng: -70.257 } },
};

// State/province code for an office, from its city ("Canton, MI") or the end of its address
export function stateCode(city?: string | null, address?: string | null): string | null {
  for (const s of [city, address]) {
    const m = (s || "").match(/,\s*([A-Za-z]{2})\.?(?:\s+[A-Za-z0-9]{3}\s?[A-Za-z0-9]{3}|\s+\d{5}(?:-\d{4})?)?\s*(?:,\s*(?:USA|US|United States|Canada))?\s*$/);
    if (m && REGION_NAMES[m[1].toUpperCase()]) return m[1].toUpperCase();
  }
  return null;
}

// "Mason, Michigan" finds Mason County (Ludington) instead of the town near Lansing
const TOWN_COUNTY: Record<string, string> = { "mason, mi": "Ingham County" };

// "Canton, MI" → { q: "Canton, Michigan", state: "Michigan" }
export function placeOf(text: string): { q: string; state: string | null } {
  const code = stateCode(text);
  if (!code) return { q: text, state: null };
  const full = REGION_NAMES[code];
  // Towns that share a name with a county need the county spelled out
  const county = TOWN_COUNTY[text.replace(/\./g, "").trim().toLowerCase()];
  if (county) return { q: `${text.split(",")[0].trim()}, ${county}, ${full}`, state: full };
  const q = text.replace(new RegExp(`,\\s*${code}\\.?(?=\\s|,|$)`, "i"), `, ${full}`);
  return { q, state: full };
}

export function inArea(code: string | null, lat: number, lng: number): boolean {
  const a = code ? AREAS[code] : undefined;
  if (!a) return true; // unknown area: can't tell, so trust it
  const [s, n, w, e] = a.box;
  return lat >= s && lat <= n && lng >= w && lng <= e;
}
