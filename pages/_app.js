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

export default function App({ Component, pageProps }) {
  useRedditPageEvents();

  // Remember ?src= from bio links and QR codes for the signup stats
  useEffect(() => {
    captureSource();
  }, []);

  return (
    <CartProvider>
      {/* Load the handwriting font early so titles don't flash in another font */}
      <Head>
        <link rel="preload" href="/fonts/DavisHand.woff2" as="font" type="font/woff2" crossOrigin="anonymous" />
      </Head>
      <ListenerPing />
      <Component {...pageProps} />
      {/* Your own devices (?notrack=1) aren't counted */}
      <Analytics beforeSend={(event) => (isNoTrack() ? null : event)} />
    </CartProvider>
  );
}