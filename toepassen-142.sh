#!/usr/bin/env bash
# toepassen-142.sh  (hrmforce-site, 9 december 2026)
# Akkoord Floor 9 dec ("stap 1 uitvoeren", "stap 5 aanpassen", "stap 6"):
#  Kannibalisatie: elk kennisartikel linkt naar de hoofdpagina van zijn cluster;
#   het artikel over het ontwikkelassessment mikt op de vraag (eigen H1 en title);
#   Big Five krijgt een eigen title (de algemene term is voor /persoonlijkheidstest/);
#   kruislinks leiderschapstest <-> executive assessment en Big Five -> persoonlijkheidstest;
#   /assessment-overzicht/ krijgt een eigen titel en H1.
#  Tarieven: positionering past bij de keuze "minder dan 25".
#  Roemeens: nieuwe artikelen in het Engels in het overzicht en op de homepage;
#   een artikel dat in een taal (nog) niet bestaat verwijst tijdelijk naar /en/.
#  nl, en, de, fr, es, ro met de hand; de andere 21 talen via DeepL.
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-142
BR=patch-142
TALEN="pl da sv it pt tr fi nb el cs uk hu lt bg sk sl et lv hr sr ru"
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -q "(patch 142)"; then echo "STOP: patch 142 staat al op main"; exit 1; fi
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"
python3 - <<'PYIN'
import pathlib, re, sys
fail = []
def lees(p): return pathlib.Path(p).read_text(encoding="utf-8")
def schrijf(p, t): pathlib.Path(p).write_text(t, encoding="utf-8"); print("  aangepast:", p)
def vervang(t, oud, nieuw, label, n=1):
    c = t.count(oud)
    if c != n: fail.append(f"{label}: {c}x gevonden (verwacht {n})"); return t
    return t.replace(oud, nieuw)

