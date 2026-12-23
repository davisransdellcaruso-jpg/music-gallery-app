// Davis's signature (public/images/signature.svg). It writes itself the first
// time it scrolls into view, and simply appears for people who turn off motion.
import { useEffect, useRef, useState } from "react";

export default function Signature({
  width = "240px",
  margin = "1.5rem auto",
}: {
  width?: string;
  margin?: string;
}) {
  const ref = useRef<HTMLDivElement>(null);
  const [seen, setSeen] = useState(false);

  useEffect(() => {
    const el = ref.current;
    if (!el) return;
    if (!("IntersectionObserver" in window)) {
      setSeen(true);
      return;
    }
    const io = new IntersectionObserver(
      ([entry]) => {
        if (!entry.isIntersecting) return;
        setSeen(true);
        io.disconnect();
      },
      { threshold: 0.4 }
    );
    io.observe(el);
    return () => io.disconnect();
  }, []);

  return (
    <div ref={ref} style={{ width, margin, aspectRatio: "1370 / 890" }}>
      {seen && (
        // eslint-disable-next-line @next/next/no-img-element
        <img
          src="/images/signature.svg"
          alt="Davis Caruso's signature"
          style={{ display: "block", width: "100%", height: "auto" }}
        />
      )}
    </div>
  );
}
