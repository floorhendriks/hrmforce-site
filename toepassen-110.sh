#!/usr/bin/env bash
# toepassen-110.sh  (hrmforce-site, 9 november 2026)
# B2B-vervolgstappen na het marketingdashboard van week 45 (na patch 109).
#
# Wat dit script doet:
#  1. /voorbereiding/ (Voorbereiding.astro): direct onder de hero-kop een balk voor
#     werkgevers met de knop "Plan een gratis demo" (51% van de klikken ging naar het
#     oefen-assessment, er was geen zakelijke route boven de vouw).
#  2. /gratis-kleurentest/ (GratisTests.astro): onder de test een zakelijke vervolgstap
#     "Kleurentypen inzetten voor je team?" met demoknop (127 sessies, 0 aanvragen).
#     Alleen op de kleurentestpagina, in alle talen.
#  3. /en/assessments/typology/: title en meta zakelijker (1.364 vertoningen, 18 klikken).
#     Wordt overgeslagen (niet fataal) als de tekst niet precies 1 keer in src/ staat.
#
# Bewust NIET in dit script: een landingspagina voor de pdf's OPQ32-BPS-Review en
# Verify-Technical-Manual. Die staan al op noindex in public/_headers (SHL-documenten).
#
# Werkwijze (zoals 105 en 109): eigen git worktree op origin/main, niets in
# /workspaces/hrmforce-site aanraken. Het script stopt bij elke afwijking.
# Gebruik:  bash toepassen-110.sh          (toont de diff en vraagt om bevestiging, antwoord j)
#           bash toepassen-110.sh --ja     (zonder vraag pushen)
set -euo pipefail

REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-110
BR=patch-110

cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PY'
import re, sys, pathlib
fail = []
def patch(path, pattern, repl, label, flags=re.S, fatal=True):
    p = pathlib.Path(path); t = p.read_text(encoding="utf-8")
    if label in t:
        print(f"  al aanwezig: {path} [{label}]"); return
    n = len(re.findall(pattern, t, flags))
    if n != 1:
        msg = f"{path}: patroon voor [{label}] {n} keer gevonden (verwacht 1)"
        if fatal: fail.append(msg)
        else: print("  overgeslagen: " + msg)
        return
    t2 = re.sub(pattern, lambda m: m.expand(repl), t, count=1, flags=flags)
    p.write_text(t2, encoding="utf-8"); print(f"  aangepast: {path} [{label}]")

def add_style(path, marker, css):
    p = pathlib.Path(path); t = p.read_text(encoding="utf-8")
    if marker in t: return
    p.write_text(t + f"\n<style>\n/* {marker} */\n{css}\n</style>\n", encoding="utf-8")

# 1. Voorbereiding: demobalk voor werkgevers onder de hero
V = "src/components/Voorbereiding.astro"
patch(V,
  r'(const demoHref = demoPath\(lang\);)',
  r'''\1
// B2B-110: werkgevers direct naar de demo
const B2B110_T = {
  nl: { tekst: "Werk je in HR en zoek je assessments voor je organisatie?", knop: "Plan een gratis demo" },
  en: { tekst: "Working in HR and looking for assessments for your organisation?", knop: "Book a free demo" },
  de: { tekst: "Sie arbeiten im HR-Bereich und suchen Assessments für Ihre Organisation?", knop: "Kostenlose Demo planen" },
};
const B2B110 = B2B110_T[lang] || B2B110_T.en;''',
  "B2B-110: werkgevers direct naar de demo")
patch(V,
  r'(<h1>\{t\.hero\.title\}</h1>)',
  r'''\1
  <div class="b2b-hero-strip"><span>{B2B110.tekst}</span> <a href={demoHref} class="btn btn-primary" data-b2b="voorbereiding">{B2B110.knop} &rarr;</a></div>''',
  'class="b2b-hero-strip"')
add_style(V, "B2B-110 voorbereiding",
  ".b2b-hero-strip{display:flex;flex-wrap:wrap;align-items:center;gap:12px 16px;margin-top:16px;font-weight:600}\n"
  ".b2b-hero-strip span{color:inherit}")

# 2. Kleurentest: zakelijke vervolgstap (GratisTests staat onder de test)
G = "src/components/GratisTests.astro"
patch(G,
  r'import \{ localizePath \} from "\.\./i18n/utils\.js";',
  r'import { localizePath, demoPath } from "../i18n/utils.js"; // B2B-110 demoPath',
  "B2B-110 demoPath")
patch(G,
  r'(const tk = TEKST\[lang\] \|\| TEKST\.nl;)',
  r'''\1
// B2B-110: zakelijke vervolgstap, alleen op de kleurentestpagina
const B2B110_KT = {
  nl: { eye: "Voor werkgevers", kop: "Kleurentypen inzetten voor je team?", tekst: "Met hrmforce gebruik je de Typology-vragenlijst bij selectie, teamontwikkeling en coaching, met een uitgebreid rapport per kandidaat of medewerker. Bekijk in 30 minuten hoe het werkt.", knop: "Plan een gratis demo" },
  en: { eye: "For employers", kop: "Using colour types for your team?", tekst: "With hrmforce you use the Typology questionnaire for selection, team development and coaching, with a detailed report for every candidate or employee. See how it works in 30 minutes.", knop: "Book a free demo" },
  de: { eye: "Für Arbeitgeber", kop: "Farbtypen für Ihr Team nutzen?", tekst: "Mit hrmforce setzen Sie den Typology-Fragebogen bei Auswahl, Teamentwicklung und Coaching ein, mit einem ausführlichen Bericht pro Kandidat oder Mitarbeitenden. In 30 Minuten sehen Sie, wie es funktioniert.", knop: "Kostenlose Demo planen" },
};
const b2b110 = B2B110_KT[lang] || B2B110_KT.en;
const b2b110Pad = (s) => (s || "").replace(/\/+$/, "");
const b2b110Toon = huidig === "kleuren" || b2b110Pad(Astro.url.pathname) === b2b110Pad(localizePath("/gratis-kleurentest/", lang));''',
  "B2B-110: zakelijke vervolgstap")
