#!/usr/bin/env bash
# toepassen-130.sh  (hrmforce-site, 30 november 2026)
# Acties uit het marketingdashboard van week 48:
#  1. SEO: /kenniscentrum/wat-is-een-online-assessment/ staat op positie ca. 3 voor
#     'online assessment' (503 vertoningen in 28 dagen) maar krijgt 0 klikken.
#     Zakelijkere title en meta description (alleen NL, alleen deze pagina).
#  2. Homepage: tekstlink naar /werkgevers/ onder de hero (interne link, ankertekst
#     met 'online assessments').
#  3. /werkgevers/ (NL): FAQ 'Wat kost een assessment?' met de bedragen van /tarieven/
#     plus een nieuwe vraag over de eenmalige inrichtingskosten (komt ook in FAQ-schema).
#  4. /gratis-kleurentest/: de regel 'Na de test vind je hieronder je vervolgstap'
#     kreeg in Clarity 13 tikken (12%) zonder resultaat; nu een link naar de
#     vervolgstappen (#vervolgstap).
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-130
BR=patch-130
FILES="src/pages/[...path].astro src/components/Home.astro src/data/werkgevers-content.js src/data/eigen-artikelen.js"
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
            fail.append(f"{path}: {oud[:60]!r} {n}x"); return
        t = t.replace(oud, nieuw)
    p.write_text(t, encoding="utf-8"); print("  aangepast:", path)

# 1. SEO-title en meta voor wat-is-een-online-assessment (pagina komt uit Sanity via [...path].astro)
patch("src/pages/[...path].astro", [
 ('if (_artikel.description) metaDesc = _artikel.description;',
  '''if (_artikel.description) metaDesc = _artikel.description;
// Patch 130: zakelijkere title en meta voor 'online assessment' (positie ca. 3, 0 klikken). Alleen NL.
const SEO_130 = { "/kenniscentrum/wat-is-een-online-assessment/": {
  title: "Online assessment: wat is het en hoe werkt het? | hrmforce",
  description: "Wat is een online assessment en wat levert het op bij selectie en ontwikkeling? Zo meet je persoonlijkheid, drijfveren en capaciteiten. Plan een gratis demo." } };
const _seo130 = SEO_130[Astro.url.pathname.replace(/\/?$/, "/")];
if (_seo130) metaDesc = _seo130.description;'''),
 ('<Base title={_artikel.seoTitle || titel(article.title)} titelExact={!!_artikel.seoTitle}',
  '<Base title={_seo130 ? _seo130.title : (_artikel.seoTitle || titel(article.title))} titelExact={!!_seo130 || !!_artikel.seoTitle}'),
], "SEO_130")

# 2. Homepage: link naar /werkgevers/
patch("src/components/Home.astro", [
 ('import { localizePath, sanitizeBodyLinks } from "../i18n/utils.js";',
  'import { localizePath, sanitizeBodyLinks, navHref } from "../i18n/utils.js";'),
 ('const chooseDevelop =',
  '''// Patch 130: interne link naar de B2B-pagina /werkgevers/.
const werkgeversHref130 = navHref("/werkgevers/", lang, validPaths);
const WG130 = { nl: "Voor werkgevers: online assessments bij selectie en ontwikkeling", en: "For employers: online assessments for selection and development", de: "Für Arbeitgeber: Online-Assessments für Auswahl und Entwicklung" };
const wgLabel130 = WG130[lang] || WG130.en;
const chooseDevelop ='''),
 ('      <div class="hero-badges">',
  '      <a class="hero-trustlink wg130" href={werkgeversHref130}>{wgLabel130} &rarr;</a>\n      <div class="hero-badges">'),
], "werkgeversHref130")

# 3. /werkgevers/ FAQ met prijzen (NL)
patch("src/data/werkgevers-content.js", [
 ('"a": "Dat hangt af van het instrument en het aantal kandidaten. Je ziet de prijs per assessment in de shop; voor grotere aantallen maken we een voorstel op maat."',
  '''"a": "Losse assessments (pay-as-you-go) kosten van € 19 tot € 423 per test, afhankelijk van het instrument; je bestelt ze direct in de shop. Draai je meerdere trajecten per jaar, dan is een jaarlicentie met eigen portal meestal voordeliger: vanaf € 1 per medewerker per maand, met onbeperkt gebruik van de vragenlijsten. Alle pakketten staan op de pagina tarieven; voor grotere aantallen maken we een voorstel op maat."
    },
    {
     "q": "Wat kost het inrichten van een licentie?",
     "a": "Onboarding Light is gratis: een basisinrichting met online instructie- en supportportal. Basic (vanaf € 1.750) en Pro (vanaf € 3.750) zijn eenmalig en omvatten onder meer het inrichten van competentie- en matchprofielen en de certificatietraining. Een pilot met losse assessments kan altijd eerst."'''),
], "Wat kost het inrichten van een licentie?")

# 4. Kleurentest: vervolgstap-regel klikbaar
patch("src/data/eigen-artikelen.js", [
 ('<p style=\\"margin:0 0 8px;font-weight:bold;color:#d95e14;\\">Na de test vind je hieronder je vervolgstap.</p>',
  '<p style=\\"margin:0 0 8px;font-weight:bold;color:#d95e14;\\"><a href=\\"#vervolgstap\\" style=\\"color:#d95e14;\\">Na de test vind je hieronder je vervolgstap &darr;</a></p>'),
 ('<div style=\\"display:flex;flex-wrap:wrap;gap:16px;margin:24px 0;\\">',
  '<div id=\\"vervolgstap\\" style=\\"display:flex;flex-wrap:wrap;gap:16px;margin:24px 0;scroll-margin-top:90px;\\">'),
], "#vervolgstap")

if fail:
    print("\nSTOP, niet alles paste:"); [print("  " + f) for f in fail]; sys.exit(1)
PY

echo; echo "== Diff =="; git --no-pager diff --stat
node --input-type=module -e "await import('./src/data/werkgevers-content.js'); await import('./src/data/eigen-artikelen.js'); console.log('  data-bestanden syntax ok')"
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-130.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-130.log 2>&1 || { echo "Build mislukt, zie /tmp/build-130.log"; tail -30 /tmp/build-130.log; exit 1; }
echo "Build ok."
grep -q 'Online assessment: wat is het en hoe werkt het' dist/kenniscentrum/wat-is-een-online-assessment/index.html && echo "  title online assessment ok" || { echo "  title ontbreekt"; exit 1; }
grep -q 'wg130' dist/index.html && echo "  homepage-link werkgevers ok" || { echo "  homepage-link ontbreekt"; exit 1; }
grep -q 'inrichten van een licentie' dist/werkgevers/index.html && echo "  FAQ prijzen werkgevers ok" || { echo "  FAQ ontbreekt"; exit 1; }
grep -q 'id="vervolgstap"' dist/gratis-kleurentest/index.html && echo "  kleurentest vervolgstap ok" || { echo "  vervolgstap ontbreekt"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add $FILES
git commit -q -m "Week 48: title online assessment, homepage-link werkgevers, FAQ prijzen werkgevers, vervolgstap kleurentest (patch 130)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 10 tot 15 min) controleert Claude de pagina's en vraagt herindexering aan in Search Console."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
