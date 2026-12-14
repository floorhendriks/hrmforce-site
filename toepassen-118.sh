#!/usr/bin/env bash
# toepassen-118.sh  (hrmforce-site, 16 november 2026)
# Meting webshop en testverkeer, zelf ingericht (eerder gevraagd aan Rik):
#  1. Aankoop naar GA4 vanaf de server (Measurement Protocol) zodra Mollie 'paid' meldt,
#     ook bij overboeking of trage bevestiging. Alleen als de koper statistiekcookies
#     had toegestaan (client-id en sessie-id gaan mee bij het afrekenen) en geen test is.
#     Nodig: omgevingsvariabele GA4_API_SECRET in Cloudflare Pages.
#  2. Bedankpagina: geen eigen GA4-purchase meer (dat doet de server, dus niet dubbel);
#     Ads-conversie Aankoop blijft, en de pagina wacht tot ca. 24 s op de betaalbevestiging.
#  3. Testverkeer: ?test=1 zet een vlag in de browser (?test=0 haalt hem weg). Dan krijgt
#     GA4 traffic_type=internal (filter Interne verkeer) en gaan er geen Ads-conversies en
#     geen server-aankoop uit.
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-118
BR=patch-118
FILES="functions/api/checkout.js functions/api/mollie-webhook.js src/components/Bedankt.astro src/components/Checkout.astro src/components/CookieConsent.astro src/layouts/Base.astro"
cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PY'
import pathlib, sys
fail = []
def patch(path, pairs, marker):
    p = pathlib.Path(path); t = p.read_text(encoding="utf-8")
    if marker in t:
        print("  al aanwezig:", path); return
    for oud, nieuw in pairs:
        n = t.count(oud)
        if n != 1:
            fail.append(f"{path}: {oud[:50]!r} {n}x"); return
        t = t.replace(oud, nieuw)
    p.write_text(t, encoding="utf-8"); print("  aangepast:", path)

# 1a. checkout.js: GA-gegevens van de klant bij de order bewaren
patch("functions/api/checkout.js", [
 ('JSON.stringify({ items: priced.items, korting: orderRecord.korting })',
  'JSON.stringify({ items: priced.items, korting: orderRecord.korting, ga: gaVanKlant(body.ga) })'),
], "gaVanKlant")
p = pathlib.Path("functions/api/checkout.js"); t = p.read_text(encoding="utf-8")
if "function gaVanKlant" not in t and "gaVanKlant(body.ga)" in t:
    t += '''
// GA4-client-id en sessie-id van de koper (alleen meegestuurd als die statistiekcookies
// heeft toegestaan). De webhook gebruikt ze om de aankoop aan het juiste bezoek te koppelen.
function gaVanKlant(g) {
  if (!g || typeof g !== "object") return null;
  const cid = String(g.cid || ""), sid = String(g.sid || "");
  if (!/^\\d{1,12}\\.\\d{9,11}$/.test(cid)) return null;
  return { cid, sid: /^\\d{9,11}$/.test(sid) ? sid : "", test: g.test === true };
}
'''
    p.write_text(t, encoding="utf-8")

# 1b. mollie-webhook.js: purchase via Measurement Protocol bij de overgang naar betaald
patch("functions/api/mollie-webhook.js", [
 ('  // Betaald: eenmalig mailen.',
  '''  // Aankoop naar GA4 (Measurement Protocol), eenmalig bij de overgang naar betaald.
  if (row.status !== "paid") {
    try { await gaAankoop(env, row, pay); } catch (e) { console.log("ga4_mp_failed", String(e.message || e)); }
  }

  // Betaald: eenmalig mailen.'''),
], "gaAankoop")
p = pathlib.Path("functions/api/mollie-webhook.js"); t = p.read_text(encoding="utf-8")
if "async function gaAankoop" not in t and "gaAankoop(env, row, pay)" in t:
    t += '''
// Stuurt een betaalde bestelling als purchase naar GA4. Alleen met client-id (dus met
// toestemming voor statistiekcookies) en niet voor testbestellingen. Bedrag incl. btw,
// gelijk aan de Ads-conversie op de bedankpagina.
async function gaAankoop(env, row, pay) {
  const secret = env.GA4_API_SECRET;
  if (!secret) { console.log("ga4_mp_skipped_no_secret"); return; }
  let ga = null;
  try { ga = (JSON.parse(row.items_json || "{}") || {}).ga || null; } catch (e) {}
  if (!ga || !ga.cid || ga.test) { console.log("ga4_mp_skipped_no_consent_or_test"); return; }
  const mid = env.GA4_MEASUREMENT_ID || "G-7EZ2R7NG4J";
  const params = {
    transaction_id: row.id,
    value: Math.round(row.total_cents || 0) / 100,
    currency: row.currency || "EUR",
    engagement_time_msec: 1,
  };
  if (ga.sid) params.session_id = ga.sid;
  if (pay && pay.method) params.payment_type = String(pay.method);
  const url = "https://www.google-analytics.com/mp/collect?measurement_id=" + encodeURIComponent(mid) + "&api_secret=" + encodeURIComponent(secret);
  const r = await fetch(url, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ client_id: ga.cid, events: [{ name: "purchase", params }] }),
  });
  console.log("ga4_mp", r.status);
}
'''
    p.write_text(t, encoding="utf-8")

