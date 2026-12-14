#!/usr/bin/env bash
# toepassen-143.sh  (hrmforce-site, 9 december 2026)
# Akkoord Floor 9 dec ("stap 2 toevoegen", niet in het hoofdmenu):
#  Nieuwe pagina's /advies/assessmentbureau/, /advies/reorganisatie-assessment/,
#  /advies/kleurentest-voor-teams/ en /vergelijking/testgroup/, in alle talen.
#  Gelinkt vanaf /advies/ (en de vergelijkingen via /vergelijking/), niet vanuit het menu.
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-143
BR=patch-143
TALEN="pl da sv it pt tr fi nb el cs uk hu lt bg sk sl et lv hr sr ru"
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -c >/dev/null "(patch 143)"; then echo "STOP: patch 143 staat al op main"; exit 1; fi
git log origin/main --oneline | grep -c >/dev/null "(patch 142)" || { echo "STOP: eerst patch 142 op main"; exit 1; }
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"
python3 - <<'PYIN'
import pathlib, re, sys
fail = []
def lees(p): return pathlib.Path(p).read_text(encoding="utf-8")
def schrijf(p, t): pathlib.Path(p).write_text(t, encoding="utf-8"); print("  aangepast:", p)
def vervang(t, oud, nieuw, label):
    c = t.count(oud)
    if c != 1: fail.append(f"{label}: {c}x gevonden"); return t
    return t.replace(oud, nieuw)