patch(G,
  r'(<section class="bg-soft gt-sectie">)',
  r'''{b2b110Toon && (
<section class="b2b110-kt"><div class="wrap" style="display:block">
  <div class="b2b110-box">
    <div>
      <div class="eyebrow">{b2b110.eye}</div>
      <h2 class="section-title">{b2b110.kop}</h2>
      <p>{b2b110.tekst}</p>
    </div>
    <a href={demoPath(lang)} class="btn btn-primary" data-b2b="kleurentest">{b2b110.knop} &rarr;</a>
  </div>
</div></section>
)}
\1''',
  'class="b2b110-kt"')
add_style(G, "B2B-110 kleurentest",
  ".b2b110-kt{padding-top:36px;padding-bottom:10px}\n"
  ".b2b110-box{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:16px 28px;"
  "background:#fff;border:1px solid var(--line);border-left:6px solid var(--accent, #E8692C);border-radius:var(--radius);padding:24px 28px}\n"
  ".b2b110-box p{max-width:720px;margin:6px 0 0;color:var(--muted)}\n"
  ".b2b110-box .section-title{margin:4px 0 0}")

# 3. EN typology: title en meta (niet fataal)
OUD_T = "Typology test | Discover your colour type in minutes"
NIEUW_T = "Typology test for selection and teams | Jung colour types"
OUD_D = "Take the Jung-based Typology test and discover your behavioural style in about 10 minutes using four colour types."
NIEUW_D = "Jung-based Typology test with four colour types. Use it in selection, team development and coaching, with a clear report in about 10 minutes."
hits = [p for p in pathlib.Path("src").rglob("*") if p.is_file() and p.suffix in (".js",".ts",".json",".astro",".md",".mdx") and OUD_T in p.read_text(encoding="utf-8", errors="ignore")]
if len(hits) == 1 and hits[0].read_text(encoding="utf-8").count(OUD_T) == 1:
    p = hits[0]; t = p.read_text(encoding="utf-8").replace(OUD_T, NIEUW_T)
    if t.count(OUD_D) == 1: t = t.replace(OUD_D, NIEUW_D)
    p.write_text(t, encoding="utf-8"); print(f"  aangepast: {p} [EN typology title/meta]")
elif any(NIEUW_T in p.read_text(encoding="utf-8", errors="ignore") for p in pathlib.Path("src").rglob("*.js")):
    print("  al aanwezig: EN typology title")
else:
    print(f"  overgeslagen: EN typology title ({len(hits)} bestanden met de oude title)")

if fail:
    print("\nSTOP, niet alles paste:"); [print("  " + f) for f in fail]; sys.exit(1)
PY

echo; echo "== Diff =="; git --no-pager diff --stat; git --no-pager diff | head -160

echo; echo "== Build =="
if [ ! -d node_modules ]; then ln -s "$REPO/node_modules" node_modules 2>/dev/null || npm ci --silent; fi
npm run build --silent > /tmp/build-110.log 2>&1 || { echo "Build mislukt, zie /tmp/build-110.log"; tail -30 /tmp/build-110.log; exit 1; }
echo "Build ok."

echo; echo "== Controle in dist =="
grep -q "b2b-hero-strip" dist/voorbereiding/index.html && echo "  demobalk staat op /voorbereiding/" || { echo "  demobalk NIET gevonden op /voorbereiding/"; exit 1; }
grep -q "b2b110-box" dist/gratis-kleurentest/index.html && echo "  vervolgstap staat op /gratis-kleurentest/" || { echo "  vervolgstap NIET gevonden op /gratis-kleurentest/"; exit 1; }
if grep -q "b2b110-box" dist/oefentest/index.html 2>/dev/null; then echo "  LET OP: vervolgstap staat ook op /oefentest/ (niet de bedoeling)"; exit 1; fi
grep -q "Typology test for selection" dist/en/assessments/typology/index.html 2>/dev/null && echo "  EN typology title aangepast" || echo "  EN typology title ongewijzigd (zie hierboven)"

if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A
git commit -q -m "B2B-vervolgstappen: demobalk op /voorbereiding/, zakelijke vervolgstap onder de kleurentest, EN typology title (patch 110)"
git push origin "$BR:main"
echo; echo "Gepusht naar main. Controleer na de deploy:"
echo "  1. hrmforce.com/voorbereiding/: onder de kop staat de balk met 'Plan een gratis demo'."
echo "  2. hrmforce.com/gratis-kleurentest/: onder de test staat 'Kleurentypen inzetten voor je team?'."
echo "  3. hrmforce.com/en/assessments/typology/: nieuwe title in het browsertabblad."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
