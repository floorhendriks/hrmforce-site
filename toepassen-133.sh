#!/usr/bin/env bash
# toepassen-133.sh  (hrmforce-site, 1 december 2026)
# Punten uit de mail van Dion (1 dec), akkoord Floor voor 1 t/m 3:
#  1. /gratis-kleurentest/: de test (iframe) direct onder de titel, uitleg eronder.
#  2. /voorbereiding/: bovenaan "Doe de oefentest" voor kandidaten; de demo-strook
#     voor werkgevers gaat lager op de pagina (na het oefentestblok).
#  3. Artikelen: dateModified = echte laatste wijziging (Sanity _updatedAt of een
#     handmatige datum) in plaats van de publicatiedatum, en "Bijgewerkt op" op de pagina.
#  4. Homepage: nieuwe meta-omschrijving (voorstel Dion, akkoord Floor).
#  5. website.hrmforce.com: 301 naar hrmforce.com (zelfde pad).
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-133
BR=patch-133
cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PYIN'
import pathlib, sys, os, re

def vervang(pad, oud, nieuw, label):
    p = pathlib.Path(pad); t = p.read_text(encoding="utf-8")
    if nieuw in t:
        print(f"  al aanwezig: {label}"); return
    n = t.count(oud)
    if n != 1:
        print(f"STOP: ankerpunt '{label}' in {pad} {n}x gevonden (verwacht 1)"); sys.exit(1)
    p.write_text(t.replace(oud, nieuw), encoding="utf-8"); print(f"  aangepast: {label}")

P = "src/pages/[...path].astro"

# 3a. Sanity levert ook _updatedAt mee
vervang(P, "{path, title, body, date}`", "{path, title, body, date, _updatedAt}`", "query _updatedAt")

# 3b. echte wijzigingsdatum bepalen
vervang(P, "// Article + auteur/uitgever-schema (E-E-A-T).",
'''// Patch 133: echte wijzigingsdatum. De laatste van publicatiedatum, Sanity
// _updatedAt en een handmatige datum voor pagina's die in de code zijn aangepast.
const BIJGEWERKT_133 = { "/gratis-kleurentest/": "2026-12-01", "/kenniscentrum/wat-is-een-online-assessment/": "2026-11-30" };
const _kand133 = [article.date, _artikel._updatedAt, BIJGEWERKT_133[Astro.url.pathname.replace(/\\/?$/, "/")]]
  .filter(Boolean).map((d) => new Date(d)).filter((d) => !isNaN(d.getTime()));
const _gew133 = _kand133.length ? new Date(Math.max(..._kand133.map((d) => d.getTime()))) : null;
const _gewijzigd = _gew133 ? _gew133.toISOString() : "";

// Article + auteur/uitgever-schema (E-E-A-T).''', "wijzigingsdatum")

# 3c. schema: dateModified
vervang(P, "{ datePublished: article.date, dateModified: article.date }",
        "{ datePublished: article.date, dateModified: _gewijzigd || article.date }", "schema dateModified")

# 3d. label "Bijgewerkt op"
vervang(P, "const dateLabel = article.date ?",
'''const BIJGEWERKT_T = { nl: "Bijgewerkt op", en: "Updated on", de: "Aktualisiert am", fr: "Mis à jour le", es: "Actualizado el", ro: "Actualizat la" };
const gewijzigdLabel = _gew133 && article.date && _gew133.toISOString().slice(0, 10) !== new Date(article.date).toISOString().slice(0, 10)
  ? _gew133.toLocaleDateString(BASE_DATUM_LOCALE[lang] || BASE_DATUM_LOCALE.nl, { day: "numeric", month: "long", year: "numeric" }) : "";
const dateLabel = article.date ?''', "label bijgewerkt")

vervang(P, "{K.published} {dateLabel}</span>}",
'''{K.published} {dateLabel}</span>}
{gewijzigdLabel && <span class="kc-mi kc-gewijzigd"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M21 12a9 9 0 1 1-3-6.7L21 8"/><path d="M21 3v5h-5"/></svg>{BIJGEWERKT_T[lang] || BIJGEWERKT_T.en} <time datetime={_gewijzigd}>{gewijzigdLabel}</time></span>}''', "meta bijgewerkt")

# 1. kleurentest: iframe naar boven
vervang(P, 'const cut = body.indexOf("</h2>");',
'''// Patch 133: op de kleurentest staat de test direct onder de titel, de uitleg eronder.
let testBlok = "";
if (toonGratisTests) {
  const _ifr = body.match(/<iframe\\b[\\s\\S]*?<\\/iframe>/i);
  if (_ifr) { testBlok = _ifr[0]; body = body.replace(_ifr[0], ""); }
}
const cut = body.indexOf("</h2>");''', "kleurentest iframe")

vervang(P, "{toc.length > 1 && (",
'''{testBlok && <div class="kc-body kc-test-top" set:html={testBlok}></div>}
{toc.length > 1 && (''', "kleurentest bovenaan")