# ---------- 1. Drie nieuwe adviespagina's (NL; andere talen via DeepL) ----------
P = "src/data/advies-detail.js"; t = lees(P)
if 'slug: "assessmentbureau"' not in t:
    nieuw = r'''  // Patch 143 (9 dec 2026, akkoord Floor): nieuwe hoofdpagina's, niet in het hoofdmenu.
  {
    slug: "assessmentbureau",
    image: "/media/stock/pexels-3184360.webp",
    title: "Assessmentbureau",
    metaTitle: "Assessmentbureau: online assessments met begeleiding | hrmforce",
    metaDescription: "Een assessmentbureau met gevalideerde online assessments, NIP-psychologen en een eigen portal. Voor selectie, ontwikkeling en teams, in 29 taalversies.",
    intro: [
      "Zoek je een assessmentbureau? Dan wil je een betrouwbaar oordeel over een kandidaat of medewerker, snel en onderbouwd. hrmforce combineert gevalideerde online assessments met begeleiding door ervaren adviseurs en NIP-geregistreerde psychologen.",
      "Je kiest zelf hoeveel je uitbesteedt: van losse afname via de shop tot een volledig traject met interview, simulaties en persoonlijke terugkoppeling.",
    ],
    body: [
      "Wat doet een assessmentbureau? Een assessmentbureau meet met tests, vragenlijsten en gesprekken hoe goed iemand past bij een functie of waar ontwikkelkansen liggen. De uitkomst is een rapport met een onderbouwd advies voor selectie, ontwikkeling of loopbaan.",
      "Online of op locatie. De meeste trajecten starten online: kandidaten vullen de vragenlijsten in hun eigen taal in. Waar nodig volgen een interview, een rollenspel of een praktijksimulatie met een getrainde acteur, en een persoonlijke terugkoppeling.",
      "Zelf doen of uitbesteden. Met een eigen hrmforce-portal nodig je kandidaten zelf uit en lees je de rapporten direct. Wil je een onafhankelijk oordeel, dan neemt een adviseur van hrmforce het traject over, van functieprofiel tot eindadvies.",
      "Kwaliteit en privacy. De instrumenten zijn wetenschappelijk onderbouwd en gereviewd door NIP-geregistreerde psychologen. Gegevens blijven binnen de EU en je legt de afspraken vast in een verwerkersovereenkomst.",
    ],
    bullets: [
      "Gevalideerde assessments voor selectie, ontwikkeling en teams",
      "Begeleiding door ervaren adviseurs en NIP-psychologen",
      "Online in 29 taalversies, waar nodig met interview en simulatie",
      "Van losse afname tot een volledig uitbesteed traject",
      "Gegevens binnen de EU, met verwerkersovereenkomst",
    ],
    cta: "Bespreek je assessmentvraag",
  },
  {
    slug: "reorganisatie-assessment",
    image: "/media/stock/pexels-3183150.webp",
    title: "Reorganisatie-assessment",
    metaTitle: "Reorganisatie-assessment: objectief herplaatsen | hrmforce",
    metaDescription: "Bij een reorganisatie objectief en uitlegbaar plaatsen? Een reorganisatie-assessment brengt competenties, capaciteiten en drijfveren in kaart.",
    intro: [
      "Bij een reorganisatie worden functies opnieuw bezet. Medewerkers en ondernemingsraad willen dat dit eerlijk en uitlegbaar gebeurt. Een reorganisatie-assessment geeft een objectief beeld van wie past bij welke nieuwe rol.",
      "hrmforce stelt het traject samen op basis van de nieuwe functieprofielen en zorgt voor een zorgvuldige terugkoppeling aan iedere deelnemer.",
    ],
    body: [
      "Van nieuwe functieprofielen naar meetplan. We vertalen de nieuwe functies naar competenties en kiezen daar de passende instrumenten bij, bijvoorbeeld een persoonlijkheidsvragenlijst, een capaciteitentest en een drijfverentest.",
      "Eerlijk en uitlegbaar. Iedere medewerker doorloopt hetzelfde traject en wordt vergeleken met een passende normgroep. Zo onderbouw je plaatsingsbesluiten en kun je ze toelichten aan medewerkers en de ondernemingsraad.",
      "Zorgvuldige terugkoppeling. Medewerkers krijgen hun uitkomsten eerst zelf te zien en te horen, ook als ze niet in de gewenste functie terechtkomen. Het rapport bevat ontwikkeltips die bruikbaar blijven, binnen of buiten de organisatie.",
      "Ook voor mobiliteit en loopbaan. Dezelfde uitkomsten helpen bij interne mobiliteit, loopbaangesprekken en een eventueel vervolgtraject buiten de organisatie.",
    ],
    bullets: [
      "Objectieve basis voor plaatsingsbesluiten",
      "Gelijke behandeling van alle medewerkers",
      "Uitlegbaar richting medewerkers en ondernemingsraad",
      "Afgestemd op de nieuwe functieprofielen",
      "Ontwikkeltips voor iedere deelnemer",
    ],
    cta: "Bespreek je reorganisatie",
  },
  {
    slug: "kleurentest-voor-teams",
    image: "/media/stock/pexels-1367271.webp",
    title: "Kleurentest voor teams",
    metaTitle: "Kleurentest voor teams: samenwerking in kaart | hrmforce",
    metaDescription: "Een kleurentest voor je hele team: zie hoe collega's communiceren en samenwerken, en bespreek het in een teamsessie. Op basis van de typologie van Jung.",
    intro: [
      "Een kleurentest is een toegankelijke manier om verschillen in een team bespreekbaar te maken. Ieder teamlid krijgt een eigen kleurprofiel, en samen zie je hoe het team is samengesteld.",
      "Voor werkgevers zetten we de kleurentest in als teaminstrument: met een teamoverzicht, een begeleide sessie en concrete afspraken over samenwerken.",
    ],
    body: [
      "Zo werkt het. Teamleden vullen online een korte vragenlijst in, gebaseerd op de typologie van Jung. Ieder krijgt een persoonlijk profiel; de leidinggevende krijgt een overzicht van de verdeling in het team.",
      "Van profiel naar gesprek. De kleuren geven een gemeenschappelijke taal: wie wil eerst de feiten, wie zoekt verbinding, wie wil snel beslissen. In een teamsessie vertaal je dat naar afspraken over overleg, feedback en taakverdeling.",
      "Verder dan vier kleuren. Wil je dieper inzicht, bijvoorbeeld in teamrollen of in de vijf lagen waarop teams vastlopen, dan combineer je de kleurentest met een teamanalyse of de Lencioni teamscan.",
      "Probeer het eerst zelf. Met de gratis kleurentest op onze site ontdek je je eigen kleur. Voor een team gebruik je de zakelijke versie met teamoverzicht.",
    ],
    bullets: [
      "Toegankelijke start voor een teamgesprek",
      "Persoonlijk profiel voor ieder teamlid",
      "Teamoverzicht voor de leidinggevende",
      "Gemeenschappelijke taal voor samenwerken",
      "Uit te breiden met teamanalyse of Lencioni teamscan",
    ],
    cta: "Plan een teamsessie",
  },
];

// { nl: [...], en: [...], de: [...], ... } Gebruik adviesDetailVoor(taal).'''
    t = vervang(t, '];\n\n// { nl: [...], en: [...], de: [...], ... } Gebruik adviesDetailVoor(taal).', nieuw, P)
    schrijf(P, t)