NIEUW = {}  # pad -> inhoud, wordt door het shellscript gevuld
NIEUW = {"src/lib/kc-cluster.js": "// Patch 142: clusterindeling van het kenniscentrum (variant C) als gedeelde module,\n// zodat ook de artikelpagina weet bij welke hoofdpagina een artikel hoort.\nexport const CLUSTERS = [\n  { key: \"nieuws\", kw: [\"- week\", \"wekelijkse update\", \"in hrmforce\", \"hrmforce portal\", \"nieuw in\", \"release\", \"update\", \"lancering\", \"white label\", \"superuser\", \"facturatie\", \"authenticatie\", \"kandidatenaccount\", \"rapportagepublicatie\", \"new in\", \"neu in\", \"nouveau\", \"novedad\"] },\n  { key: \"kandidaten\", kw: [\"oefentest\", \"oefenen\", \"oefen-assessment\", \"oefenvragen\", \"voorbereid\", \"slagen\", \"hoe maak je\", \"hoe bereid\", \" iq \", \" iq-\", \"mbti\", \"16 types\", \"16 persoonlijkheid\", \"kleurentest\", \"kleuren test\", \"enneagram\", \"studiekeuze\", \"beroepskeuze\", \"jouw persoonlijkheid\", \"practice test\", \"prepare for\", \"study choice\", \"üben\", \"vorbereit\", \"studienwahl\", \"préparer\", \"preparar\", \"pregăt\"] },\n  { key: \"kosten\", kw: [\"kost\", \"prijs\", \"tarie\", \"budget\", \"roi\", \"rendement\", \"kiezen\", \"vergelijk\", \"bureau\", \"aanbieder\", \"leverancier\", \"avg\", \"privacy\", \"gdpr\", \"cost\", \"price\", \"pricing\", \"choose\", \"compare\", \"kosten\", \"preis\", \"auswahl eines\", \"coût\", \"prix\", \"coste\", \"precio\", \"cost\", \"preț\"] },\n  { key: \"platform\", kw: [\"online assessment\", \"platform\", \"software\", \"portal\", \"koppeling\", \"integratie\", \" api \", \" ai \", \" ai-\", \"(ai)\", \"kunstmatige\", \"algoritme\", \"digitaal\", \"digitale\", \"tool\", \"integration\", \"plattform\", \"plateforme\", \"plataforma\", \"platformă\"] },\n  { key: \"leiderschap\", kw: [\"leider\", \"leidinggev\", \"management\", \"manager\", \"executive\", \"directie\", \"bestuur\", \"leadership\", \"führ\", \"leader\", \"liderazgo\", \"lider\"] },\n  { key: \"teams\", kw: [\"team\", \"samenwerk\", \"groepsrol\", \"lencioni\", \"belbin\", \"groepsdynamiek\", \"conflict\", \"cultuur\", \"collaborat\", \"zusammenarbeit\", \"équipe\", \"equipo\", \"echip\"] },\n  { key: \"selectie\", kw: [\"selectie\", \"werving\", \"recruit\", \"sollicit\", \"kandidaat\", \"kandidaten\", \"matching\", \"matchprofiel\", \"aanname\", \"vacature\", \"functieprofiel\", \"hire\", \"hiring\", \"selection\", \"auswahl\", \"rekrutier\", \"sélection\", \"recrut\", \"selección\", \"reclut\", \"selecți\"] },\n  { key: \"ontwikkeling\", kw: [\"ontwikkel\", \"360\", \"feedback\", \"coaching\", \"competentie\", \"talent\", \"groei\", \"leren\", \"leerstijl\", \"training\", \"gesprek\", \"beoordel\", \"functioneren\", \"verzuim\", \"veerkracht\", \"welzijn\", \"stress\", \"burn-out\", \"burnout\", \"drijfveer\", \"motivat\", \"engagement\", \"betrokkenheid\", \"development\", \"learning\", \"entwicklung\", \"développement\", \"desarrollo\", \"dezvoltare\"] },\n];\nexport const DOMEINEN = [\n  { key: \"feedback360\", kw: [\"360\", \"feedback\"] },\n  { key: \"capaciteiten\", kw: [\"capaciteit\", \"cognit\", \"intelligentie\", \" iq \", \" iq-\", \"abstract\", \"numeriek\", \"verbaal\", \"redeneer\", \"ability\", \"aptitude\", \"fähigkeit\", \"cognici\", \"cogniți\"] },\n  { key: \"drijfveren\", kw: [\"drijfveer\", \"drijfveren\", \"motivat\", \"waarden\", \"engagement\", \"drives\", \"antrieb\", \"motivaci\", \"motivați\"] },\n  { key: \"competenties\", kw: [\"competentie\", \"competenc\", \"kompetenz\", \"vaardighe\", \"skills\"] },\n  { key: \"persoonlijkheid\", kw: [\"persoonlijk\", \"big five\", \"big 5\", \"big fifty\", \"disc\", \"karakter\", \"temperament\", \"typolog\", \"jung\", \"kleuren\", \"personality\", \"persönlich\", \"personnalit\", \"personalidad\", \"personalitate\"] },\n  { key: \"welzijn\", kw: [\"veerkracht\", \"stress\", \"burn-out\", \"burnout\", \"vitaliteit\", \"verzuim\", \"welzijn\", \"mentale\", \"resilien\", \"wellbeing\", \"well-being\"] },\n];\n// Hoofdpagina per cluster: elk cluster linkt naar de pagina met koopintentie.\nexport const HUBS = { selectie: \"/advies/selectie-assessment/\", ontwikkeling: \"/assessments/ontwikkelassessment/\", leiderschap: \"/advies/executive-assessment/\", teams: \"/assessments/teamanalyse/\", kosten: \"/tarieven/\", platform: \"/online-assessments/\", kandidaten: \"/voorbereiding/\" };\nfunction kies(lijst, tekst, standaard) {\n  const s = (tekst || \"\").toLowerCase();\n  for (const c of lijst) if (c.kw.some((k) => s.includes(k))) return c.key;\n  return standaard;\n}\nexport const domeinVan = (a) => kies(DOMEINEN, a.title, \"\");\n// Zonder treffer beslist het meetdomein: competenties, drijfveren, 360 en welzijn\n// horen bij ontwikkeling, de rest bij selectie.\nexport const clusterVan = (a) => kies(CLUSTERS, \" \" + (a.title || \"\") + \" \" + String(a.path || \"\").replace(/[-/]/g, \" \") + \" \", [\"competenties\", \"drijfveren\", \"feedback360\", \"welzijn\"].includes(domeinVan(a)) ? \"ontwikkeling\" : \"selectie\");\n", "src/components/Kruislink142.astro": "---\n// Patch 142: kruislink tussen pagina's die op elkaar lijken (kannibalisatie).\n// Elke pagina mikt op een eigen zoekvraag en verwijst naar de andere.\nimport { kruislinksContent } from \"../data/kruislinks-content.js\";\nimport { localizeExisting } from \"../i18n/utils.js\";\nimport validPaths from \"../data/valid-paths.js\";\nconst { pad, lang = \"nl\" } = Astro.props;\nconst DOEL = {\n  \"/assessments/leiderschapstest/\": \"/advies/executive-assessment/\",\n  \"/advies/executive-assessment/\": \"/assessments/leiderschapstest/\",\n  \"/assessments/big-five/\": \"/persoonlijkheidstest/\",\n};\n// /persoonlijkheidstest/ bestaat alleen in het Nederlands.\nconst ALLEEN_NL = new Set([\"/assessments/big-five/\"]);\nconst t = (kruislinksContent[lang] || kruislinksContent.en || {})[pad];\nconst doel = DOEL[pad];\nconst toon = !!(t && doel && (!ALLEEN_NL.has(pad) || lang === \"nl\"));\nconst href = toon ? (lang === \"nl\" ? doel : localizeExisting(doel, lang, validPaths)) : \"\";\n---\n{toon && (\n  <section class=\"kl142\" data-b2b=\"kruislink\">\n    <div class=\"wrap\">\n      <p>{t.tekst}</p>\n      <a class=\"btn btn-light\" href={href}>{t.knop} &rarr;</a>\n    </div>\n  </section>\n)}\n<style>\n  .kl142 { background: #f4f7fb; border-top: 1px solid #e3e9f2; border-bottom: 1px solid #e3e9f2; }\n  .kl142 .wrap { display: flex; align-items: center; justify-content: space-between; gap: 18px; flex-wrap: wrap; padding-top: 22px; padding-bottom: 22px; }\n  .kl142 p { margin: 0; font-size: 16px; color: #1b3a6b; max-width: 720px; }\n</style>\n", "src/data/kruislinks-content.js": "// Patch 142: teksten voor de kruislinks tussen pagina's die op elkaar lijken.\n// NL is leidend; en, de, fr, es en ro met de hand; de andere talen via DeepL.\nimport { vulAan } from \"./vertaal-inhoud.js\";\n\nexport const kruislinksContent = {\n  nl: {\n    \"/assessments/leiderschapstest/\": { tekst: \"Gaat het om een benoeming in directie of senior management? Dan is een executive assessment op maat vaak de betere keuze.\", knop: \"Bekijk het executive assessment\" },\n    \"/advies/executive-assessment/\": { tekst: \"Zoek je een online leiderschapstest voor leidinggevenden, zonder maatwerktraject?\", knop: \"Bekijk de leiderschapstest\" },\n    \"/assessments/big-five/\": { tekst: \"Twijfel je welke persoonlijkheidstest bij jouw vraag past? Vergelijk de Big Five met DISC en andere tests.\", knop: \"Persoonlijkheidstests vergelijken\" },\n  },\n  en: {\n    \"/assessments/leiderschapstest/\": { tekst: \"Appointing someone to a board or senior management role? A tailored executive assessment is often the better choice.\", knop: \"See the executive assessment\" },\n    \"/advies/executive-assessment/\": { tekst: \"Looking for an online leadership test for managers, without a tailored programme?\", knop: \"See the leadership test\" },\n  },\n  de: {\n    \"/assessments/leiderschapstest/\": { tekst: \"Geht es um eine Besetzung in Geschäftsführung oder oberem Management? Dann ist ein maßgeschneidertes Executive Assessment oft die bessere Wahl.\", knop: \"Zum Executive Assessment\" },\n    \"/advies/executive-assessment/\": { tekst: \"Sie suchen einen Online-Führungstest für Führungskräfte, ohne maßgeschneidertes Programm?\", knop: \"Zum Führungstest\" },\n  },\n  fr: {\n    \"/assessments/leiderschapstest/\": { tekst: \"Il s'agit d'une nomination à la direction ou au management supérieur ? Un executive assessment sur mesure est alors souvent le meilleur choix.\", knop: \"Voir l'executive assessment\" },\n    \"/advies/executive-assessment/\": { tekst: \"Vous cherchez un test de leadership en ligne pour vos managers, sans programme sur mesure ?\", knop: \"Voir le test de leadership\" },\n  },\n  es: {\n    \"/assessments/leiderschapstest/\": { tekst: \"¿Se trata de un nombramiento en la dirección o la alta gerencia? Entonces un executive assessment a medida suele ser la mejor opción.\", knop: \"Ver el executive assessment\" },\n    \"/advies/executive-assessment/\": { tekst: \"¿Busca un test de liderazgo online para mandos, sin un programa a medida?\", knop: \"Ver el test de liderazgo\" },\n  },\n  ro: {\n    \"/assessments/leiderschapstest/\": { tekst: \"Este vorba despre o numire în conducere sau în managementul superior? Atunci un executive assessment personalizat este adesea alegerea mai bună.\", knop: \"Vezi executive assessment\" },\n    \"/advies/executive-assessment/\": { tekst: \"Cauți un test de leadership online pentru manageri, fără un program personalizat?\", knop: \"Vezi testul de leadership\" },\n  },\n};\n\n// Talen zonder eigen tekst worden aangevuld uit translations-content/<taal>.json.\nObject.assign(kruislinksContent, vulAan(kruislinksContent));\n"}
for pad, inhoud in NIEUW.items():
    p = pathlib.Path(pad)
    if p.exists() and p.read_text(encoding="utf-8") == inhoud: print("  al aanwezig:", pad); continue
    p.parent.mkdir(parents=True, exist_ok=True); schrijf(pad, inhoud)

