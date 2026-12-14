#!/usr/bin/env bash
# toepassen-109.sh  (hrmforce-site, 9 november 2026)
# B2B-meting en B2B-accenten na het marketingdashboard van week 45.
#
# Wat dit script doet:
#  1. Base.astro: bij een aanvraag wordt het veld "soort" (zakelijk/particulier) uitgelezen.
#     - generate_lead krijgt de parameter klant = zakelijk/particulier.
#     - Particuliere aanvragen tellen NIET meer als Google Ads-conversie en krijgen
#       een eigen event lead_particulier.
#     - Zakelijke demo-aanvragen krijgen een nieuw event demo_zakelijk (later in GA4
#       als key event markeren en in Ads importeren als primaire B2B-conversie).
#  2. henry-widget.js: de proactieve teaser (de pop-up met het kruisje) verschijnt niet
#     meer op /gratis-kleurentest/ en het kenniscentrum, en de Nederlandse tekst is
#     zakelijk gemaakt.
#  3. Home.astro: de hero-kop is klikbaar naar de demopagina (werd in Clarity aangeklikt
#     terwijl hij niet klikbaar was).
#
# Werkwijze (zoals patch 105): eigen git worktree op origin/main, niets in
# /workspaces/hrmforce-site aanraken. Het script stopt bij elke afwijking.
# Gebruik:  bash toepassen-109.sh          (toont de diff en vraagt om bevestiging)
#           bash toepassen-109.sh --ja     (zonder vraag pushen)
set -euo pipefail

REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-109
BR=patch-109

cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PY'
import re, sys, pathlib
fail = []
def patch(path, pattern, repl, label, flags=re.S, count=1):
    p = pathlib.Path(path); t = p.read_text(encoding="utf-8")
    if label in t:
        print(f"  al aanwezig: {path} [{label}]"); return
    n = len(re.findall(pattern, t, flags))
    if n != 1:
        fail.append(f"{path}: patroon voor [{label}] {n} keer gevonden (verwacht 1)"); return
    t2 = re.sub(pattern, repl, t, count=count, flags=flags)
    p.write_text(t2, encoding="utf-8"); print(f"  aangepast: {path} [{label}]")

# 1. Base.astro: soort uitlezen en B2B-meting
patch("src/layouts/Base.astro",
  r'(var params = \{ form: naam, subject: subj, type: "lead" \};)',
  r'''\1
        // B2B-109: soort aanvraag (zakelijk/particulier) uit het formulier lezen.
        var klant = "";
        try { var _s = f.querySelector && f.querySelector("input[name=soort]:checked"); klant = _s ? _s.value : ""; } catch (e2) {}
        params.klant = klant || "onbekend";''',
  "B2B-109: soort aanvraag")

patch("src/layouts/Base.astro",
  r'(var soortAanvraag = isDemo \? "demo" : \(isAssessment \? "assessment" : "demo"\);)',
  r'''\1
        // B2B-109: particulieren tellen niet als Ads-conversie; zakelijke demo's krijgen een eigen event.
        if (klant === "particulier") { ev("lead_particulier", { form: naam, subject: subj }); clarityEv("aanvraag_particulier", false); return; }
        if (soortAanvraag === "demo") ev("demo_zakelijk", { form: naam, subject: subj });''',
  "B2B-109: particulieren")

# 2. Henry-teaser: niet op kleurentest en kenniscentrum, zakelijke tekst
patch("public/henry-widget.js",
  r'(function start\(\) \{\s*if \(seen\(\)\) return;)',
  r'''\1
    // B2B-109: geen teaser op de kleurentest en in het kenniscentrum (werd daar vooral weggeklikt).
    if (/\/(gratis-kleurentest|kenniscentrum)(\/|$)/.test(location.pathname)) return;''',
  "B2B-109: geen teaser")
patch("public/henry-widget.js",
  r'Kan ik je helpen de juiste test te kiezen\?',
  'Werk je in HR? Ik help je de juiste assessment voor je organisatie te kiezen.',
  "Werk je in HR?")

# 3. Homepage: hero-kop klikbaar naar demo
patch("src/components/Home.astro",
  r'<h1>(\{c\.hero\.h1pre\}<em>\{c\.hero\.h1em\}</em>\{c\.hero\.h1post\})</h1>',
  r'<h1><a href={demoHref} class="hero-h1-link">\1</a></h1>',
  'class="hero-h1-link"')
p = pathlib.Path("src/components/Home.astro"); t = p.read_text(encoding="utf-8")
if "hero-h1-link" in t and ".hero-h1-link{" not in t:
    t += '\n<style>\n/* B2B-109 */\n.hero-h1-link{color:inherit;text-decoration:none}\n.hero-h1-link:hover{color:inherit}\n</style>\n'
    p.write_text(t, encoding="utf-8")

if fail:
    print("\nSTOP, niet alles paste:"); [print("  " + f) for f in fail]; sys.exit(1)
PY

echo; echo "== Diff =="; git --no-pager diff --stat; git --no-pager diff | head -120

echo; echo "== Build =="
if [ ! -d node_modules ]; then ln -s "$REPO/node_modules" node_modules 2>/dev/null || npm ci --silent; fi
npm run build --silent > /tmp/build-109.log 2>&1 || { echo "Build mislukt, zie /tmp/build-109.log"; tail -30 /tmp/build-109.log; exit 1; }
echo "Build ok."

echo; echo "== Controle in dist =="
grep -q "demo_zakelijk" dist/index.html && echo "  demo_zakelijk staat in de homepage" || { echo "  demo_zakelijk NIET gevonden"; exit 1; }
grep -q "hero-h1-link" dist/index.html && echo "  hero-kop is een link" || { echo "  hero-link NIET gevonden"; exit 1; }
grep -q "kenniscentrum)" dist/henry-widget.js && echo "  Henry-teaser uitgezonderd" || { echo "  Henry-uitzondering NIET gevonden"; exit 1; }

if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? (j/n) " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A
git commit -q -m "B2B-meting (demo_zakelijk, particulier niet als Ads-conversie), Henry-teaser zakelijk en niet op kleurentest/kenniscentrum, hero-kop klikbaar (patch 109)"
git push origin "$BR:main"
echo; echo "Gepusht naar main. Controleer na de deploy:"
echo "  1. hrmforce.com: klik op de hero-kop, je komt op /demo/."
echo "  2. Demo aanvragen als zakelijk (test): GA4 Realtime toont demo_zakelijk."
echo "  3. GA4 > Beheer > Key events: demo_zakelijk als key event markeren; daarna in Google Ads importeren als primaire conversie."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
