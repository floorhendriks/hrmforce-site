#!/usr/bin/env bash
# toepassen-117.sh  (hrmforce-site, 16 november 2026)
# Restacties marketingupdate week 46:
#  1. Menu Oplossingen > Meer: link "Voor werkgevers" (/werkgevers/) in alle talen (src/data/menu-content.js).
#     Zo is de nieuwe pagina vanaf elke pagina bereikbaar (interne links, SEO).
#  2. /oefen-assessment-maken/: blok "Voor werkgevers" met demo-knop en link naar /werkgevers/.
#  3. DeepL-ronde voor pl, da, sv, it, pt (alleen ontbrekende teksten, o.a. het nieuwe menulabel).
# Gebruik:  bash toepassen-117.sh   (toont diff en build, vraagt om j)
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-117
BR=patch-117
[ -n "${DEEPL_API_KEY:-}" ] || { echo "STOP: DEEPL_API_KEY ontbreekt in deze terminal"; exit 1; }
cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PY'
import pathlib, sys
fail=[]
p=pathlib.Path("src/data/menu-content.js"); t=p.read_text(encoding="utf-8")
W=[('meer: ["/integraties/", "/sectoren/"]','meer: ["/werkgevers/", "/integraties/", "/sectoren/"]'),
   ('meer: ["Integraties", "Sectoren"]','meer: ["Voor werkgevers", "Integraties", "Sectoren"]'),
   ('meer: ["Integrations", "Sectors"]','meer: ["For employers", "Integrations", "Sectors"]'),
   ('meer: ["Integrationen", "Branchen"]','meer: ["Für Arbeitgeber", "Integrationen", "Branchen"]'),
   ('meer: ["Intégrations", "Secteurs"]','meer: ["Pour les employeurs", "Intégrations", "Secteurs"]'),
   ('meer: ["Integraciones", "Sectores"]','meer: ["Para empleadores", "Integraciones", "Sectores"]'),
   ('meer: ["Integrări", "Sectoare"]','meer: ["Pentru angajatori", "Integrări", "Sectoare"]')]
if '"/werkgevers/", "/integraties/"' in t: print("  al aanwezig: menu")
else:
    for o,n in W:
        if t.count(o)!=1: fail.append(f"menu-content.js: {o[:40]} {t.count(o)}x"); continue
        t=t.replace(o,n)
    if not fail: p.write_text(t,encoding="utf-8"); print("  aangepast: menu-content.js [Voor werkgevers, 6 brontalen]")

p=pathlib.Path("src/pages/oefen-assessment-maken.astro"); t=p.read_text(encoding="utf-8")
anker='</div></section>\n<script is:inline>'
BLOK='''</div></section>

  <section class="bg-soft" data-b2b="oefen-assessment"><div class="wrap" style="display:block">
    <div class="eyebrow">Voor werkgevers</div>
    <h2 class="section-title">Assessments inzetten in je eigen organisatie?</h2>
    <p style="max-width:760px">Dit oefen assessment geeft een indruk van de capaciteitentests die werkgevers gebruiken bij selectie en ontwikkeling. Wil je zien hoe een rapport eruitziet voor een functie uit jouw organisatie? In een gratis demo laten we het zien.</p>
    <div class="btns" style="display:flex;gap:12px;flex-wrap:wrap;margin-top:16px">
      <a href="/demo/" data-ev="b2b_demo_oefen_assessment" class="btn btn-primary">Plan een gratis demo</a>
      <a href="/werkgevers/" data-ev="b2b_werkgevers_oefen_assessment" class="btn btn-ghost">Assessments voor werkgevers</a>
    </div>
  </div></section>
<script is:inline>'''
if 'data-b2b="oefen-assessment"' in t: print("  al aanwezig: oefen-assessment")
elif t.count(anker)!=1: fail.append(f"oefen-assessment-maken.astro: anker {t.count(anker)}x")
else: p.write_text(t.replace(anker,BLOK),encoding="utf-8"); print("  aangepast: oefen-assessment-maken.astro [blok werkgevers]")
if fail: print("STOP:",*fail,sep="\n  "); sys.exit(1)
PY

if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-117.log 2>&1; }; fi
echo; echo "== DeepL =="; node scripts/hsf-translate-content.mjs pl da sv it pt 2>&1 | tail -12
echo; echo "== Diff =="; git --no-pager diff --stat
echo; echo "== Build =="
npm run build --silent > /tmp/build-117.log 2>&1 || { echo "Build mislukt, zie /tmp/build-117.log"; tail -30 /tmp/build-117.log; exit 1; }
echo "Build ok."
for l in "" en/ de/ pl/ pt/; do grep -q 'werkgevers/"' "dist/${l}index.html" && echo "  menu ok: /${l}" || { echo "  menu-link ontbreekt: /${l}"; exit 1; }; done
grep -q 'data-b2b="oefen-assessment"' dist/oefen-assessment-maken/index.html && echo "  blok oefen-assessment ok" || { echo "  blok ontbreekt"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add src/data/menu-content.js src/pages/oefen-assessment-maken.astro src/data/translations-content/*.json
git commit -q -m "Menu: Voor werkgevers in alle talen; werkgeversblok op oefen-assessment (patch 117)"
git push origin "$BR:main"
echo; echo "Gepusht. Controleer na de deploy: hrmforce.com (menu Oplossingen) en hrmforce.com/oefen-assessment-maken/"
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