# ---------- 1. Artikelpagina: hublink per cluster en vraag-titel ontwikkelassessment ----------
P = "src/pages/[...path].astro"; t = lees(P)
if "hub142" not in t:
    t = vervang(t, 'import validPaths from "../data/valid-paths.js";',
        'import validPaths from "../data/valid-paths.js";\n// Patch 142: hublink per cluster (variant C).\nimport { clusterVan, HUBS } from "../lib/kc-cluster.js";\nimport { kenniscentrumContent } from "../data/kenniscentrum-content.js";\nimport { localizeExisting } from "../i18n/utils.js";', P + " import")
    t = vervang(t, 'const _seo130 = SEO_130[Astro.url.pathname.replace(/\\/?$/, "/")];',
        '''const _seo130 = SEO_130[Astro.url.pathname.replace(/\\/?$/, "/")];
// Patch 142 (kannibalisatie): het artikel over het ontwikkelassessment mikt op de
// vraag, de pagina /assessments/ontwikkelassessment/ houdt de hoofdterm.
const H1_142 = { nl: "Waarom is een ontwikkelassessment belangrijk?", en: "Why is a development assessment important?", de: "Warum ist ein Entwicklungs-Assessment wichtig?", fr: "Pourquoi un assessment de développement est-il important ?", es: "¿Por qué es importante un assessment de desarrollo?", ro: "De ce este important un assessment de dezvoltare?" };
const _h142 = /ontwikkelassessment-belangrijk\\/?$/.test(String(article.path || "")) ? (H1_142[lang] || null) : null;
// Patch 142: elk kennisartikel linkt naar de hoofdpagina van zijn cluster.
const _kt142 = kenniscentrumContent[lang] || kenniscentrumContent.en || {};
const _cl142 = isKennisbank ? clusterVan({ title: article.title, path: article.path }) : "";
const hub142 = _cl142 && HUBS[_cl142] && _kt142.hubs && _kt142.hubs[_cl142]
  ? { href: localizeExisting(HUBS[_cl142], lang, validPaths), label: _kt142.hubs[_cl142], cl: (_kt142.clusters || {})[_cl142] || "" }
  : null;''', P + " seo130")
    t = vervang(t, '<Base title={_seo130 ? _seo130.title : (_artikel.seoTitle || titel(article.title))} titelExact={!!_seo130 || !!_artikel.seoTitle}',
        '<Base title={_h142 ? _h142 + " | hrmforce" : (_seo130 ? _seo130.title : (_artikel.seoTitle || titel(article.title)))} titelExact={!!_h142 || !!_seo130 || !!_artikel.seoTitle}', P + " Base")
    t = vervang(t, '      <h1>{article.title}</h1>', '      <h1>{_h142 || article.title}</h1>', P + " h1")
    t = vervang(t, '      {isKennisbank && <VoorkeursbronKnop lang={lang} />}',
        '''      {hub142 && (
        <div class="kc-hub142" data-b2b="kc-hub" style="display:flex;align-items:center;justify-content:space-between;gap:14px;flex-wrap:wrap;margin:28px 0;padding:18px 22px;border:1px solid #e3e9f2;border-left:4px solid #037ACB;border-radius:10px;background:#f4f7fb">
          <span style="font-weight:700;color:#1b3a6b">{hub142.cl}</span>
          <a href={hub142.href} style="font-weight:700">{hub142.label} &rarr;</a>
        </div>
      )}
      {isKennisbank && <VoorkeursbronKnop lang={lang} />}''', P + " voorkeursbron")
    schrijf(P, t)