# ---------- 2. Links vanaf de adviespagina (niet in het hoofdmenu, besluit Floor) ----------
P = "src/data/advies-hub.js"; t = lees(P)
if '/advies/assessmentbureau/' not in t:
    t = vervang(t, '        { h: "Medezeggenschap", icon: "grid", p: "Ondersteuning bij OR- en medezeggenschapstrajecten, van selectie van leden tot ontwikkeling van het orgaan als geheel.", href: "/advies/medezeggenschap/", cta: "Meer over medezeggenschap" },',
        '''        { h: "Medezeggenschap", icon: "grid", p: "Ondersteuning bij OR- en medezeggenschapstrajecten, van selectie van leden tot ontwikkeling van het orgaan als geheel.", href: "/advies/medezeggenschap/", cta: "Meer over medezeggenschap" },
        { h: "Reorganisatie-assessment", icon: "route", p: "Objectief en uitlegbaar herplaatsen bij een reorganisatie, afgestemd op de nieuwe functieprofielen en met zorgvuldige terugkoppeling.", href: "/advies/reorganisatie-assessment/", cta: "Meer over reorganisatie-assessment" },
        { h: "Assessmentbureau", icon: "clip", p: "Gevalideerde online assessments met begeleiding door adviseurs en NIP-psychologen: zelf doen of volledig uitbesteden.", href: "/advies/assessmentbureau/", cta: "Meer over ons als assessmentbureau" },''', P + " medezeggenschap")
    t = vervang(t, '        { h: "Teamtraining", icon: "users", p: "Een sessie met het hele team op basis van de teamanalyse: hoe vul je elkaar aan, waar botst het en welke afspraken maak je daarover.", href: "/advies/team-training/", cta: "Bekijk de teamtraining" },',
        '''        { h: "Teamtraining", icon: "users", p: "Een sessie met het hele team op basis van de teamanalyse: hoe vul je elkaar aan, waar botst het en welke afspraken maak je daarover.", href: "/advies/team-training/", cta: "Bekijk de teamtraining" },
        { h: "Kleurentest voor teams", icon: "users", p: "Een toegankelijke start voor het teamgesprek: ieder teamlid een kleurprofiel, de leidinggevende een teamoverzicht, samen een sessie.", href: "/advies/kleurentest-voor-teams/", cta: "Meer over de kleurentest voor teams" },''', P + " teamtraining")
    schrijf(P, t)

# ---------- 3. Vergelijking met Testgroup ----------
P = "src/data/vergelijking-content.js"; t = lees(P)
if '"testgroup": {' not in t:
    nieuw = ''' "testgroup": {
  "name": "Testgroup",
  "intro": {
   "nl": "Testgroup is een Nederlandse aanbieder van online tests en assessments met een webshop, waar werkgevers losse tests, tegoed of een abonnement afnemen. hrmforce biedt daarnaast ontwikkeling, 360 graden feedback, teamanalyse en matchprofielen op één platform, met begeleiding door NIP-psychologen, 29 taalversies en datahosting binnen de EU.",
   "en": "Testgroup is a Dutch provider of online tests and assessments with a web shop, where employers buy single tests, credits or a subscription. hrmforce also offers development, 360-degree feedback, team analysis and match profiles on one platform, with support from registered (NIP) psychologists, 29 language versions and data hosting within the EU.",
   "de": "Testgroup ist ein niederländischer Anbieter von Online-Tests und Assessments mit Webshop, in dem Arbeitgeber einzelne Tests, Guthaben oder ein Abonnement kaufen. hrmforce bietet zusätzlich Entwicklung, 360-Grad-Feedback, Teamanalyse und Match-Profile auf einer Plattform, begleitet von registrierten (NIP) Psychologen, mit 29 Sprachversionen und Datenhosting in der EU.",
   "fr": "Testgroup est un fournisseur néerlandais de tests et d'assessments en ligne avec une boutique en ligne, où les employeurs achètent des tests à l'unité, des crédits ou un abonnement. hrmforce propose en plus le développement, le feedback à 360 degrés, l'analyse d'équipe et les profils de correspondance sur une seule plateforme, avec l'appui de psychologues enregistrés (NIP), 29 versions linguistiques et un hébergement des données dans l'UE.",
   "es": "Testgroup es un proveedor neerlandés de pruebas y assessments online con una tienda web, donde los empleadores compran pruebas sueltas, créditos o una suscripción. hrmforce ofrece además desarrollo, feedback 360 grados, análisis de equipo y perfiles de coincidencia en una sola plataforma, con el apoyo de psicólogos registrados (NIP), 29 versiones de idioma y alojamiento de datos dentro de la UE.",
   "ro": "Testgroup este un furnizor olandez de teste și evaluări online cu un magazin web, de unde angajatorii cumpără teste individuale, credite sau un abonament. hrmforce oferă în plus dezvoltare, feedback 360 de grade, analiză de echipă și profiluri de potrivire pe o singură platformă, cu sprijinul psihologilor înregistrați (NIP), 29 de versiuni lingvistice și găzduirea datelor în UE."
  }
 },
 "equalture": {'''
    t = vervang(t, ' "equalture": {', nieuw, P)
    schrijf(P, t)