# 1c. Checkout.astro: client-id en sessie-id meesturen (alleen met statistiektoestemming)
patch("src/components/Checkout.astro", [
 ('        kortingscode: korting ? korting.code : "",\n',
  '''        kortingscode: korting ? korting.code : "",
        ga: (function () {
          try {
            var c = JSON.parse(localStorage.getItem("hrmforce_cookie_consent") || "null");
            if (!c || !c.statistics) return null;
            var m = document.cookie.match(/(?:^|; )_ga=GA\\d\\.\\d\\.(\\d+\\.\\d+)/);
            var s = document.cookie.match(/(?:^|; )_ga_7EZ2R7NG4J=GS\\d\\.\\d\\.s?(\\d+)/);
            return m ? { cid: m[1], sid: s ? s[1] : "", test: localStorage.getItem("hrm_test") === "1" } : null;
          } catch (e) { return null; }
        })(),
'''),
], "_ga_7EZ2R7NG4J")

# 2. Bedankt.astro: geen dubbele GA4-purchase, test overslaan, status opnieuw opvragen
patch("src/components/Bedankt.astro", [
 ('''      window.gtag("event", "purchase", {
        transaction_id: id,
        value: bedrag,
        currency: valuta,
      });
''', '''      /* De purchase naar GA4 gaat sinds patch 118 vanaf de server (mollie-webhook),
         ook bij een overboeking. Hier alleen Clarity en de Ads-conversie. */
      try { if (localStorage.getItem("hrm_test") === "1") return; } catch (e) {}
'''),
 ('      fetch("/api/order-status?order=" + encodeURIComponent(id))',
  '      var poging = 0;\n      (function controleer() {\n      fetch("/api/order-status?order=" + encodeURIComponent(id))'),
 ('''            if (vink) vink.style.background = "#037ACB";
          } else {''',
  '''            if (vink) vink.style.background = "#037ACB";
            if (poging++ < 8) setTimeout(controleer, 3000);
          } else {'''),
 ('''        .catch(function () {});
    }
  })();''',
  '''        .catch(function () {});
      })();
    }
  })();'''),
], "function controleer()")

# 3a. CookieConsent.astro: testvlag en traffic_type internal
patch("src/components/CookieConsent.astro", [
 ('gtag("config", ga4Id, { anonymize_ip: true });',
  'gtag("config", ga4Id, window.hrmTest ? { anonymize_ip: true, traffic_type: "internal" } : { anonymize_ip: true });'),
 ('var STORAGE_KEY = "hrmforce_cookie_consent";',
  '''var STORAGE_KEY = "hrmforce_cookie_consent";
    // Testverkeer: ?test=1 zet een vlag in deze browser, ?test=0 haalt hem weg.
    // Met de vlag telt GA4 het bezoek als intern en gaan er geen Ads-conversies uit.
    try {
      var tq = new URLSearchParams(location.search).get("test");
      if (tq === "1") localStorage.setItem("hrm_test", "1");
      if (tq === "0") localStorage.removeItem("hrm_test");
      window.hrmTest = localStorage.getItem("hrm_test") === "1";
    } catch (e) { window.hrmTest = false; }'''),
], "hrmTest")

# 3b. Base.astro: geen Ads-conversie bij testverkeer
patch("src/layouts/Base.astro", [
 ('var a = window.hrmAds; if (!a || !window.gtag) return;',
  'var a = window.hrmAds; if (!a || !window.gtag || window.hrmTest) return;'),
], "window.hrmTest")

if fail:
    print("\nSTOP, niet alles paste:"); [print("  " + f) for f in fail]; sys.exit(1)
PY

echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-118.log 2>&1; }; fi
node --check functions/api/checkout.js && node --check functions/api/mollie-webhook.js && echo "  functies syntax ok"
echo; echo "== Build =="
npm run build --silent > /tmp/build-118.log 2>&1 || { echo "Build mislukt, zie /tmp/build-118.log"; tail -30 /tmp/build-118.log; exit 1; }
echo "Build ok."
grep -q 'traffic_type' dist/index.html && echo "  testvlag ok" || { echo "  testvlag ontbreekt"; exit 1; }
grep -q 'function controleer' dist/bestelling-gelukt/index.html && echo "  bedankpagina ok" || { echo "  bedankpagina niet aangepast"; exit 1; }
grep -q '_ga_7EZ2R7NG4J' dist/afrekenen/index.html && echo "  afrekenen ok" || { echo "  afrekenen niet aangepast"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add $FILES
git commit -q -m "Meting: GA4-purchase vanaf de server, testverkeer uitsluiten (patch 118)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy: hrmforce.com/?test=1 zet de testvlag."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
