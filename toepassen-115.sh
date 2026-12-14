#!/usr/bin/env bash
# toepassen-115.sh  (hrmforce-site, 16 november 2026)
# Uit het marketingdashboard van week 46 (besluit Floor 16 nov).
#
# Wat dit script doet:
#  (GITP heeft al een vergelijkingspagina: /vergelijking/gitp/; geen wijziging.)
#  2. Nieuwe pagina /vergelijking/hellotest/ (alle 6 talen): hrmforce als alternatief voor Hellotest.
#     Hellotest is een oefensite voor sollicitanten, geen testleverancier; neutraal zo beschreven.
#  3. Het pad (6 talen) toegevoegd aan EXTRA in src/data/valid-paths.js (taalwisselaar, link-opschoner).
#  4. EN typology: metaTitle en metaDescription zakelijker (src/data/assessments-i18n.js).
#
# Werkwijze (zoals 114): eigen git worktree op origin/main; dependencies in de worktree als
# /workspaces/hrmforce-site geen node_modules heeft; alleen de gewijzigde bestanden committen.
# Gebruik:  bash toepassen-115.sh          (toont de diff en vraagt om bevestiging, antwoord j)
#           bash toepassen-115.sh --ja     (zonder vraag pushen)
set -euo pipefail

REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-115
BR=patch-115
FILES="src/data/vergelijking-content.js src/data/valid-paths.js src/data/assessments-i18n.js"

cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PY'
import json, pathlib, sys
fail = []

# ---------- 1 + 2: vergelijkingspagina's ----------
p = pathlib.Path("src/data/vergelijking-content.js"); t = p.read_text(encoding="utf-8")
NIEUW = {
 "hellotest": {"name": "Hellotest", "intro": {
  "nl": "Hellotest is een Nederlandse oefensite waar sollicitanten zich voorbereiden op capaciteitentests en assessments van andere testleveranciers. Het is zelf geen testleverancier voor werkgevers. hrmforce levert de gevalideerde tests en assessments die werkgevers inzetten bij selectie en ontwikkeling, en biedt kandidaten daarnaast gratis oefentests en een gratis oefen-assessment.",
  "en": "Hellotest is a Dutch practice site where job applicants prepare for aptitude tests and assessments from other test publishers. It is not a test publisher for employers itself. hrmforce supplies the validated tests and assessments that employers use for selection and development, and also offers candidates free practice tests and a free practice assessment.",
  "de": "Hellotest ist eine niederländische Übungsseite, auf der sich Bewerber auf Eignungstests und Assessments anderer Testanbieter vorbereiten. Selbst ist es kein Testanbieter für Arbeitgeber. hrmforce liefert die validierten Tests und Assessments, die Arbeitgeber für Auswahl und Entwicklung einsetzen, und bietet Kandidaten zusätzlich kostenlose Übungstests und ein kostenloses Übungs-Assessment.",
  "fr": "Hellotest est un site néerlandais d'entraînement où les candidats se préparent aux tests d'aptitude et aux assessments d'autres éditeurs. Ce n'est pas lui-même un éditeur de tests pour les employeurs. hrmforce fournit les tests et assessments validés que les employeurs utilisent pour la sélection et le développement, et propose aussi aux candidats des tests d'entraînement et un assessment d'entraînement gratuits.",
  "es": "Hellotest es un sitio neerlandés de práctica donde los candidatos se preparan para pruebas de aptitud y assessments de otros proveedores. No es en sí un proveedor de pruebas para empleadores. hrmforce suministra las pruebas y los assessments validados que los empleadores usan en selección y desarrollo, y ofrece además a los candidatos pruebas de práctica y un assessment de práctica gratuitos.",
  "ro": "Hellotest este un site olandez de exersare unde candidații se pregătesc pentru testele de aptitudini și evaluările altor furnizori. Nu este el însuși un furnizor de teste pentru angajatori. hrmforce furnizează testele și evaluările validate pe care angajatorii le folosesc în selecție și dezvoltare și oferă candidaților și teste de exersare gratuite și o evaluare de exersare gratuită."}},
}
anker = '\n "selection-lab": {'
if '"hellotest": {' in t:
    print("  al aanwezig: vergelijking hellotest")
elif t.count(anker) != 1:
    fail.append(f"vergelijking-content.js: anker selection-lab {t.count(anker)} keer gevonden (verwacht 1)")
