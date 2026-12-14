#!/usr/bin/env bash
# toepassen-137.sh  (hrmforce-site, 7 december 2026)
# Actie uit het marketingdashboard week 49, akkoord Floor 7 dec ("alle acties uitvoeren"):
#  1. /gratis-kleurentest/: direct onder de test (iframe) een zakelijke strook met demo-knop.
#     Clarity (mobiel, 7 dagen): 'Gratis demo' was de meest getikte knop (22%), maar slechts
#     7% van de bezoekers scrolt voorbij de helft; de strook staat nu direct onder de test.
#     Alleen op de Nederlandse pagina; meting via data-b2b="kleurentest-onder-test".
# Controleer eerst of 137 nog vrij is (laatste op main was 136, Shop prijzen Talogy Cubiks).
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-137
BR=patch-137
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -q "(patch 137)"; then echo "STOP: patch 137 staat al op main"; exit 1; fi
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PYIN'
import pathlib, sys

def vervang(pad, oud, nieuw, label):
    p = pathlib.Path(pad); t = p.read_text(encoding="utf-8")
    if nieuw in t:
        print(f"  al aanwezig: {label}"); return
    n = t.count(oud)
    if n != 1:
        print(f"STOP: ankerpunt '{label}' in {pad} {n}x gevonden (verwacht 1)"); sys.exit(1)
    p.write_text(t.replace(oud, nieuw), encoding="utf-8"); print(f"  aangepast: {label}")

P = "src/pages/[...path].astro"

vervang(P, '{testBlok && <div class="kc-body kc-test-top" set:html={testBlok}></div>}',
'''{testBlok && <div class="kc-body kc-test-top" set:html={testBlok}></div>}
{testBlok && lang === "nl" && <div class="kc-b2b-137"><span>Wil je weten hoe jouw team werkt, verder dan vier kleuren? Bekijk een gevalideerd assessment.</span> <a href="/demo/?utm_source=hrmforce&utm_medium=kleurentest&utm_campaign=b2b-strook" class="btn btn-primary" data-b2b="kleurentest-onder-test">Plan een gratis demo &rarr;</a></div>}''',
"kleurentest b2b-strook")

vervang(P, ".kc-test-top :global(iframe) { display: block; width: 100%; border: 0; }",
".kc-test-top :global(iframe) { display: block; width: 100%; border: 0; }\n.kc-b2b-137 { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px 16px; margin: -12px 0 28px; border: 1px solid var(--line); border-radius: var(--radius); padding: 16px 20px; font-weight: 600; color: var(--navy); }",
"kleurentest b2b css")
PYIN

echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-137.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-137.log 2>&1 || { echo "Build mislukt, zie /tmp/build-137.log"; tail -30 /tmp/build-137.log; exit 1; }
echo "Build ok."
grep -q 'kleurentest-onder-test' dist/gratis-kleurentest/index.html && echo "  kleurentest: b2b-strook ok" || { echo "  kleurentest: b2b-strook ontbreekt"; exit 1; }
grep -q 'kc-test-top' dist/gratis-kleurentest/index.html && echo "  kleurentest: test bovenaan nog ok" || { echo "  kleurentest: test bovenaan ontbreekt"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A src
git commit -q -m "Week 50: zakelijke demo-strook direct onder de kleurentest (patch 137)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 15 min) controleert Claude de live pagina."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
