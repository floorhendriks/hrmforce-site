#!/usr/bin/env bash
# toepassen-146.sh  (hrmforce-site, 9 december 2026)
# Verbeterpunten Dion (document 8 dec), akkoord Floor 9 dec ("1 t/m 10 akkoord, 11 uitbreiden waar nodig"):
#  1. Homepage-title zonder "Assessment bureau".
#  2. /tarieven/: "wat kost een assessment" in title en H1 (6 talen met de hand, rest DeepL).
#  3. Ontwikkelassessment: online test en traject met assessor onderscheiden in title en H1, kruislink.
#  4. /toepassingen/werving-en-selectie/ linkt naar de hub /advies/selectie-assessment/.
#  5. 360-artikel linkt met "360 graden feedback afnemen" naar /assessments/360-graden-feedback/.
#  6. Big Five: het korte artikel verdwijnt in alle talen, 301 naar het uitgebreide.
#  7. Clusterblok onderaan de hubpagina's (artikelen uit het cluster, tarieven, demo).
#  8. Integratiepagina's: "Online assessments koppelen aan <systeem>" in title en H1.
#  9. Artikel assessmentbureau kiezen linkt naar /advies/assessmentbureau/.
# 10. Gratis kleurentest linkt naar /advies/kleurentest-voor-teams/.
# 11. Executive assessment: wat het meet, verloop, kosten, voorbeeldrapport, title met leidinggevenden en directie.
# /werkgevers/ en /demo/ blijven onaangeroerd (A/B-test tot 1 feb).
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-146
BR=patch-146
TALEN="pl da sv it pt tr fi nb el cs uk hu lt bg sk sl et lv hr sr ru"
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -c >/dev/null "(patch 146)"; then echo "STOP: patch 146 staat al op main; gebruik het volgende nummer"; exit 1; fi
git log origin/main --oneline | grep -c >/dev/null "(patch 143)" || { echo "STOP: patch 143 ontbreekt op main"; exit 1; }
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"
mkdir -p /tmp/p146src
cat > /tmp/p146src/seo146-content.js <<'EOF146'
// Patch 146: teksten voor de verbeterpunten van Dion (8 dec 2026).
// - lees: een gerichte link vanuit een artikel naar de pagina die op de
//   zoekvraag mikt (kannibalisatie), met de zoekterm als ankertekst.
// - cluster: blok onderaan elke hoofdpagina met de artikelen uit dat cluster.
// NL is leidend; en, de, fr, es en ro met de hand; de andere talen via DeepL.
import { vulAan } from "./vertaal-inhoud.js";