vervang(P, ".kc-article { padding: 40px 0 48px; }",
".kc-article { padding: 40px 0 48px; }\n.kc-test-top { margin: 0 0 28px; }\n.kc-test-top :global(iframe) { display: block; width: 100%; border: 0; }",
"kleurentest css")

# 2. voorbereiding
V = "src/components/Voorbereiding.astro"
vervang(V, "const B2B110 = B2B110_T[lang] || B2B110_T.en;",
'''const B2B110 = B2B110_T[lang] || B2B110_T.en;
// Patch 133: op deze pagina komen vooral kandidaten. Bovenaan de oefentest,
// de demo voor werkgevers staat lager op de pagina.
const KAND133_T = {
nl: { tekst: "Moet je een assessment maken? Oefen eerst gratis.", knop: "Doe de oefentest" },
en: { tekst: "Taking an assessment? Practise for free first.", knop: "Take the practice test" },
de: { tekst: "Sie machen ein Assessment? Üben Sie vorher kostenlos.", knop: "Zum Übungstest" },
};
const KAND133 = KAND133_T[lang] || KAND133_T.en;
const kand133Href = lang === "nl" ? "/oefen-assessment-maken/" : localizePath("/oefentest/", lang);''', "voorbereiding teksten")

vervang(V, '<div class="b2b-hero-strip"><span>{B2B110.tekst}</span> <a href={demoHref} class="btn btn-primary" data-b2b="voorbereiding">{B2B110.knop} &rarr;</a></div>',
        '<div class="b2b-hero-strip"><span>{KAND133.tekst}</span> <a href={kand133Href} class="btn btn-primary" data-oefen="voorbereiding-hero">{KAND133.knop} &rarr;</a></div>',
        "voorbereiding hero")

vervang(V, '<section><div class="wrap" style="display:block">\n  <div class="eyebrow">{prep.title}</div>',
'''<section><div class="wrap" style="display:block">
<div class="b2b-strip-laag"><span>{B2B110.tekst}</span> <a href={demoHref} class="btn btn-ghost" data-b2b="voorbereiding">{B2B110.knop} &rarr;</a></div>
</div></section>

<section><div class="wrap" style="display:block">
  <div class="eyebrow">{prep.title}</div>''', "voorbereiding demo lager")

vervang(V, ".b2b-hero-strip span{color:inherit}",
".b2b-hero-strip span{color:inherit}\n.b2b-strip-laag{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:12px 16px;max-width:920px;border:1px solid var(--line);border-radius:var(--radius);padding:18px 22px;font-weight:600;color:var(--navy)}",
"voorbereiding css")

# 4. homepage meta-omschrijving (akkoord Floor 1 dec, voorstel Dion), alleen NL
vervang("src/pages/index.astro", "<Base title={c.meta.title} description={c.meta.description} active=\"\">",
  "<Base title={c.meta.title} description=\"Gevalideerde assessments voor selectie en ontwikkeling: persoonlijkheid, capaciteiten en drijfveren op één platform. Plan een gratis demo.\" active=\"\">",
  "homepage meta")

# 5. website.hrmforce.com (kopie van de site, staat in Google) -> 301 naar hrmforce.com
vervang("functions/_middleware.js", 'if (url.hostname === "shop.hrmforce.com" && url.pathname === "/") return doorsturen(url, "/shop/");',
  '// Patch 133: website.hrmforce.com is een kopie van de site die in Google staat: 301 naar hrmforce.com.\n'
  'if (url.hostname === "website.hrmforce.com") return doorsturen(url, "https://hrmforce.com" + url.pathname + url.search);\n\n'
  'if (url.hostname === "shop.hrmforce.com" && url.pathname === "/") return doorsturen(url, "/shop/");',
  "website.hrmforce.com 301")
PYIN

echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-133.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-133.log 2>&1 || { echo "Build mislukt, zie /tmp/build-133.log"; tail -30 /tmp/build-133.log; exit 1; }
echo "Build ok."
grep -q 'kc-test-top' dist/gratis-kleurentest/index.html && echo "  kleurentest: test bovenaan ok" || { echo "  kleurentest: test bovenaan ontbreekt"; exit 1; }
grep -q 'Bijgewerkt op' dist/gratis-kleurentest/index.html && echo "  kleurentest: Bijgewerkt op ok" || { echo "  kleurentest: Bijgewerkt op ontbreekt"; exit 1; }
grep -q 'Gevalideerde assessments voor selectie' dist/index.html && echo "  homepage meta ok" || { echo "  homepage meta ontbreekt"; exit 1; }
grep -q 'Doe de oefentest' dist/voorbereiding/index.html && echo "  voorbereiding: oefentest bovenaan ok" || { echo "  voorbereiding ontbreekt"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A src functions
git commit -q -m "Week 49: kleurentest bovenaan, oefentest bovenaan op voorbereiding, echte wijzigingsdatum artikelen, homepage meta, website.hrmforce.com 301 (patch 133)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 15 min) controleert Claude de live pagina's."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
