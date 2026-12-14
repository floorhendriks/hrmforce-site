#!/usr/bin/env bash
# toepassen-138.sh  (hrmforce-site, 7 december 2026)
# Akkoord Floor 7 dec (voorstellen 1 en 2 voor meer zakelijke conversies):
#  1. /demo/: boven het formulier een knop om direct een moment in de agenda te kiezen.
#     Op mobiel tikte niemand op 'Plan mijn demo' (0 van 17 weergaven). Meting: data-b2b="demo-agenda".
#  2. Henry-teaser: op /werkgevers/, /assessments/... en /tarieven/ een gerichte zakelijke vraag
#     (alleen NL); op /demo/ geen teaser, daar staat het formulier.
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-138
BR=patch-138
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -q "(patch 138)"; then echo "STOP: patch 138 staat al op main"; exit 1; fi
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

D = "src/pages/demo.astro"
vervang(D, '<p class="dm-sub">Drie velden en één keuze, dat is alles. We reageren binnen 24 uur op werkdagen.</p>',
'''<p class="dm-sub">Drie velden en één keuze, dat is alles. We reageren binnen 24 uur op werkdagen.</p>
        <a href="https://calendar.app.google/2ynMfLpnWzRgvFjB8" target="_blank" rel="noopener" class="dm-direct" data-b2b="demo-agenda">Liever direct een moment kiezen? <b>Plan zelf in de agenda &rarr;</b></a>''',
"demo direct inplannen")
vervang(D, ".dm-card { background: #fff; border-radius: var(--radius); padding: 32px 30px; box-shadow:none; }",
".dm-card { background: #fff; border-radius: var(--radius); padding: 32px 30px; box-shadow:none; }\n  .dm-direct { display: block; margin: 0 0 18px; padding: 12px 14px; border: 1px solid var(--line); border-radius: var(--radius-sm); color: var(--navy); text-decoration: none; font-size: 14.5px; }\n  .dm-direct b { color: var(--blue, #037ACB); }",
"demo direct css")

H = "public/henry-widget.js"
vervang(H, "var m = MSG[lang] || MSG.en || MSG.nl;",
'''var m = MSG[lang] || MSG.en || MSG.nl;
    // Patch 138: gerichte zakelijke vraag per paginatype (NL); geen teaser op /demo/.
    if (lang === "nl") {
      var pad138 = location.pathname;
      if (/^\\/demo(\\/|$)/.test(pad138)) return;
      if (/^\\/werkgevers(\\/|$)/.test(pad138)) m = { t: m.t, q: "Selectie of ontwikkeling? Vertel kort wat je zoekt, dan stel ik een passende assessment voor.", c: m.c };
      else if (/^\\/assessments\\//.test(pad138)) m = { t: m.t, q: "Wil je deze assessment in je organisatie inzetten? Ik vertel je wat het kost en hoe je start.", c: m.c };
      else if (/^\\/tarieven(\\/|$)/.test(pad138)) m = { t: m.t, q: "Twijfel je tussen losse testen en een licentie? Ik reken het met je door.", c: m.c };
    }''',
"henry teaser per pagina")
PYIN

echo; echo "== Diff =="; git --no-pager diff --stat
node -e "new Function(require('fs').readFileSync('public/henry-widget.js','utf8'))" && echo "  henry-widget.js syntax ok" || { echo "  henry-widget.js syntaxfout"; exit 1; }
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-138.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-138.log 2>&1 || { echo "Build mislukt, zie /tmp/build-138.log"; tail -30 /tmp/build-138.log; exit 1; }
echo "Build ok."
grep -q 'data-b2b="demo-agenda"' dist/demo/index.html && echo "  demo: agendaknop ok" || { echo "  demo: agendaknop ontbreekt"; exit 1; }
grep -q 'Patch 138' dist/henry-widget.js && echo "  henry: teaser per pagina ok" || { echo "  henry: teaser ontbreekt"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A src public
git commit -q -m "Week 50: demo direct inplannen via agenda, Henry-teaser met zakelijke vraag per pagina (patch 138)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 15 min) controleert Claude de live pagina's."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
