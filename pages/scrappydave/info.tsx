// pages/scrappydave/info.tsx
// Scrappy Dave: dental scrap buying. Standalone business page, not linked
// from the music site's menu. Edit the copy in the constants below.
import Head from "next/head";

const EMAIL = "davisransdellcaruso@gmail.com";
const AREA = "Ann Arbor & Southeast Michigan";

const BUY = [
  { t: "Crowns & bridges", d: "Gold, PFM (porcelain-fused-to-metal) and other alloy crowns and bridgework." },
  { t: "Partials & frameworks", d: "Partial dentures and metal frameworks." },
  { t: "Extracted teeth with metal", d: "Teeth with gold or other metal crowns and fillings. Please disinfect first." },
  { t: "Inlays, onlays & posts", d: "Cast restorations and posts, loose or still attached." },
  { t: "Lab scrap", d: "Sprues, buttons, grindings and leftover alloy from dental labs." },
  { t: "Not sure?", d: "Send a photo. If it has metal in it, I'll tell you whether it's worth recovering." },
];

const STEPS = [
  { n: "1", t: "Get in touch", d: "Email me with what you have. A photo and a rough weight help." },
  { n: "2", t: "Drop off or pickup", d: `Hand it over in person around ${AREA}, or we'll arrange shipping.` },
  { n: "3", t: "Weigh & assess", d: "Everything is weighed and sorted openly, and I walk you through the numbers." },
  { n: "4", t: "Get paid", d: "Payment is based on metal content and current market prices, with no surprises." },
];

const WHO = [
  { t: "Dental offices", d: "Turn the scrap jar in your back office into money for the practice." },
  { t: "Dental labs", d: "Regular collection for grindings, buttons and leftover alloy." },
  { t: "Individuals", d: "Have an old crown or gold tooth at home? It's worth something." },
];

const gold = "#b8893a";
const ink = "#1d2a33";

export default function ScrappyDave() {
  const mailto = `mailto:${EMAIL}?subject=${encodeURIComponent("Dental scrap: Scrappy Dave")}`;

  return (
    <>
      <Head>
        <title>Scrappy Dave | Dental Scrap Buyer, {AREA}</title>
        <meta
          name="description"
          content={`Scrappy Dave buys dental scrap (crowns, bridges, PFM, partials, extracted teeth with gold and lab scrap) from dental offices, labs and individuals in ${AREA}.`}
        />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
      </Head>

      <div className="sd">
        <header className="hero">
          <div className="wrap">
            <p className="kicker">Dental scrap buyer · {AREA}</p>
            <h1>Scrappy Dave</h1>
            <p className="lede">
              Fair, honest prices for crowns, bridges, partials and other dental scrap. Friendly and local, and
              you'll always know how your payout was figured.
            </p>
            <div className="ctas">
              <a className="btn primary" href={mailto}>Get a quote</a>
              <a className="btn ghost" href="#what">What I buy</a>
            </div>
          </div>
        </header>

        <section id="what" className="wrap block">
          <h2>What I buy</h2>
          <div className="grid">
            {BUY.map((b) => (
              <div className="card" key={b.t}>
                <h3>{b.t}</h3>
                <p>{b.d}</p>
              </div>
            ))}
          </div>
        </section>

        <section className="band">
          <div className="wrap block">
            <h2>How it works</h2>
            <ol className="steps">
              {STEPS.map((s) => (
                <li key={s.n}>
                  <span className="num">{s.n}</span>
                  <div>
                    <h3>{s.t}</h3>
                    <p>{s.d}</p>
                  </div>
                </li>
              ))}
            </ol>
          </div>
        </section>

        <section className="wrap block">
          <h2>Who I work with</h2>
          <div className="grid three">
            {WHO.map((w) => (
              <div className="card" key={w.t}>
                <h3>{w.t}</h3>
                <p>{w.d}</p>
              </div>
            ))}
          </div>
        </section>

        <section id="contact" className="contact">
          <div className="wrap block">
            <h2>Have scrap to sell?</h2>
            <p>Send a note with what you have and I'll get back to you with next steps.</p>
            <a className="btn primary" href={mailto}>{EMAIL}</a>
            <p className="small">Serving {AREA}. Shipping available.</p>
          </div>
        </section>

        <footer className="wrap foot">© {new Date().getFullYear()} Scrappy Dave</footer>
      </div>

      <style jsx global>{`
        body { background: #f7f4ee; }
      `}</style>
      <style jsx>{`
        .sd {
          min-height: 100vh;
          background: #f7f4ee;
          color: ${ink};
          font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Helvetica, Arial, sans-serif;
          line-height: 1.55;
        }
        .wrap { max-width: 1040px; margin: 0 auto; padding: 0 24px; }
        .block { padding: 72px 24px; }
        .hero { background: ${ink}; color: #f7f4ee; padding: 96px 0 88px; }
        .kicker { text-transform: uppercase; letter-spacing: 0.14em; font-size: 13px; color: ${gold}; margin: 0 0 12px; }
        h1 { font-family: Georgia, "Times New Roman", serif; font-size: clamp(44px, 8vw, 76px); line-height: 1.05; margin: 0 0 20px; font-weight: 600; }
        .lede { font-size: 19px; max-width: 580px; opacity: 0.9; margin: 0 0 32px; }
        h2 { font-family: Georgia, "Times New Roman", serif; font-size: 34px; margin: 0 0 32px; font-weight: 600; }
        h3 { font-size: 17px; margin: 0 0 6px; }
        p { margin: 0; }
        .ctas { display: flex; gap: 12px; flex-wrap: wrap; }
        .btn { display: inline-block; padding: 14px 26px; border-radius: 999px; font-weight: 600; text-decoration: none; font-size: 16px; }
        .primary { background: ${gold}; color: #fff; }
        .primary:hover { background: #a07429; }
        .ghost { border: 1px solid rgba(247, 244, 238, 0.4); color: #f7f4ee; }
        .ghost:hover { border-color: #f7f4ee; }
        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 16px; }
        .card { background: #fff; border: 1px solid #e6dfd2; border-radius: 14px; padding: 22px; }
        .card p { color: #4a5660; font-size: 15px; }
        .band { background: #efe8db; }
        .steps { list-style: none; padding: 0; margin: 0; display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 24px; }
        .steps li { display: flex; gap: 14px; }
        .num { flex: none; width: 36px; height: 36px; border-radius: 50%; background: ${ink}; color: #fff; display: grid; place-items: center; font-weight: 700; }
        .steps p { color: #4a5660; font-size: 15px; }
        .contact { background: ${ink}; color: #f7f4ee; text-align: center; }
        .contact p { opacity: 0.85; margin-bottom: 24px; }
        .contact .small { font-size: 14px; opacity: 0.65; margin: 20px 0 0; }
        .foot { padding: 28px 24px; font-size: 13px; color: #7b858c; text-align: center; }
      `}</style>
    </>
  );
}