# ---------- 2. Kruislinks: leiderschapstest <-> executive assessment, Big Five -> persoonlijkheidstest ----------
for P, imp_anker, imp_pad, pad_expr in [
    ("src/pages/assessments/[slug].astro", 'import Base from "../../layouts/Base.astro";', "../../components/Kruislink142.astro", '{`/assessments/${a.slug}/`}'),
    ("src/pages/[lang]/assessments/[slug].astro", 'import Base from "../../../layouts/Base.astro";', "../../../components/Kruislink142.astro", '{`/assessments/${a.slug}/`}'),
]:
    t = lees(P)
    if "Kruislink142" in t: print("  al aanwezig:", P); continue
    t = vervang(t, imp_anker, imp_anker + f'\nimport Kruislink142 from "{imp_pad}";', P + " import")
    t = vervang(t, '  {related.length > 0 && (', f'  <Kruislink142 pad={pad_expr} lang={{lang}} />\n  {{related.length > 0 && (', P + " related")
    schrijf(P, t)
P = "src/components/AdviesDetail.astro"; t = lees(P)
if "Kruislink142" not in t:
    t = vervang(t, 'import PlanBlock from "./PlanBlock.astro";', 'import PlanBlock from "./PlanBlock.astro";\nimport Kruislink142 from "./Kruislink142.astro";', P + " import")
    t = vervang(t, '  <section class="cta">', '  <Kruislink142 pad={`/advies/${a.slug}/`} lang={lang} />\n  <section class="cta">', P + " cta")
    schrijf(P, t)

