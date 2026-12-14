#!/usr/bin/env bash
# toepassen-132.sh  (hrmforce-site, 30 november 2026)
# LinkedIn-conversiemeting herstellen.
#  In LinkedIn Campaign Manager (account 516265040) staan 6 conversies als
#  "Event-specific tag" (Demo aanvraag, Contact, Drijfverentest, Ability Scan,
#  Big Fifty, 360 graden feedback). Ze staan allemaal op Inactief: de site stuurt
#  alleen lintrk("track", {}) zonder conversion_id, dus LinkedIn kan niets toewijzen.
#  Fix: bij een geslaagde ZAKELIJKE aanvraag ook lintrk("track", {conversion_id})
#  met het juiste id. Particulieren, voorbeeldvragen, profieldownloads en
#  voorbeeldrapporten tellen niet mee (zelfde regels als de Google Ads-conversie).
#  Werkt alleen na toestemming voor marketingcookies (lintrk bestaat dan pas).
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-132
BR=patch-132
FILES="src/layouts/Base.astro"
cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PYIN'
import pathlib, sys
p = pathlib.Path("src/layouts/Base.astro"); t = p.read_text(encoding="utf-8")
if "Patch 132" in t:
    print("  al aanwezig: src/layouts/Base.astro"); sys.exit(0)
oud = "          adsConversion(soortAanvraag, f);\n"
if t.count(oud) != 1:
    print("STOP: ankerpunt adsConversion niet (precies 1x) gevonden"); sys.exit(1)
nieuw = oud + '''          // Patch 132: LinkedIn-conversie met conversion_id (Campaign Manager 516265040).
          try {
            if (window.lintrk && !window.hrmTest) {
              var _li = "";
              var _txt = (subj + " " + assessment + " " + location.pathname).toLowerCase();
              if (isDemo) _li = f.id === "contactForm" ? "24502570" : "24502578";
              else if (/drijfver/.test(_txt)) _li = "24502586";
              else if (/ability/.test(_txt)) _li = "24502554";
              else if (/big.?fifty|big.?50/.test(_txt)) _li = "24502562";
              else if (/360/.test(_txt)) _li = "24502546";
              if (_li) window.lintrk("track", { conversion_id: Number(_li) });
            }
          } catch (e4) {}
'''
p.write_text(t.replace(oud, nieuw), encoding="utf-8"); print("  aangepast: src/layouts/Base.astro")
PYIN

echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-132.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-132.log 2>&1 || { echo "Build mislukt, zie /tmp/build-132.log"; tail -30 /tmp/build-132.log; exit 1; }
echo "Build ok."
grep -q '24502578' dist/demo/index.html && echo "  LinkedIn-conversie op /demo/ ok" || { echo "  LinkedIn-conversie ontbreekt"; exit 1; }
grep -q '24502570' dist/contact/index.html && echo "  LinkedIn-conversie op /contact/ ok" || { echo "  LinkedIn-conversie ontbreekt op contact"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add $FILES
git commit -q -m "Week 48: LinkedIn-conversies met conversion_id bij zakelijke aanvragen (patch 132)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 15 min) controleert Claude de bron van /demo/."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
