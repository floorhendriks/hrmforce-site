#!/usr/bin/env bash
# toepassen-114.sh  (hrmforce-site, 16 november 2026)
# Uit het marketingdashboard van week 46.
#
# Wat dit script doet:
#  1. /kenniscentrum/gemiddeld-iq/ (src/data/eigen-artikelen.js): zakelijk CTA-blok
#     "Capaciteiten meten in je selectie?" met knop naar /demo/ en link naar de Ability Scan,
#     direct boven de kop "Zo weeg je IQ mee in je selectieproces". De pagina groeit hard in
#     Google (103 klikken, 26.635 vertoningen in 28 dagen) maar had geen demo-knop.
#  (De kleurentest heeft al een blok "Voor je team of organisatie" onder de uitslag; geen wijziging.)
#
# Werkwijze (zoals 109-112): eigen git worktree op origin/main, niets in
# /workspaces/hrmforce-site aanraken. Het script stopt bij elke afwijking.
# Gebruik:  bash toepassen-114.sh          (toont de diff en vraagt om bevestiging, antwoord j)
#           bash toepassen-114.sh --ja     (zonder vraag pushen)
set -euo pipefail

REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-114
BR=patch-114

cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PY'
import pathlib, sys
p = pathlib.Path("src/data/eigen-artikelen.js")
t = p.read_text(encoding="utf-8")
LABEL = "B2B-114 iq-cta"
if LABEL in t:
    print("  al aanwezig: gemiddeld-iq CTA"); sys.exit(0)
anchor = r'<h2 style=\"font-size: 30px; margin-top: 40px; color: #0f172a;\">Zo weeg je IQ mee in je selectieproces</h2>'
n = t.count(anchor)
if n != 1:
    print(f"STOP: anker voor gemiddeld-iq {n} keer gevonden (verwacht 1)"); sys.exit(1)
cta = (r'<!-- B2B-114 iq-cta --><div style=\"background-color:#f1f6fc;border:1px solid #037acb;border-radius:8px;padding:22px;margin:28px 0;\">'
       r'<h3 style=\"margin-top:0;color:#1b3a6b;\">Capaciteiten meten in je selectie?</h3>'
       r'<p style=\"margin:10px 0;\">Met de Ability Scan breng je de cognitieve capaciteiten van kandidaten betrouwbaar in kaart, vergeleken met de juiste normgroep. Bekijk hoe het werkt of plan een gratis demo voor je organisatie.</p>'
       r'<p style=\"margin:16px 0 0;\"><a href=\"/demo/\" style=\"background-color:#037acb;color:#fff;padding:12px 24px;text-decoration:none;border-radius:5px;font-weight:bold;display:inline-block;margin:0 10px 8px 0;\">Plan een gratis demo</a>'
       r'<a href=\"/assessments/ability-scan/\" style=\"color:#037acb;text-decoration:underline;font-weight:bold;\">Bekijk de Ability Scan</a></p></div>\n')
p.write_text(t.replace(anchor, cta + anchor), encoding="utf-8")
print("  aangepast: src/data/eigen-artikelen.js [gemiddeld-iq CTA]")
PY

echo; echo "== Diff =="; git --no-pager diff --stat

echo; echo "== Build =="
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund; }; fi
npm run build --silent > /tmp/build-114.log 2>&1 || { echo "Build mislukt, zie /tmp/build-114.log"; tail -30 /tmp/build-114.log; exit 1; }
echo "Build ok."

echo; echo "== Controle in dist =="
F=dist/kenniscentrum/gemiddeld-iq/index.html
grep -q "Capaciteiten meten in je selectie" "$F" && echo "  CTA staat op /kenniscentrum/gemiddeld-iq/" || { echo "  CTA NIET gevonden in $F"; exit 1; }
grep -q 'href="/demo/"' "$F" && echo "  demo-link aanwezig" || { echo "  demo-link ontbreekt (sanitizer?)"; exit 1; }

if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add src/data/eigen-artikelen.js
git commit -q -m "Gemiddeld IQ: zakelijk CTA-blok met demo en Ability Scan (patch 114)"
git push origin "$BR:main"
echo; echo "Gepusht naar main. Controleer na de deploy (ca. 5 tot 10 minuten):"
echo "  hrmforce.com/kenniscentrum/gemiddeld-iq/: blauw blok 'Capaciteiten meten in je selectie?' boven 'Zo weeg je IQ mee in je selectieproces'."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