# ---------- 4. Geldige paden (taalwisselaar en link-opschoner) ----------
P = "src/data/valid-paths.js"; t = lees(P)
if '/vergelijking/testgroup/' not in t:
    paden = []
    for basis in ["/vergelijking/testgroup/", "/advies/assessmentbureau/", "/advies/reorganisatie-assessment/", "/advies/kleurentest-voor-teams/"]:
        paden += [basis] + [f"/{l}{basis}" for l in ["en", "de", "fr", "es", "ro"]]
    t = vervang(t, 'const EXTRA = ["/werkgevers/",', 'const EXTRA = ["/werkgevers/",' + ",".join(f'"{p}"' for p in paden) + ",", P)
    schrijf(P, t)

if fail:
    print("FOUT:", *fail, sep="\n  "); sys.exit(1)
print("Python-patch klaar.")
PYIN
echo; echo "== DeepL =="
[ -n "${DEEPL_API_KEY:-}" ] || { echo "STOP: DEEPL_API_KEY ontbreekt in de Codespace"; exit 1; }
for F in advies-detail.js advies-hub.js; do
  HSF_ONLY=$F node scripts/hsf-translate-content.mjs en de fr es ro $TALEN > /tmp/deepl-143-$F.log 2>&1 || { echo "DeepL mislukt voor $F"; tail -20 /tmp/deepl-143-$F.log; exit 1; }
  echo "  $F: $(tail -1 /tmp/deepl-143-$F.log)"
done
HSF_ONLY=vergelijking-content.js node scripts/hsf-translate-content.mjs $TALEN > /tmp/deepl-143-v.log 2>&1 || { echo "DeepL mislukt voor vergelijking"; tail -20 /tmp/deepl-143-v.log; exit 1; }
echo "  vergelijking-content.js: $(tail -1 /tmp/deepl-143-v.log)"
grep -q '"Kleurentest voor teams"' src/data/translations-content/en.json && echo "  vertaling en ok" || { echo "  vertaling en ontbreekt"; exit 1; }
echo; echo "== Diff =="; git --no-pager diff --stat | tail -4
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { npm ci --no-audit --no-fund >/tmp/npm-143.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-143.log 2>&1 || { echo "Build mislukt, zie /tmp/build-143.log"; tail -30 /tmp/build-143.log; exit 1; }
echo "Build ok."
ok() { if grep -q "$2" "$1" 2>/dev/null; then echo "  ok: $3"; else echo "  FOUT: $3 ($1)"; exit 1; fi; }
niet() { if grep -q "$2" "$1" 2>/dev/null; then echo "  FOUT: $3 ($1)"; exit 1; else echo "  ok: $3"; fi; }
ok dist/advies/assessmentbureau/index.html 'Assessmentbureau' "pagina assessmentbureau"
ok dist/advies/reorganisatie-assessment/index.html 'Reorganisatie-assessment' "pagina reorganisatie-assessment"
ok dist/advies/kleurentest-voor-teams/index.html 'Kleurentest voor teams' "pagina kleurentest voor teams"
ok dist/vergelijking/testgroup/index.html 'Testgroup' "vergelijking testgroup"
ok dist/de/vergelijking/testgroup/index.html 'Testgroup' "vergelijking testgroup DE"
ok dist/en/advies/assessmentbureau/index.html 'assessment' "pagina assessmentbureau EN"
niet dist/en/advies/assessmentbureau/index.html 'Zoek je een assessmentbureau' "EN vertaald"
niet dist/sv/advies/kleurentest-voor-teams/index.html 'Teamleden vullen online' "SV vertaald"
ok dist/advies/index.html '/advies/kleurentest-voor-teams/' "link vanaf /advies/"
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add src/data/advies-detail.js src/data/advies-hub.js src/data/vergelijking-content.js src/data/valid-paths.js src/data/translations-content/
git commit -q -m "Week 50: nieuwe pagina's assessmentbureau, reorganisatie-assessment, kleurentest voor teams en vergelijking Testgroup, alle talen (patch 143)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy controleert Claude de pagina's live."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