export const seo146Content = {
  nl: {
    lees: {
      "/kenniscentrum/360-graden-feedback-methode/": { tekst: "Wil je zelf een 360 graden feedback uitzetten in je organisatie?", knop: "360 graden feedback afnemen" },
      "/kenniscentrum/assessmentbureau-kiezen/": { tekst: "Op zoek naar een assessmentbureau dat online assessments combineert met persoonlijke begeleiding?", knop: "Bekijk ons assessmentbureau" },
      "/kenniscentrum/wat-kost-een-assessment/": { tekst: "Benieuwd wat een assessment bij hrmforce kost?", knop: "Bekijk de prijzen per assessment" },
      "/gratis-kleurentest/": { tekst: "Wil je de kleurentest met je hele team doen en de samenwerking bespreken?", knop: "Kleurentest voor teams" },
    },
    cluster: { kop: "Meer lezen over dit onderwerp", tarieven: "Bekijk de tarieven", demo: "Plan een gratis demo" },
  },
  en: {
    lees: {
      "/kenniscentrum/360-graden-feedback-methode/": { tekst: "Want to run a 360-degree feedback in your own organisation?", knop: "Run a 360-degree feedback" },
      "/kenniscentrum/assessmentbureau-kiezen/": { tekst: "Looking for an assessment agency that combines online assessments with personal guidance?", knop: "See our assessment agency" },
      "/kenniscentrum/wat-kost-een-assessment/": { tekst: "Curious what an assessment costs at hrmforce?", knop: "See prices per assessment" },
      "/gratis-kleurentest/": { tekst: "Want to take the colour test with your whole team and discuss how you work together?", knop: "Colour test for teams" },
    },
    cluster: { kop: "Read more about this topic", tarieven: "See our pricing", demo: "Book a free demo" },
  },
  de: {
    lees: {
      "/kenniscentrum/360-graden-feedback-methode/": { tekst: "Möchten Sie in Ihrer Organisation selbst ein 360-Grad-Feedback durchführen?", knop: "360-Grad-Feedback durchführen" },
      "/kenniscentrum/assessmentbureau-kiezen/": { tekst: "Sie suchen ein Assessment-Büro, das Online-Assessments mit persönlicher Begleitung verbindet?", knop: "Zu unserem Assessment-Büro" },
      "/kenniscentrum/wat-kost-een-assessment/": { tekst: "Sie möchten wissen, was ein Assessment bei hrmforce kostet?", knop: "Preise pro Assessment ansehen" },
      "/gratis-kleurentest/": { tekst: "Möchten Sie den Farbtest mit Ihrem ganzen Team machen und die Zusammenarbeit besprechen?", knop: "Farbtest für Teams" },
    },
    cluster: { kop: "Mehr zu diesem Thema", tarieven: "Preise ansehen", demo: "Kostenlose Demo planen" },
  },
  fr: {
    lees: {
      "/kenniscentrum/360-graden-feedback-methode/": { tekst: "Vous souhaitez mettre en place un feedback à 360 degrés dans votre organisation ?", knop: "Réaliser un feedback à 360 degrés" },
      "/kenniscentrum/assessmentbureau-kiezen/": { tekst: "Vous cherchez un cabinet d'assessment qui associe assessments en ligne et accompagnement personnel ?", knop: "Découvrir notre cabinet d'assessment" },
      "/kenniscentrum/wat-kost-een-assessment/": { tekst: "Vous voulez savoir combien coûte un assessment chez hrmforce ?", knop: "Voir les prix par assessment" },
      "/gratis-kleurentest/": { tekst: "Vous souhaitez faire le test des couleurs avec toute votre équipe et parler de votre collaboration ?", knop: "Test des couleurs pour les équipes" },
    },
    cluster: { kop: "En savoir plus sur ce sujet", tarieven: "Voir nos tarifs", demo: "Planifier une démo gratuite" },
  },
  es: {
    lees: {
      "/kenniscentrum/360-graden-feedback-methode/": { tekst: "¿Quiere realizar un feedback 360 grados en su organización?", knop: "Realizar un feedback 360 grados" },
      "/kenniscentrum/assessmentbureau-kiezen/": { tekst: "¿Busca una consultora de assessment que combine evaluaciones online con acompañamiento personal?", knop: "Ver nuestra consultora de assessment" },
      "/kenniscentrum/wat-kost-een-assessment/": { tekst: "¿Quiere saber cuánto cuesta un assessment en hrmforce?", knop: "Ver los precios por assessment" },
      "/gratis-kleurentest/": { tekst: "¿Quiere hacer el test de colores con todo su equipo y hablar de cómo colaboran?", knop: "Test de colores para equipos" },
    },
    cluster: { kop: "Más sobre este tema", tarieven: "Ver los precios", demo: "Reservar una demo gratuita" },
  },
  ro: {
    lees: {
      "/kenniscentrum/360-graden-feedback-methode/": { tekst: "Doriți să realizați un feedback 360 de grade în organizația dumneavoastră?", knop: "Realizați un feedback 360 de grade" },
      "/kenniscentrum/assessmentbureau-kiezen/": { tekst: "Căutați un centru de evaluare care combină evaluările online cu îndrumare personală?", knop: "Vedeți centrul nostru de evaluare" },
      "/kenniscentrum/wat-kost-een-assessment/": { tekst: "Vă întrebați cât costă un assessment la hrmforce?", knop: "Vedeți prețurile per assessment" },
      "/gratis-kleurentest/": { tekst: "Doriți să faceți testul culorilor cu toată echipa și să discutați despre colaborare?", knop: "Testul culorilor pentru echipe" },
    },
    cluster: { kop: "Citiți mai multe despre acest subiect", tarieven: "Vedeți prețurile", demo: "Programați un demo gratuit" },
  },
};

// Waar elke gerichte link naartoe gaat (pad zonder taalvoorvoegsel).
export const LEES146_DOEL = {
  "/kenniscentrum/360-graden-feedback-methode/": "/assessments/360-graden-feedback/",
  "/kenniscentrum/assessmentbureau-kiezen/": "/advies/assessmentbureau/",
  "/kenniscentrum/wat-kost-een-assessment/": "/tarieven/",
  "/gratis-kleurentest/": "/advies/kleurentest-voor-teams/",
};

