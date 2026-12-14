#!/usr/bin/env bash
# toepassen-150.sh  (hrmforce-site, 14 december 2026, akkoord Floor in de chat)
#  Branchepagina zorg (NL) uitgebreid met 4 extra veelgestelde vragen. Ze tellen mee in de zichtbare FAQ
#  en in de FAQPage-JSON-LD van patch 147. Title en meta blijven ongewijzigd (rust tot 11 jan).
# Gebruik: bash toepassen-150.sh --proef | --ja
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-150
BR=patch-150
MODE="${1:-}"
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -q "(patch 150)"; then echo "STOP: patch 150 staat al op main"; exit 1; fi
if ! git log origin/main --oneline -n 40 | grep -c "(patch 149)" >/dev/null; then echo "STOP: patch 149 staat nog niet op main"; exit 1; fi
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"
python3 - <<'PYIN'
import pathlib, sys, json
P = pathlib.Path("src/pages/sectoren/[sector].astro"); t = P.read_text(encoding="utf-8")
FAQ = [
 {"q": "Welke assessments passen bij verpleegkundigen en verzorgenden?", "a": "Zorgorganisaties combineren meestal een persoonlijkheidstest, zoals de Big Five, met de Mentale veerkracht scan. Zo zie je hoe iemand omgaat met werkdruk, onregelmatige diensten en emotioneel zware situaties."},
 {"q": "Hoe lang duurt een assessment voor een kandidaat in de zorg?", "a": "De meeste combinaties vul je online in, meestal binnen een half uur. Dat kan thuis, op elk apparaat en op een moment dat past naast de diensten."},
 {"q": "Kun je assessments ook inzetten voor huidige medewerkers?", "a": "Ja. Met de Duurzame Inzetbaarheid Scan en 360 graden feedback zie je waar medewerkers staan en wat ze nodig hebben om gezond en met plezier te blijven werken. Dat helpt bij behoud en bij het gesprek over ontwikkeling."},
 {"q": "Wat kost een assessment voor een zorgorganisatie?", "a": "Je betaalt per afname, of je kiest een eigen portal met een vast aantal afnames per jaar. Op de pagina tarieven zie je de prijzen; in een demo krijg je een voorstel op maat."},
]
oud = "const { s } = Astro.props;"
nieuw = ("const { s: s150 } = Astro.props;\n"
         "// Patch 150 (akkoord Floor 14 dec): extra veelgestelde vragen op de branchepagina zorg (NL).\n"
         f"const ZORG_FAQ_150 = {json.dumps(FAQ, ensure_ascii=False)};\n"
         "const s = Astro.params.sector === \"zorg\" ? { ...s150, faq: [...(s150.faq || []), ...ZORG_FAQ_150] } : s150;")
if "Patch 150" in t: print("  al aanwezig"); sys.exit(0)
n = t.count(oud)
if n != 1: print(f"STOP: anker {n}x gevonden"); sys.exit(1)
P.write_text(t.replace(oud, nieuw), encoding="utf-8"); print("  aangepast: zorg FAQ +4")
PYIN
git --no-pager diff --stat
if [ "$MODE" = "--proef" ]; then git --no-pager diff -U0 | cut -c1-160 | head -20; echo "Proef klaar."; exit 0; fi
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { npm ci --no-audit --no-fund >/tmp/npm-150.log 2>&1; }; fi
echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-150.log 2>&1 || { echo "Build mislukt, zie /tmp/build-150.log"; tail -30 /tmp/build-150.log; exit 1; }
echo "Build ok."
grep -q 'Welke assessments passen bij verpleegkundigen' dist/sectoren/zorg/index.html && echo "  ok: FAQ zichtbaar" || { echo "  FOUT: FAQ ontbreekt"; exit 1; }
N=$(grep -o '"@type":"Question"' dist/sectoren/zorg/index.html | wc -l); echo "  vragen in FAQPage: $N"
[ "$N" -ge 6 ] || { echo "STOP: FAQPage telt geen 6 vragen"; exit 1; }
grep -q 'Welke assessments passen bij verpleegkundigen' dist/sectoren/onderwijs/index.html && { echo "STOP: FAQ ook op onderwijs"; exit 1; } || echo "  ok: alleen op zorg"
[ "$MODE" = "--ja" ] || { read -r -p "Doorvoeren? j/n: " a; [ "$a" = "j" ] || exit 0; }
git add -A src
git commit -q -m "Week 51: branchepagina zorg met 4 extra veelgestelde vragen (patch 150)"
git push origin "$BR:main"
echo "Gepusht."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