# ---------- 3. Big Five: eigen title (de algemene term "persoonlijkheidstest" is voor /persoonlijkheidstest/) ----------
P = "src/data/assessments.js"; t = lees(P)
if 'Big Five test voor werk: de Big Fifty vragenlijst' not in t:
    t = vervang(t, 'metaTitle: "Persoonlijkheidstest Big Five voor werk | hrmforce",', 'metaTitle: "Big Five test voor werk: de Big Fifty vragenlijst | hrmforce",', P)
    schrijf(P, t)
P = "src/data/assessments-i18n.js"; t = lees(P); t0 = t
for oud, nieuw in [
    ('metaTitle: "Take a personality test? | BIG FIVE TEST | Valid | hrmforce",', 'metaTitle: "Big Five personality test for work (Big Fifty) | hrmforce",'),
    ('metaTitle: "Persönlichkeitstest machen? | BIG FIVE TEST | Valide",', 'metaTitle: "Big-Five-Persönlichkeitstest für den Beruf (Big Fifty) | hrmforce",'),
    ('metaTitle: "Faire un test de personnalité ? | TEST BIG FIVE | Valide",', 'metaTitle: "Test de personnalité Big Five pour le travail (Big Fifty) | hrmforce",'),
    ('metaTitle: "¿Hacer un test de personalidad? | TEST BIG FIVE | Válido",', 'metaTitle: "Test de personalidad Big Five para el trabajo (Big Fifty) | hrmforce",'),
    ('metaTitle: "Faci un test de personalitate? | TEST BIG FIVE | Valid",', 'metaTitle: "Test de personalitate Big Five pentru muncă (Big Fifty) | hrmforce",'),
]:
    if nieuw not in t: t = vervang(t, oud, nieuw, P + " " + oud[:30])
