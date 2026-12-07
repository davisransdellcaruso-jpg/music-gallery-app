"use client";
// Street map for the private Scrappy Dave office map (/scrappydave).
// Loaded with next/dynamic (ssr: false) because MapLibre needs the browser.
import { useEffect, useRef } from "react";
import * as maplibregl from "maplibre-gl";
import "maplibre-gl/dist/maplibre-gl.css";

import { STATUS, type Status } from "../lib/scrappyStatus";

export type MapOffice = { id: string; name: string; latitude: number; longitude: number; status: Status };

type Props = {
  offices: MapOffice[];
  selectedId: string | null;
  onSelect: (id: string | null) => void;
  placing: boolean; // tap-to-place mode for an office whose address couldn't be found
  onPlace: (lat: number, lng: number) => void;
  flyTo: { lat: number; lng: number; zoom?: number; key: number } | null;
  fitAllKey: number; // bump to frame every office again
  holdFit?: boolean; // don't auto-frame yet (offices are still being placed)
};

// Esri World Street Map: clear streets and business names. Free to use with attribution.
const STYLE: any = {
  version: 8,
  sources: {
    base: {
      type: "raster",
      tiles: ["https://server.arcgisonline.com/ArcGIS/rest/services/World_Street_Map/MapServer/tile/{z}/{y}/{x}"],
      tileSize: 256,
      maxzoom: 19,
      attribution: 'Tiles &copy; <a href="https://www.esri.com">Esri</a>, HERE, Garmin, OpenStreetMap contributors',
    },
  },
  layers: [{ id: "base", type: "raster", source: "base" }],
};

const GREAT_LAKES: [number, number] = [-83.3, 42.4];

const css = `
  .sd-pin { width: 30px; height: 30px; cursor: pointer; }
  .sd-pin .drop {
    width: 24px; height: 24px; margin: 0 auto;
    border-radius: 50% 50% 50% 0; transform: rotate(-45deg);
    border: 2px solid #fff; box-shadow: 0 2px 6px rgba(0,0,0,.35);
    transition: transform .15s;
  }
  .sd-pin .drop::after {
    content: ""; position: absolute; width: 8px; height: 8px; border-radius: 50%;
    background: #fff; top: 50%; left: 50%; transform: translate(-50%, -50%);
  }
  .sd-pin:hover .drop { transform: rotate(-45deg) scale(1.12); }
  .sd-pin.sel .drop { transform: rotate(-45deg) scale(1.3); box-shadow: 0 0 0 4px rgba(29,42,51,.35), 0 2px 8px rgba(0,0,0,.4); }
  .sd-pin .tag {
    position: absolute; top: 30px; left: 50%; transform: translateX(-50%);
    white-space: nowrap; font: 600 12px -apple-system, Helvetica, sans-serif; color: #1d2a33;
    background: rgba(255,255,255,.92); padding: 2px 6px; border-radius: 6px; pointer-events: none;
    display: none;
  }
  .sd-pin.sel .tag, .sd-zoomed .sd-pin .tag { display: block; }
  .sd-placing .maplibregl-canvas { cursor: crosshair; }
`;

function frameAll(map: maplibregl.Map, offices: MapOffice[], duration: number) {
  if (!offices.length) return map.flyTo({ center: GREAT_LAKES, zoom: 5.6, duration });
  if (offices.length === 1) return map.flyTo({ center: [offices[0].longitude, offices[0].latitude], zoom: 14, duration });
  const b = new maplibregl.LngLatBounds();
  offices.forEach((o) => b.extend([o.longitude, o.latitude]));
  map.fitBounds(b, { padding: 70, maxZoom: 14, duration });
}

export default function ScrappyMap({ offices, selectedId, onSelect, placing, onPlace, flyTo, fitAllKey, holdFit }: Props) {
  const box = useRef<HTMLDivElement>(null);
  const mapRef = useRef<maplibregl.Map | null>(null);
  const markers = useRef<Map<string, { m: maplibregl.Marker; el: HTMLDivElement }>>(new Map());
  const fitted = useRef(false);
  const placingRef = useRef(placing);
  const onPlaceRef = useRef(onPlace);
  const onSelectRef = useRef(onSelect);
  placingRef.current = placing;
  onPlaceRef.current = onPlace;
  onSelectRef.current = onSelect;

  useEffect(() => {
    if (!box.current) return;
    const map = new maplibregl.Map({ container: box.current, style: STYLE, center: GREAT_LAKES, zoom: 5.6, attributionControl: { compact: true } });
    map.addControl(new maplibregl.NavigationControl({ showCompass: false }), "bottom-right");
    map.addControl(new maplibregl.GeolocateControl({ trackUserLocation: false }), "bottom-right");
    const zoomClass = () => box.current?.classList.toggle("sd-zoomed", map.getZoom() >= 14);
    map.on("zoomend", zoomClass);
    map.on("click", (e) => {
      if (placingRef.current) onPlaceRef.current(e.lngLat.lat, e.lngLat.lng);
      else onSelectRef.current(null);
    });
    mapRef.current = map;
    return () => {
      map.remove();
      mapRef.current = null;
      markers.current.clear();
    };
  }, []);

  // Draw / update pins
  useEffect(() => {
    const map = mapRef.current;
    if (!map) return;
    const seen = new Set<string>();
    for (const o of offices) {
      seen.add(o.id);
      let entry = markers.current.get(o.id);
      if (!entry) {
        const el = document.createElement("div");
        el.className = "sd-pin";
        el.innerHTML = `<div class="drop" style="position:relative"></div><div class="tag"></div>`;
        el.addEventListener("click", (ev) => {
          ev.stopPropagation();
          onSelectRef.current(o.id);
        });
        const m = new maplibregl.Marker({ element: el, anchor: "bottom" }).setLngLat([o.longitude, o.latitude]).addTo(map);
        entry = { m, el };
        markers.current.set(o.id, entry);
      }
      entry.m.setLngLat([o.longitude, o.latitude]);
      (entry.el.querySelector(".drop") as HTMLElement).style.background = STATUS[o.status].color;
      (entry.el.querySelector(".tag") as HTMLElement).textContent = o.name;
      entry.el.title = `${o.name} · ${STATUS[o.status].label}`;
      entry.el.classList.toggle("sel", o.id === selectedId);
      entry.el.style.zIndex = o.id === selectedId ? "5" : "";
    }
    for (const [id, entry] of markers.current) {
      if (!seen.has(id)) {
        entry.m.remove();
        markers.current.delete(id);
      }
    }
    // First load: frame all the offices
    if (!fitted.current && offices.length && !holdFit) {
      fitted.current = true;
      frameAll(map, offices, 0);
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [offices, selectedId]);

  useEffect(() => {
    if (fitAllKey && mapRef.current) frameAll(mapRef.current, offices, 900);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [fitAllKey]);

  useEffect(() => {
    if (flyTo && mapRef.current) mapRef.current.flyTo({ center: [flyTo.lng, flyTo.lat], zoom: flyTo.zoom ?? Math.max(mapRef.current.getZoom(), 14) });
  }, [flyTo]);

  useEffect(() => {
    box.current?.classList.toggle("sd-placing", placing);
  }, [placing]);

  return (
    <>
      <style>{css}</style>
      <div ref={box} style={{ position: "absolute", inset: 0 }} />
    </>
  );
}