else:
    blok = ""
    for slug, d in NIEUW.items():
        body = json.dumps(d, ensure_ascii=False, indent=1)
        body = "\n".join(" " + l if i else l for i, l in enumerate(body.split("\n")))
        blok += f'\n "{slug}": {body},'
    t = t.replace(anker, blok + anker)
    p.write_text(t, encoding="utf-8"); print("  aangepast: vergelijking-content.js [hellotest]")

# ---------- 3: valid-paths ----------
p = pathlib.Path("src/data/valid-paths.js"); t = p.read_text(encoding="utf-8")
anker = "const EXTRA = ["
paden = []
for slug in ("hellotest",):
    paden += [f"/vergelijking/{slug}/"] + [f"/{l}/vergelijking/{slug}/" for l in ("en","de","fr","es","ro")]
if '"/vergelijking/hellotest/"' in t:
    print("  al aanwezig: valid-paths")
elif t.count(anker) != 1:
    fail.append(f"valid-paths.js: anker EXTRA {t.count(anker)} keer gevonden (verwacht 1)")
else:
    t = t.replace(anker, anker + ",".join(json.dumps(x) for x in paden) + ",")
    p.write_text(t, encoding="utf-8"); print("  aangepast: valid-paths.js [6 paden]")

# ---------- 4: EN typology ----------
p = pathlib.Path("src/data/assessments-i18n.js"); t = p.read_text(encoding="utf-8")
WISSEL = [
 ('metaTitle: "Typology test | Discover your colour type in minutes"',
  'metaTitle: "Typology test | Jung colour types for selection and teams | hrmforce"'),
 ('metaDescription: "Take the Jung-based Typology test and discover your behavioural style in about 10 minutes using four colour types."',
  'metaDescription: "Typology questionnaire based on Jung: map behavioural styles with four colour types in about 10 minutes, for selection, team development and coaching."'),
]
for oud, nieuw in WISSEL:
    if nieuw in t: print("  al aanwezig: typology"); continue
    if t.count(oud) != 1:
        fail.append(f"assessments-i18n.js: '{oud[:40]}...' {t.count(oud)} keer gevonden (verwacht 1)"); continue
    t = t.replace(oud, nieuw)
p.write_text(t, encoding="utf-8"); print("  aangepast: assessments-i18n.js [EN typology title en meta]")

if fail:
    print("\nSTOP, niet alles paste:"); [print("  " + f) for f in fail]; sys.exit(1)
PY

node -e "import('./src/data/vergelijking-content.js').then(m=>{const k=Object.keys(m.COMPETITORS);if(!k.includes('hellotest'))process.exit(1);console.log('  COMPETITORS ok: '+k.length+' aanbieders')})" \
  || echo "  (let op: COMPETITORS-check met node niet gelukt; de build controleert het hieronder)"

echo; echo "== Diff =="; git --no-pager diff --stat

echo; echo "== Build =="
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund; }; fi
npm run build --silent > /tmp/build-115.log 2>&1 || { echo "Build mislukt, zie /tmp/build-115.log"; tail -30 /tmp/build-115.log; exit 1; }
echo "Build ok."

echo; echo "== Controle in dist =="
for f in dist/vergelijking/hellotest/index.html dist/en/vergelijking/hellotest/index.html dist/vergelijking/gitp/index.html; do
  [ -f "$f" ] && echo "  ok: $f" || { echo "  ONTBREEKT: $f"; exit 1; }
done
grep -q "alternatief voor Hellotest" dist/vergelijking/hellotest/index.html && echo "  kop Hellotest ok" || { echo "  kop Hellotest ontbreekt"; exit 1; }
grep -q "Jung colour types for selection" dist/en/assessments/typology/index.html && echo "  EN typology title aangepast" || { echo "  EN typology title NIET aangepast"; exit 1; }

if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add $FILES
git commit -q -m "Vergelijking: hrmforce als alternatief voor Hellotest, EN typology title (patch 115)"
git push origin "$BR:main"
echo; echo "Gepusht naar main. Controleer na de deploy (ca. 5 tot 10 minuten):"
echo "  hrmforce.com/vergelijking/hellotest/"
echo "  hrmforce.com/en/assessments/typology/ (title in het tabblad)"
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