if t != t0: schrijf(P, t)

# ---------- 4. /assessment-overzicht/: eigen titel en H1, los van /online-assessments/ ----------
P = "src/data/overzicht-content.js"; t = lees(P)
if "Alle assessments op een rij" not in t:
    for oud, nieuw in [
        ('meta: { title: "Assessment Overzicht - hrmforce"', 'meta: { title: "Alle assessments op een rij: kies per doel en fase | hrmforce"'),
        ('hero: { eyebrow: "online assessments", title: "Overzicht",', 'hero: { eyebrow: "online assessments", title: "Alle assessments op een rij",'),
        ('ovContent.en.meta = { title: "Assessment Overview - hrmforce"', 'ovContent.en.meta = { title: "All assessments at a glance: choose by goal and phase | hrmforce"'),
        ('ovContent.en.hero = { eyebrow: "online assessments", title: "Overview",', 'ovContent.en.hero = { eyebrow: "online assessments", title: "All assessments at a glance",'),
        ('ovContent.de.meta = { title: "Assessment-Übersicht - hrmforce"', 'ovContent.de.meta = { title: "Alle Assessments im Überblick: nach Ziel und Phase wählen | hrmforce"'),
        ('ovContent.de.hero = { eyebrow: "online-assessments", title: "Übersicht",', 'ovContent.de.hero = { eyebrow: "online-assessments", title: "Alle Assessments im Überblick",'),
        ('ovContent.fr.meta = { title: "Aperçu des assessments - hrmforce"', 'ovContent.fr.meta = { title: "Tous les assessments en un coup d\'œil | hrmforce"'),
        ('ovContent.fr.hero = { eyebrow: "assessments en ligne", title: "Aperçu",', 'ovContent.fr.hero = { eyebrow: "assessments en ligne", title: "Tous les assessments en un coup d\'œil",'),
        ('ovContent.es.meta = { title: "Resumen de assessments - hrmforce"', 'ovContent.es.meta = { title: "Todos los assessments de un vistazo | hrmforce"'),
        ('ovContent.es.hero = { eyebrow: "assessments en línea", title: "Resumen"', 'ovContent.es.hero = { eyebrow: "assessments en línea", title: "Todos los assessments de un vistazo"'),
        ('ovContent.ro.meta = { title: "Prezentare generală a assessment-elor - hrmforce"', 'ovContent.ro.meta = { title: "Toate assessment-ele pe scurt: alege după scop | hrmforce"'),
        ('ovContent.ro.hero = { eyebrow: "assessment-e online", title: "Prezentare generală"', 'ovContent.ro.hero = { eyebrow: "assessment-e online", title: "Toate assessment-ele pe scurt"'),
    ]:
        t = vervang(t, oud, nieuw, P + " " + oud[:40])
    t = re.sub(r"(meer dan|more than|mehr als|plus de|más de) 35 ", "36+ ", t)
    t = t.replace("peste 35 de ", "36+ ")
    schrijf(P, t)

# ---------- 5. Tarieven: positionering past bij de keuze "minder dan 25" ----------
P = "src/data/tarieven-content.js"; t = lees(P); t0 = t
for oud, nieuw in [
    ('positioning: "Voor organisaties van 25 tot 2.500 medewerkers"', 'positioning: "Van losse afname tot een eigen portal voor 2.500+ medewerkers"'),
    ('positioning: "For organisations of 25 to 2,500 employees"', 'positioning: "From single use to your own portal for 2,500+ employees"'),
    ('positioning: "Für Organisationen von 25 bis 2.500 Mitarbeitern"', 'positioning: "Von der Einzelabnahme bis zum eigenen Portal für 2.500+ Mitarbeitende"'),
    ('positioning: "Pour les organisations de 25 à 2 500 collaborateurs"', 'positioning: "De l\'achat à l\'unité au portail dédié pour 2 500+ collaborateurs"'),
    ('positioning: "Para organizaciones de 25 a 2.500 empleados"', 'positioning: "De la compra suelta a un portal propio para 2.500+ empleados"'),
    ('positioning: "Pentru organizații de la 25 la 2.500 de angajați"', 'positioning: "De la achiziția individuală la un portal propriu pentru 2.500+ de angajați"'),
]:
    if nieuw not in t: t = vervang(t, oud, nieuw, P + " " + oud[:30])
