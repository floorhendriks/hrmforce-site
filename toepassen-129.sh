#!/usr/bin/env bash
# toepassen-129.sh  (hrmforce-site, 30 november 2026)
# Actie uit het marketingdashboard van week 48 (meetkwaliteit):
#  Een aanvraag voor een voorbeeldrapport via de shop (formulier pmReq, bron=shop)
#  telde tot nu toe als zakelijke "demo": het formulier gaat via de algemene
#  afhandeling, krijgt geen onderwerp en valt daardoor in soortAanvraag "demo".
#  Gevolg: elke voorbeeldrapportaanvraag kon de Ads-conversie Demo Aangevraagd
#  afvuren en daarmee het doel "Demo zakelijk" van de B2B-campagne vervuilen.
#  Nieuw: eigen GA4-event sample_report_request (met product) plus lead_zakelijk
#  (soort voorbeeldrapport), geen demo_zakelijk en geen Ads-conversie, net als
#  bij het downloaden van een functieprofiel.
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-129
BR=patch-129
FILES="src/layouts/Base.astro"
cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PY'
import pathlib, sys
p = pathlib.Path("src/layouts/Base.astro"); t = p.read_text(encoding="utf-8")
if "sample_report_request" in t:
    print("  al aanwezig: Base.astro"); sys.exit(0)
oud = '''            ev("profile_download", { form: naam });
            return;
          }
'''
nieuw = oud + '''          // Patch 129: voorbeeldrapport via de shop is een zachte zakelijke lead:
          // eigen event, geen demo_zakelijk en geen Ads-conversie Demo Aangevraagd.
          var _bron = (f.querySelector && f.querySelector("[name=bron]")) || {};
          if (f.id === "pmReq" || _bron.value === "shop") {
            var _prod = (f.querySelector && f.querySelector("[name=product]")) || {};
            ev("sample_report_request", { form: naam, product: _prod.value || "" });
            ev("lead_zakelijk", { form: naam, subject: "voorbeeldrapport", soort: "voorbeeldrapport" });
            return;
          }
'''
n = t.count(oud)
if n != 1:
    print(f"STOP: ankertekst {n}x gevonden in Base.astro"); sys.exit(1)
p.write_text(t.replace(oud, nieuw), encoding="utf-8"); print("  aangepast: Base.astro")
PY

echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-129.log 2>&1; }; fi
echo; echo "== Build =="
npm run build --silent > /tmp/build-129.log 2>&1 || { echo "Build mislukt, zie /tmp/build-129.log"; tail -30 /tmp/build-129.log; exit 1; }
echo "Build ok."
grep -q 'sample_report_request' dist/shop/index.html && echo "  shop: meting voorbeeldrapport ok" || { echo "  meting ontbreekt op /shop/"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add $FILES
git commit -q -m "Week 48: voorbeeldrapport via shop niet meer als demo-conversie, eigen event sample_report_request (patch 129)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 5 tot 10 min) testen met ?test=1 op /shop/: voorbeeldrapport aanvragen en in GA4 DebugView sample_report_request zien."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