// Talen zonder eigen tekst worden aangevuld uit translations-content/<taal>.json.
Object.assign(seo146Content, vulAan(seo146Content));
EOF146
cat > /tmp/p146src/Cluster146.astro <<'EOF146'
---
// Patch 146 (verbeterpunt Dion): elke hoofdpagina van een cluster linkt onderaan
// naar de artikelen in dat cluster, plus naar /tarieven/ en /demo/.
// Rendert alleen op een hubpagina uit src/lib/kc-cluster.js.
import { createClient } from "@sanity/client";
import { clusterVan, HUBS } from "../lib/kc-cluster.js";
import { kenniscentrumContent } from "../data/kenniscentrum-content.js";
import { DUBBELE_ARTIKELEN } from "../data/kenniscentrum-duplicaten.js";
import { seo146Content } from "../data/seo146-content.js";
import { BRONTALEN } from "../i18n/ui.js";
import { localizeExisting, demoPath } from "../i18n/utils.js";
import validPaths from "../data/valid-paths.js";
import { merknaam } from "../lib/merknaam.js";
const { pad, lang = "nl" } = Astro.props;
const cl = Object.keys(HUBS).find((k) => HUBS[k] === pad) || "";
let items = [];
if (cl) {
  // Artikelen per taal: NL, de brontalen hun eigen set, de andere talen de Engelse.
  const bron = lang === "nl" ? "nl" : BRONTALEN.includes(lang) ? lang : "en";
  const g = (globalThis.__c146 ||= new Map());
  if (!g.has(bron)) {
    const client = createClient({ projectId: "hqo56w28", dataset: "production", apiVersion: "2024-01-01", useCdn: false });
    const prefix = bron === "nl" ? "/kenniscentrum/" : `/${bron}/kenniscentrum/`;
    g.set(bron, client.fetch(`*[_type == "article" && defined(path) && defined(body) && string::startsWith(path, $p) && !(path match "*wekelijkse-update*")] | order(date desc){title, path, date}`, { p: prefix }));
  }
  const weg = new Set(Object.keys(DUBBELE_ARTIKELEN).map((p) => p.replace(/\/?$/, "/")));
  const lijst = (await g.get(bron)) || [];
  const gezien = new Set();
  for (const a of lijst) {
    const p = String(a.path || "").replace(/\/?$/, "/");
    if (weg.has(p) || gezien.has(p) || !a.title) continue;
    if (clusterVan({ title: a.title, path: a.path }) !== cl) continue;
    gezien.add(p);
    items.push({ href: bron === "en" && lang !== "en" ? p : localizeExisting(p, lang, validPaths), title: merknaam(a.title) });
    if (items.length >= 6) break;
  }
}
const t = (seo146Content[lang] || seo146Content.en).cluster;
const naam = ((kenniscentrumContent[lang] || kenniscentrumContent.en || {}).clusters || {})[cl] || "";
const tarievenHref = localizeExisting("/tarieven/", lang, validPaths);
const toon = cl && items.length > 0;
---
{toon && (
  <section class="cl146" data-b2b="cluster-blok">
    <div class="wrap">
      <div class="eyebrow">{naam}</div>
      <h2>{t.kop}</h2>
      <ul>
        {items.map((i) => <li><a href={i.href}>{i.title}</a></li>)}
      </ul>
      <p class="cl146-cta">
        {pad !== "/tarieven/" && <a class="btn btn-light" href={tarievenHref}>{t.tarieven} &rarr;</a>}
        <a class="btn btn-primary" href={demoPath(lang)}>{t.demo} &rarr;</a>
      </p>
    </div>
  </section>
)}
<style>
  .cl146 { padding: 44px 0; border-top: 1px solid #e3e9f2; }
  .cl146 h2 { margin: 6px 0 16px; }
  .cl146 ul { list-style: none; margin: 0 0 22px; padding: 0; display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 10px 24px; }
  .cl146 li a { display: block; padding: 10px 0; border-bottom: 1px solid #e3e9f2; font-weight: 600; color: #1b3a6b; }
  .cl146-cta { display: flex; flex-wrap: wrap; gap: 12px; margin: 0; }
</style>
EOF146
P146_SRC=/tmp/p146src python3 - <<'PYIN146'
import pathlib, sys, os, json
fail = []
SRC = os.environ.get("P146_SRC", ".")
def lees(p): return pathlib.Path(p).read_text(encoding="utf-8")
def schrijf(p, t): pathlib.Path(p).write_text(t, encoding="utf-8"); print("  aangepast:", p)
def vervang(t, oud, nieuw, label):
    if nieuw in t: print("  al aanwezig:", label); return t
    c = t.count(oud)
    if c != 1: fail.append(f"{label}: {c}x gevonden"); return t
    return t.replace(oud, nieuw)

# ---------- nieuwe bestanden ----------
for naam, doel in [("seo146-content.js", "src/data/seo146-content.js"), ("Cluster146.astro", "src/components/Cluster146.astro")]:
    pathlib.Path(doel).write_text(lees(os.path.join(SRC, naam)), encoding="utf-8"); print("  nieuw:", doel)

# ---------- 1. homepage-title zonder "Assessment bureau" ----------
for P in ["src/data/homepage-content.js", "src/data/home.js"]:
    t = lees(P)
    t = vervang(t, '"Talentmanagement software | Assessment bureau | hrmforce"', '"Online assessments en talentmanagement software | hrmforce"', P + " NL title")
    if P.endswith("home.js"):
        t = vervang(t, '"Talent management software | Assessment agency | hrmforce"', '"Talent management software | Assessments | hrmforce"', "home.js EN title")
    schrijf(P, t)

# ---------- 2. /tarieven/: "wat kost een assessment" in title en H1 ----------
P = "src/data/tarieven-content.js"; t = lees(P)
blok = '''// Patch 146 (verbeterpunt Dion, akkoord Floor 9 dec): /tarieven/ is de pagina voor
// "wat kost een assessment"; dat staat nu in title en H1.
const T146 = {
  nl: ["Wat kost een assessment? Prijzen en tarieven | hrmforce", "Wat kost een assessment? Tarieven voor losse afname en licentie"],
  en: ["What does an assessment cost? Pricing | hrmforce", "What does an assessment cost? Pricing for single use and licences"],
  de: ["Was kostet ein Assessment? Preise | hrmforce", "Was kostet ein Assessment? Preise für Einzelabnahme und Lizenz"],
  fr: ["Combien coûte un assessment ? Tarifs | hrmforce", "Combien coûte un assessment ? Tarifs à l'unité et en licence"],
  es: ["¿Cuánto cuesta un assessment? Precios | hrmforce", "¿Cuánto cuesta un assessment? Precios por uso y por licencia"],
  ro: ["Cât costă un assessment? Prețuri | hrmforce", "Cât costă un assessment? Prețuri per evaluare și licență"],
};
for (const [taal, [mt, h1]] of Object.entries(T146)) {
  const x = tarievenContent[taal]; if (!x) continue;
  x.meta = { ...x.meta, title: mt }; x.hero = { ...x.hero, title: h1 };
}

for (const taal of ["en", "de", "fr", "es", "ro"]) {
  tarievenContent[taal] = vulRest('''
t = vervang(t, 'for (const taal of ["en", "de", "fr", "es", "ro"]) {\n  tarievenContent[taal] = vulRest(', blok, "tarieven title/H1")
schrijf(P, t)

# ---------- 3. ontwikkelassessment: verschil vooraan + kruislink ----------
P = "src/data/assessments.js"; t = lees(P)
t = vervang(t, 'metaTitle: "Ontwikkelassessment voor de groeirichting | hrmforce"', 'metaTitle: "Online ontwikkelassessment: vragenlijsten en rapport | hrmforce"', "assessments NL title")
schrijf(P, t)
P = "src/data/assessments-i18n.js"; t = lees(P)
for oud, nieuw in [
    ('metaTitle: "Development assessment | Growth and development | hrmforce"', 'metaTitle: "Online development assessment: questionnaires and report | hrmforce"'),
    ('metaTitle: "Entwicklungsassessment | Wachstum und Entwicklung | hrmforce"', 'metaTitle: "Online-Entwicklungsassessment: Fragebögen und Bericht | hrmforce"'),
    ('metaTitle: "Assessment de développement | Croissance et développement"', 'metaTitle: "Assessment de développement en ligne : questionnaires et rapport"'),
    ('metaTitle: "Assessment de desarrollo | Crecimiento y desarrollo"', 'metaTitle: "Assessment de desarrollo online: cuestionarios e informe"'),
    ('metaTitle: "Assessment de dezvoltare | Creștere și dezvoltare | hrmforce"', 'metaTitle: "Assessment de dezvoltare online: chestionare și raport | hrmforce"'),
]:
    t = vervang(t, oud, nieuw, "i18n " + oud[11:40])
schrijf(P, t)

P = "src/data/advies-detail.js"; t = lees(P)
t = vervang(t, 'title: "Ontwikkel-assessment / potentieelbeoordeling",\n    metaTitle: "Ontwikkel-assessment | Potentieel en ontwikkelrichting | hrmforce",',
               'title: "Ontwikkel-assessment met assessor (potentieelbeoordeling)",\n    metaTitle: "Ontwikkel-assessment met assessor en potentieel | hrmforce",', "advies ontwikkel-assessment")
# ---------- 11. executive assessment uitbreiden ----------
t = vervang(t, 'metaTitle: "Executive assessment | Voor management- en directiefuncties | hrmforce",',
               'metaTitle: "Executive assessment voor leidinggevenden en directie | hrmforce",', "executive title")
t = vervang(t, '''een onderbouwde basis voor een zware benoeming.",
      "Naast de online tests''', '''een onderbouwde basis voor een zware benoeming.",
      "Wat meet het executive assessment? Persoonlijkheid en leiderschapsstijl, strategisch en analytisch denkvermogen, drijfveren en motivatie, en de competenties uit het functieprofiel, zoals visie, besluitvaardigheid, samenwerking en verandervermogen. Zo zie je hoe een kandidaat leiding geeft en waar de risico's en ontwikkelkansen liggen.",
      "Zo verloopt het. Je start met een intake over de functie en het profiel. De kandidaat vult online de tests en vragenlijsten in, gevolgd door een assessmentdag met interview en simulaties. Daarna volgen de terugkoppeling aan de kandidaat, het schriftelijke rapport en een adviesgesprek met jou als opdrachtgever.",
      "Wat kost het? Een executive assessment is maatwerk: de prijs hangt af van de onderdelen, zoals online tests, interview, simulaties en 360 graden feedback, en van het aantal kandidaten. Na de intake ontvang je een offerte op maat. Wil je alleen online tests afnemen, dan vind je de prijzen per assessment op de tarievenpagina.",
      "Voorbeeldrapport. Wil je vooraf zien hoe een rapportage eruitziet? Vraag een voorbeeldrapport aan of plan een demo, dan lopen we er samen doorheen.",
      "Naast de online tests''', "executive body")
t = vervang(t, '''      "Rollenspellen en assessment-simulaties met een getrainde acteur",
    ],
    cta: "Bespreek een executive assessment",''', '''      "Rollenspellen en assessment-simulaties met een getrainde acteur",
      "Voor leidinggevenden, hoger management en directie",
    ],
    cta: "Bespreek een executive assessment",''', "executive bullet")
schrijf(P, t)

P = "src/data/kruislinks-content.js"; t = lees(P)
K = {
  "nl": ('Zoek je een traject met een assessor, interview en potentieelbeoordeling in plaats van alleen online vragenlijsten?', 'Bekijk het ontwikkel-assessment met assessor', 'Wil je weten hoe een selectie-assessment werkt, van functieprofiel tot advies?', 'Alles over het selectie-assessment'),
  "en": ('Looking for a programme with an assessor, interview and potential assessment rather than online questionnaires only?', 'See the development assessment with an assessor', 'Want to know how a selection assessment works, from job profile to advice?', 'All about the selection assessment'),
  "de": ('Sie suchen ein Verfahren mit Assessor, Interview und Potenzialanalyse statt nur Online-Fragebögen?', 'Zum Entwicklungs-Assessment mit Assessor', 'Sie möchten wissen, wie ein Auswahl-Assessment abläuft, vom Anforderungsprofil bis zur Empfehlung?', 'Alles zum Auswahl-Assessment'),
  "fr": ("Vous cherchez un parcours avec un assesseur, un entretien et une évaluation du potentiel, plutôt que des questionnaires en ligne seuls ?", "Voir l'assessment de développement avec assesseur", "Vous voulez savoir comment se déroule un assessment de sélection, du profil de poste à l'avis ?", "Tout sur l'assessment de sélection"),
  "es": ('¿Busca un proceso con un evaluador, entrevista y evaluación del potencial, en lugar de solo cuestionarios online?', 'Ver el assessment de desarrollo con evaluador', '¿Quiere saber cómo funciona un assessment de selección, del perfil del puesto al informe?', 'Todo sobre el assessment de selección'),
  "ro": ('Căutați un program cu evaluator, interviu și evaluarea potențialului, nu doar chestionare online?', 'Vedeți assessment-ul de dezvoltare cu evaluator', 'Vreți să știți cum funcționează un assessment de selecție, de la profilul postului la recomandare?', 'Totul despre assessment-ul de selecție'),
}
for taal, (t1, k1, t2, k2) in K.items():
    anker = f"  {taal}: {{\n"
    J = lambda x: json.dumps(x, ensure_ascii=False)
    nieuw = anker + f'    "/assessments/ontwikkelassessment/": {{ tekst: {J(t1)}, knop: {J(k1)} }},\n    "/toepassingen/werving-en-selectie/": {{ tekst: {J(t2)}, knop: {J(k2)} }},\n'
    t = vervang(t, anker, nieuw, "kruislink tekst " + taal)
schrijf(P, t)

P = "src/components/Kruislink142.astro"; t = lees(P)
t = vervang(t, '  "/assessments/big-five/": "/persoonlijkheidstest/",\n};',
               '  "/assessments/big-five/": "/persoonlijkheidstest/",\n  // Patch 146: online test en adviestraject verwijzen naar elkaar; de toepassingspagina naar de hub.\n  "/assessments/ontwikkelassessment/": "/advies/ontwikkel-assessment/",\n  "/toepassingen/werving-en-selectie/": "/advies/selectie-assessment/",\n};', "kruislink doelen")
schrijf(P, t)

# ---------- 4. toepassingspagina werving -> hub ----------
P = "src/components/Toepassing.astro"; t = lees(P)
t = vervang(t, 'import { LAND_UI } from "../data/landings.js";', 'import { LAND_UI } from "../data/landings.js";\nimport Kruislink142 from "./Kruislink142.astro";', "toepassing import")
t = vervang(t, '<section class="formsec" id="request"><div class="wrap">', '<Kruislink142 pad={`/toepassingen/${l.slug}/`} lang={lang} />\n<section class="formsec" id="request"><div class="wrap">', "toepassing kruislink")
schrijf(P, t)

# ---------- 5, 9, 10 en kosten: gerichte link vanuit artikel ----------
P = "src/pages/[...path].astro"; t = lees(P)
t = vervang(t, 'import { BRONTALEN } from "../i18n/ui.js";', 'import { BRONTALEN } from "../i18n/ui.js";\nimport { seo146Content, LEES146_DOEL } from "../data/seo146-content.js";', "path import")
t = vervang(t, "if (_seo130) metaDesc = _seo130.description;",
'''// Patch 146: gerichte link naar de pagina die op de zoekvraag mikt (verbeterpunt Dion).
const _pad146 = String(article.path || "").replace(/^\\/[a-z]{2}\\//, "/").replace(/\\/?$/, "/");
const _t146 = ((seo146Content[lang] || seo146Content.en || {}).lees || {})[_pad146];
const lees146 = _t146 && LEES146_DOEL[_pad146] ? { ..._t146, href: localizeExisting(LEES146_DOEL[_pad146], lang, validPaths) } : null;
if (_seo130) metaDesc = _seo130.description;''', "path lees146")
t = vervang(t, "      {hub142 && (",
'''      {lees146 && (
        <div class="kc-lees146" data-b2b="kc-lees" style="display:flex;align-items:center;justify-content:space-between;gap:14px;flex-wrap:wrap;margin:28px 0;padding:18px 22px;border:1px solid #e3e9f2;border-radius:10px;background:#fff8e6">
          <span style="color:#1b3a6b">{lees146.tekst}</span>
          <a href={lees146.href} style="font-weight:700">{lees146.knop} &rarr;</a>
        </div>
      )}
      {hub142 && (''', "path lees146 html")
schrijf(P, t)

# ---------- 6. Big Five: twee artikelen samen, het kortere verdwijnt ----------
P = "src/data/kenniscentrum-duplicaten.js"; t = lees(P)
t = vervang(t, "// De paden zoals de catch-all route ze kent: zonder schuine streep ervoor en erachter.",
'''// Patch 146 (verbeterpunt Dion, akkoord Floor 9 dec): twee Big Five-artikelen
// concurreerden. Het uitgebreide artikel blijft, het korte verdwijnt in alle talen
// en verwijst met een 301 door (src/data/redirects.txt).
for (const taal of ["", "/en", "/de", "/fr", "/es", "/ro"]) {
  DUBBELE_ARTIKELEN[taal + "/kenniscentrum/ontwikkeling/big-5-persoonlijkheidskenmerken/"] = taal + "/kenniscentrum/big-five-persoonlijkheidsmodel/";
}

// De paden zoals de catch-all route ze kent: zonder schuine streep ervoor en erachter.''', "duplicaten big five")
schrijf(P, t)
P = "src/data/redirects.txt"; t = lees(P)
if "big-5-persoonlijkheidskenmerken/ " not in t:
    t = t.rstrip("\n") + "\n# Patch 146: Big Five-artikelen samengevoegd.\n" + "".join(
        f"{x}/kenniscentrum/ontwikkeling/big-5-persoonlijkheidskenmerken/ {x}/kenniscentrum/big-five-persoonlijkheidsmodel/ 301\n" for x in ["", "/en", "/de", "/fr", "/es", "/ro"])
    schrijf(P, t)

# ---------- 7. clusterblok op de hubpagina's ----------
P = "src/components/AdviesDetail.astro"; t = lees(P)
t = vervang(t, 'import Kruislink142 from "./Kruislink142.astro";', 'import Kruislink142 from "./Kruislink142.astro";\nimport Cluster146 from "./Cluster146.astro";', "advies import")
t = vervang(t, '  <Kruislink142 pad={`/advies/${a.slug}/`} lang={lang} />', '  <Cluster146 pad={`/advies/${a.slug}/`} lang={lang} />\n  <Kruislink142 pad={`/advies/${a.slug}/`} lang={lang} />', "advies cluster")
schrijf(P, t)
for P, rel in [("src/pages/assessments/[slug].astro", "../../components/"), ("src/pages/[lang]/assessments/[slug].astro", "../../../components/")]:
    t = lees(P)
    t = vervang(t, f'import Kruislink142 from "{rel}Kruislink142.astro";', f'import Kruislink142 from "{rel}Kruislink142.astro";\nimport Cluster146 from "{rel}Cluster146.astro";', P + " import")
    t = vervang(t, '  <Kruislink142 pad={`/assessments/${a.slug}/`} lang={lang} />', '  <Cluster146 pad={`/assessments/${a.slug}/`} lang={lang} />\n  <Kruislink142 pad={`/assessments/${a.slug}/`} lang={lang} />', P + " cluster")
    schrijf(P, t)
for P, rel, l in [("src/pages/online-assessments.astro", "../components/", '"nl"'), ("src/pages/[lang]/online-assessments.astro", "../../components/", "{lang}")]:
    t = lees(P)
    t = vervang(t, f'import OnlineAssessments from "{rel}OnlineAssessments.astro";', f'import OnlineAssessments from "{rel}OnlineAssessments.astro";\nimport Cluster146 from "{rel}Cluster146.astro";', P + " import")
    t = vervang(t, f'  <OnlineAssessments c={{c}} lang={l} />', f'  <OnlineAssessments c={{c}} lang={l} />\n  <Cluster146 pad="/online-assessments/" lang={l} />', P + " cluster")
    schrijf(P, t)
for P, rel, l in [("src/pages/tarieven.astro", "../components/", '"nl"'), ("src/pages/[lang]/tarieven.astro", "../../components/", "{lang}")]:
    t = lees(P)
    t = vervang(t, f'import Tarieven from "{rel}Tarieven.astro";', f'import Tarieven from "{rel}Tarieven.astro";\nimport Cluster146 from "{rel}Cluster146.astro";', P + " import")
    t = vervang(t, f'  <Tarieven t={{t}} lang={l} />', f'  <Tarieven t={{t}} lang={l} />\n  <Cluster146 pad="/tarieven/" lang={l} />', P + " cluster")
    schrijf(P, t)

# ---------- 8. integraties: assessments in title en H1 ----------
P = "src/data/integraties-detail.js"; t = lees(P)
for oud, nieuw in [
    ('mtA:"hrmforce koppelen aan ", mtB:" | Integratie"', 'mtA:"Online assessments koppelen aan ", mtB:" | hrmforce"'),
    ('heroA:"hrmforce koppelen aan "', 'heroA:"Online assessments koppelen aan "'),
    ('mtA:"Connect hrmforce to ", mtB:" | Integration"', 'mtA:"Connect online assessments to ", mtB:" | hrmforce"'),
    ('heroA:"Connect hrmforce to "', 'heroA:"Connect online assessments to "'),
    ('mtA:"hrmforce mit ", mtB:" verbinden | Integration"', 'mtA:"Online-Assessments mit ", mtB:" verbinden | hrmforce"'),
    ('heroA:"hrmforce mit "', 'heroA:"Online-Assessments verbinden mit "'),
    ('mtA:"Connecter hrmforce à ", mtB:" | Intégration"', 'mtA:"Connecter vos assessments en ligne à ", mtB:" | hrmforce"'),
    ('heroA:"Connecter hrmforce à "', 'heroA:"Connecter vos assessments en ligne à "'),
    ('mtA:"Conectar hrmforce con ", mtB:" | Integración"', 'mtA:"Conectar las evaluaciones online con ", mtB:" | hrmforce"'),
    ('heroA:"Conectar hrmforce con "', 'heroA:"Conectar las evaluaciones online con "'),
    ('mtA:"Conectează hrmforce cu ", mtB:" | Integrare"', 'mtA:"Conectează evaluările online cu ", mtB:" | hrmforce"'),
    ('heroA:"Conectează hrmforce cu "', 'heroA:"Conectează evaluările online cu "'),
]:
    t = vervang(t, oud, nieuw, "integratie " + oud[:30])
schrijf(P, t)

if fail:
    print("FOUT:", *fail, sep="\n  "); sys.exit(1)
print("Python-patch klaar.")
PYIN146

echo; echo "== DeepL =="
[ -n "${DEEPL_API_KEY:-}" ] || { echo "STOP: DEEPL_API_KEY ontbreekt in de Codespace"; exit 1; }
for F in homepage-content.js tarieven-content.js assessments.js kruislinks-content.js seo146-content.js integraties-detail.js; do
  HSF_ONLY=$F node scripts/hsf-translate-content.mjs $TALEN > /tmp/deepl-146-$F.log 2>&1 || { echo "DeepL mislukt voor $F"; tail -20 /tmp/deepl-146-$F.log; exit 1; }
  echo "  $F vertaald"
done
HSF_ONLY=advies-detail.js node scripts/hsf-translate-content.mjs en de fr es ro $TALEN > /tmp/deepl-146-advies.log 2>&1 || { echo "DeepL mislukt voor advies-detail"; tail -20 /tmp/deepl-146-advies.log; exit 1; }
echo "  advies-detail.js vertaald"

echo; echo "== Diff =="; git --no-pager diff --stat | tail -8
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { npm ci --no-audit --no-fund >/tmp/npm-146.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-146.log 2>&1 || { echo "Build mislukt, zie /tmp/build-146.log"; tail -30 /tmp/build-146.log; exit 1; }
echo "Build ok."
ok() { if grep -qF "$2" "$1" 2>/dev/null; then echo "  ok: $3"; else echo "  FOUT: $3 ($1)"; exit 1; fi; }
niet() { if grep -qF "$2" "$1" 2>/dev/null; then echo "  FOUT: $3 ($1)"; exit 1; else echo "  ok: $3"; fi; }
ok dist/index.html 'Online assessments en talentmanagement software' "1 homepage title"
niet dist/index.html 'Assessment bureau |' "1 geen Assessment bureau meer"
ok dist/tarieven/index.html 'Wat kost een assessment?' "2 tarieven NL"
ok dist/de/tarieven/index.html 'Was kostet ein Assessment?' "2 tarieven DE"
niet dist/sv/tarieven/index.html 'Wat kost een assessment' "2 tarieven SV vertaald"
ok dist/assessments/ontwikkelassessment/index.html 'Online ontwikkelassessment' "3 title online test"
ok dist/assessments/ontwikkelassessment/index.html '/advies/ontwikkel-assessment/' "3 kruislink naar traject"
ok dist/advies/ontwikkel-assessment/index.html 'met assessor' "3 traject met assessor"
ok dist/toepassingen/werving-en-selectie/index.html '/advies/selectie-assessment/' "4 toepassing naar hub"
ok dist/kenniscentrum/360-graden-feedback-methode/index.html '360 graden feedback afnemen' "5 ankertekst 360"
if [ -e dist/kenniscentrum/ontwikkeling/big-5-persoonlijkheidskenmerken/index.html ]; then echo "  FOUT: 6 kort Big Five-artikel wordt nog gebouwd"; exit 1; else echo "  ok: 6 kort Big Five-artikel weg"; fi
ok functions/_lib/redirect-tabel.js 'big-5-persoonlijkheidskenmerken' "6 redirect"
ok dist/advies/selectie-assessment/index.html 'cluster-blok' "7 clusterblok selectie"
ok dist/assessments/teamanalyse/index.html 'cluster-blok' "7 clusterblok teams"
ok dist/de/advies/executive-assessment/index.html 'cluster-blok' "7 clusterblok leiderschap DE"
ok dist/online-assessments/index.html 'cluster-blok' "7 clusterblok platform"
ok dist/integraties/afas/index.html 'Online assessments koppelen aan AFAS' "8 integratie AFAS"
ok dist/kenniscentrum/assessmentbureau-kiezen/index.html '/advies/assessmentbureau/' "9 link assessmentbureau"
ok dist/gratis-kleurentest/index.html '/advies/kleurentest-voor-teams/' "10 link kleurentest voor teams"
ok dist/advies/executive-assessment/index.html 'Wat meet het executive assessment' "11 executive uitgebreid"
niet dist/en/advies/executive-assessment/index.html 'Wat meet het executive assessment' "11 executive EN vertaald"
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A src functions
git commit -q -m "Week 50: verbeterpunten Dion (homepage- en tarieventitle, ontwikkelassessment, hublinks, clusterblok op hubs, Big Five samengevoegd, integraties, executive assessment), alle talen (patch 146)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy controleert Claude de pagina's live."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
