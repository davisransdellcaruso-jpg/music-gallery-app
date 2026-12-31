// pages/_app.js
import "../styles/globals.css";
import Head from "next/head";
import { CartProvider } from "@/lib/cartContext";
import { Analytics } from "@vercel/analytics/react";
import ListenerPing from "@/components/ListenerPing";
import { useRedditPageEvents } from "@/lib/useRedditPageEvents";
import { useEffect } from "react";
import { captureSource } from "@/lib/signupTracking";
import { isNoTrack } from "@/lib/noTrack";

// Every page is in Davis's handwriting except his private stats pages and
// Scrappy Dave, which is a separate business. (Fonts are in styles/globals.css.)
const PLAIN_PAGES = ["/scrappydave", "/ad-stats", "/playlist-stats", "/signup-stats", "/newrelease-stats", "/mailing-list", "/studio"];

// Letters visitors type into boxes stay in a plain font so emails are easy to check.
const HANDWRITING = `
  :where(body, body *:not(input, textarea, .maplibregl-ctrl-attrib, .maplibregl-ctrl-attrib *)) {
    font-family: "Davis Hand Text", "Fraunces", Georgia, serif !important;
    font-synthesis: none;
    letter-spacing: 0.02em !important;
  }
  ::placeholder {
    font-family: "Davis Hand Text", "Fraunces", Georgia, serif !important;
    font-style: normal;
    letter-spacing: 0.02em;
  }
`;

export default function App({ Component, pageProps, router }) {
  const handwritten = !PLAIN_PAGES.some((p) => router.pathname.startsWith(p));

  useRedditPageEvents();

  // Remember ?src= from bio links and QR codes for the signup stats
  useEffect(() => {
    captureSource();
  }, []);

  return (
    <CartProvider>
      {/* Load the handwriting font early so words don't flash in another font */}
      <Head>
        {handwritten && (
          <link key="hand" rel="preload" href="/fonts/DavisHand.woff2" as="font" type="font/woff2" crossOrigin="anonymous" />
        )}
        {handwritten && (
          <link key="hand-text" rel="preload" href="/fonts/DavisHandText.woff2" as="font" type="font/woff2" crossOrigin="anonymous" />
        )}
        {handwritten && <style key="handwriting" dangerouslySetInnerHTML={{ __html: HANDWRITING }} />}
      </Head>
      <ListenerPing />
      <Component {...pageProps} />
      {/* Your own devices (?notrack=1) aren't counted */}
      <Analytics beforeSend={(event) => (isNoTrack() ? null : event)} />
    </CartProvider>
  );
}