#!/usr/bin/env bash
# toepassen-131.sh  (hrmforce-site, 30 november 2026)
# Actie uit het marketingdashboard van week 48 (Clarity-heatmaps, mobiel, 30 dagen):
#  /demo/ had 80 mobiele weergaven en maar 4 tikken op 'Plan mijn demo'. De helft van de
#  bezoekers scrolt niet verder dan 35% van de pagina en de knop stond daaronder
#  (ca. 790 px bij een schermhoogte van 664 px op een iPhone 13).
#  Fix, alleen op schermen tot 600 px breed (desktop blijft gelijk):
#   - minder witruimte boven en in de formulierkaart, ondertitel weg;
#   - optioneel naamveld weg op mobiel (e-mail en organisatie blijven verplicht);
#   - keuze zakelijk/particulier naast elkaar in plaats van onder elkaar.
#  Resultaat (gemeten): knop van ca. 790 naar ca. 525 px incl. mensencheck, dus direct in beeld.
#  Conversiemeting verandert niet (formulier, velden en events blijven gelijk).
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-131
BR=patch-131
FILES="src/pages/demo.astro"
cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PYIN'
import pathlib, sys
p = pathlib.Path("src/pages/demo.astro"); t = p.read_text(encoding="utf-8")
if "Patch 131" in t:
    print("  al aanwezig: src/pages/demo.astro")
else:
    oud = "    .dm-card { order: -1; padding: 26px 22px; }\n  }\n</style>"
    if t.count(oud) != 1:
        print("STOP: ankerpunt in demo.astro niet (precies 1x) gevonden"); sys.exit(1)
    nieuw = "    .dm-card { order: -1; padding: 26px 22px; }\n  }\n" + '  /* Patch 131: compacter formulier op mobiel. Clarity (30 dgn, mobiel): de helft van de\n     bezoekers komt niet verder dan 35% van de pagina en \'Plan mijn demo\' stond daaronder.\n     Nu staat de knop op een gewone telefoon direct in beeld. */\n  @media (max-width: 600px) {\n    .dm { padding-top: 0; padding-bottom: 0; }\n    .dm .wrap { padding-top: 14px; padding-bottom: 32px; }\n    .dm-card { padding: 18px 16px; }\n    .dm-card h2 { font-size: 1.25rem; margin-bottom: 12px; }\n    .dm-sub { display: none; }\n    .dm-form label { font-size: 13px; margin: 0 0 4px; }\n    .dm-form input { padding: 10px 12px; margin-bottom: 10px; }\n    /* Naam is optioneel: op mobiel weglaten scheelt een veld (e-mail en organisatie blijven verplicht). */\n    .dm-form label[for="dm-naam"], .dm-form #dm-naam { display: none; }\n    .dm-form :global(.as-veld) { margin: 0 0 8px; display: grid; grid-template-columns: 1fr 1fr; gap: 6px; }\n    .dm-form :global(.as-veld legend) { margin: 0 0 6px; }\n    .dm-form :global(.as-veld .as-optie) { margin: 0; padding: 8px 9px; font-size: 13px; }\n    .dm-more { margin: 0 0 10px; }\n    .dm-more summary { margin-bottom: 8px; font-size: 13.5px; }\n    .dm-submit { padding: 13px 18px; }\n  }' + "\n</style>"
    p.write_text(t.replace(oud, nieuw), encoding="utf-8"); print("  aangepast: src/pages/demo.astro")
PYIN

echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-131.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-131.log 2>&1 || { echo "Build mislukt, zie /tmp/build-131.log"; tail -30 /tmp/build-131.log; exit 1; }
echo "Build ok."
grep -q 'Plan mijn demo' dist/demo/index.html && echo "  demo-pagina ok" || { echo "  demo-pagina ontbreekt"; exit 1; }
grep -rqs 'grid-template-columns:1fr 1fr' dist/demo/index.html dist/_astro/*.css && echo "  mobiele opmaak in css ok" || { echo "  mobiele opmaak niet gevonden in css"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add $FILES
git commit -q -m "Week 48: demoformulier compacter op mobiel, knop direct in beeld (patch 131)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 15 min) meet Claude de knoppositie op mobiel na."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