if t != t0: schrijf(P, t)

# ---------- 6. Roemeens: nieuwe artikelen in het Engels tonen (besluit Floor 9 dec 2026) ----------
P = "src/components/Kenniscentrum.astro"; t = lees(P)
if "Patch 142" not in t:
    t = vervang(t, 'const artikelHref = (pad) => (eigenArtikelen ? localizeExisting(pad, lang, validPaths) : pad);',
        'const artikelHref = (pad) => (eigenArtikelen && !String(pad).startsWith("/en/") ? localizeExisting(pad, lang, validPaths) : pad);', P + " artikelHref")
    t = vervang(t, 'const _vervallen = new Set(Object.keys(DUBBELE_ARTIKELEN));',
        '''// Patch 142: nieuwe artikelen krijgen geen Roemeense vertaling (besluit Floor 9 dec 2026).
// In het Roemeense overzicht staan ze daarom in het Engels, met een link naar /en/.
if (lang === "ro") {
  const _slug142 = (pad) => String(pad || "").replace(/\\/+$/, "").split("/").pop();
  const _ro142 = new Set(_raw.map((a) => _slug142(a.path)));
  const _en142 = await client.fetch(`*[_type == "article" && defined(path) && defined(body) && date >= "2026-12-09" && string::startsWith(path, "/en/kenniscentrum/")] | order(date desc){title, path, date, body}`);
  for (const e of _en142) if (!_ro142.has(_slug142(e.path))) _raw.push(e);
  _raw.sort((a, b) => String(b.date || "").localeCompare(String(a.date || "")));
}
const _vervallen = new Set(Object.keys(DUBBELE_ARTIKELEN));''', P + " vervallen")
    schrijf(P, t)
P = "src/components/Home.astro"; t = lees(P)
if "Patch 142" not in t:
    t = vervang(t, '  const kt140 = kenniscentrumContent[lang] || kenniscentrumContent.en;',
        '  // Patch 142: Roemeens toont de nieuwe artikelen in het Engels.\n  const kt140 = (lang === "ro" ? null : kenniscentrumContent[lang]) || kenniscentrumContent.en;', P + " kt140")
    t = vervang(t, 'href: BRONTALEN.includes(lang) ? localizeExisting(a.path, lang, validPaths) : a.path', 'href: BRONTALEN.includes(lang) && lang !== "ro" ? localizeExisting(a.path, lang, validPaths) : a.path', P + " href140")
    schrijf(P, t)
P = "functions/_lib/redirects.js"; t = lees(P)
if "Patch 142" not in t:
    t = vervang(t, '''      if (await bestaat(kandidaat)) return { naar: kandidaat, code: 301 };
    }
    return { naar: metTaal(taal, "/kenniscentrum/"), code: 301 };''',
        '''      if (await bestaat(kandidaat)) return { naar: kandidaat, code: 301 };
    }
    // Patch 142: bestaat het artikel (nog) niet in deze taal maar wel in het
    // Engels, dan tijdelijk naar de Engelse versie (Roemeens krijgt geen eigen
    // vertaling van nieuwe artikelen; DE, FR en ES volgen kort na publicatie).
    if (taal && taal !== "en") {
      const en142 = `/en/kenniscentrum/${kc[1]}/`;
      if (!zelfde(en142, p) && (await bestaat(en142))) return { naar: en142, code: 302 };
    }
    return { naar: metTaal(taal, "/kenniscentrum/"), code: 301 };''', P + " kenniscentrum")
    schrijf(P, t)

if fail:
    print("FOUT:", *fail, sep="\n  "); sys.exit(1)
print("Python-patch klaar.")
PYIN
echo; echo "== DeepL voor $TALEN =="
[ -n "${DEEPL_API_KEY:-}" ] || { echo "STOP: DEEPL_API_KEY ontbreekt in de Codespace"; exit 1; }
for F in overzicht-content.js kruislinks-content.js tarieven-content.js assessments.js; do
  HSF_ONLY=$F node scripts/hsf-translate-content.mjs $TALEN > /tmp/deepl-142-$F.log 2>&1 || { echo "DeepL mislukt voor $F, zie /tmp/deepl-142-$F.log"; tail -20 /tmp/deepl-142-$F.log; exit 1; }
  echo "  $F: $(tail -1 /tmp/deepl-142-$F.log)"
done
grep -q '"Alle assessments op een rij"' src/data/translations-content/sv.json && echo "  vertaling overzicht sv ok" || { echo "  vertaling overzicht sv ontbreekt"; exit 1; }
echo; echo "== Diff =="; git --no-pager diff --stat | tail -5
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-142.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-142.log 2>&1 || { echo "Build mislukt, zie /tmp/build-142.log"; tail -30 /tmp/build-142.log; exit 1; }
echo "Build ok."
ok() { if grep -q "$2" "$1" 2>/dev/null; then echo "  ok: $3"; else echo "  FOUT: $3 ($1)"; exit 1; fi; }
niet() { if grep -q "$2" "$1" 2>/dev/null; then echo "  FOUT: $3 ($1)"; exit 1; else echo "  ok: $3"; fi; }
OA=$(ls -d dist/kenniscentrum/*/ontwikkelassessment-belangrijk/index.html dist/kenniscentrum/ontwikkelassessment-belangrijk/index.html 2>/dev/null | head -1 || true)
[ -n "$OA" ] && ok "$OA" 'Waarom is een ontwikkelassessment belangrijk?' "vraag-H1 ontwikkelassessment" || echo "  LET OP: artikel ontwikkelassessment niet gevonden in dist"
N=$( { grep -rl 'data-b2b="kc-hub"' dist/kenniscentrum 2>/dev/null || true; } | wc -l); echo "  artikelen met hublink: $N"; [ "$N" -gt 50 ] || { echo "  FOUT: te weinig hublinks"; exit 1; }
ok dist/assessments/leiderschapstest/index.html 'data-b2b="kruislink"' "kruislink leiderschapstest"
ok dist/assessments/leiderschapstest/index.html '/advies/executive-assessment/' "link naar executive assessment"
ok dist/advies/executive-assessment/index.html '/assessments/leiderschapstest/' "link naar leiderschapstest"
ok dist/assessments/big-five/index.html 'Big Five test voor werk' "title Big Five"
ok dist/assessments/big-five/index.html '/persoonlijkheidstest/' "link naar persoonlijkheidstest"
ok dist/assessment-overzicht/index.html 'Alle assessments op een rij' "titel overzicht NL"
ok dist/en/assessment-overzicht/index.html 'All assessments at a glance' "titel overzicht EN"
niet dist/sv/assessment-overzicht/index.html 'Alle assessments op een rij' "overzicht SV vertaald"
ok dist/tarieven/index.html 'eigen portal voor 2.500+' "positionering tarieven"
ok dist/ro/kenniscentrum/index.html '/en/kenniscentrum/' "RO toont Engelse nieuwe artikelen"
ok functions/_lib/redirects.js 'Patch 142' "terugval naar EN"
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add "src/pages/[...path].astro" "src/pages/assessments/[slug].astro" "src/pages/[lang]/assessments/[slug].astro" src/components/AdviesDetail.astro src/components/Kruislink142.astro src/data/kruislinks-content.js src/lib/kc-cluster.js src/data/assessments.js src/data/assessments-i18n.js src/data/overzicht-content.js src/data/tarieven-content.js src/components/Kenniscentrum.astro src/components/Home.astro functions/_lib/redirects.js src/data/translations-content/
git commit -q -m "Week 50: kannibalisatie (hublink per artikel, vraag-titel ontwikkelassessment, Big Five title, kruislinks leiderschap, titel assessment-overzicht), tarieven positionering, Roemeens toont nieuwe artikelen in het Engels (patch 142)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy controleert Claude de pagina's live."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
