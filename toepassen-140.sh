#!/usr/bin/env bash
# toepassen-140.sh  (hrmforce-site, 9 december 2026)
# Akkoord Floor 9 dec: homepage en /tarieven/ nu doorvoeren, alle talen.
#  Homepage: cijferbalk 242.000 afnames, 1.200+ organisaties, 29 taalversies, 4,9 op Google;
#   rendementsclaim onderbouwd (handboek par. 9.3, Schmidt e.a. 1979: 40% tot 70% van het
#   jaarsalaris); blok "Waar wil je mee aan de slag?" naar de 4 clusterhubs; blok met de
#   3 nieuwste werkgeversartikelen.
#  Tarieven: Pro "op maat"; losse prijzen (94 / 64 / 94) en staffel vanaf 10 stuks;
#   keuzehulp "minder dan 25"; 3 extra FAQ's (geen proefafname); overal 36+ vragenlijsten.
#  Oud cijfer "10.000+ deelnemers" vervangen (assessmentpagina's, /online-assessments/).
#  nl, en, de, fr, es, ro met de hand; de andere 21 talen via DeepL.
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-140
BR=patch-140
TALEN="pl da sv it pt tr fi nb el cs uk hu lt bg sk sl et lv hr sr ru"
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -q "(patch 140)"; then echo "STOP: patch 140 staat al op main"; exit 1; fi
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"
python3 - <<'PYIN'
import pathlib, re, sys
fail = []
def lees(p): return pathlib.Path(p).read_text(encoding="utf-8")
def schrijf(p, t): pathlib.Path(p).write_text(t, encoding="utf-8"); print("  aangepast:", p)

# ---------- 1. homepage-content.js ----------
P = "src/data/homepage-content.js"; t = lees(P)
if "P140" not in t:
    anker = "Object.assign(homepageContent, vulAan(homepageContent));"
    if t.count(anker) != 1: fail.append(P + ": anker vulAan")
    blok = r'''// Patch 140 (9 dec 2026, akkoord Floor): cijferbalk met 4 cijfers, onderbouwde
// rendementsclaim (hrmforce-handboek par. 9.3, Schmidt e.a. 1979), ingangen per
// HR-vraag (naar de clusterhubs) en de nieuwste werkgeversartikelen.
const P140 = {
  nl: {
    stats: [{ b: "242.000", label: "afnames per jaar" }, { b: "1.200+", label: "organisaties" }, { b: "29", label: "taalversies" }, { b: "4,9", label: "op Google" }],
    outcome: { statBold: "40% tot 70% van het jaarsalaris", statRest: "is het verschil in opbrengst tussen een goed presterende en een gemiddelde medewerker in dezelfde functie.", note: "Bron: Schmidt, Hunter, McKenzie en Muldrow (1979), Journal of Applied Psychology 64(6). In het hrmforce-handboek rekenen we voorzichtig met 40%." },
    vragen: { title: "Waar wil je mee aan de slag?", lead: "Kies je HR-vraag en zie welke assessments en aanpak daarbij passen.", cta: "Bekijk de aanpak", items: [
      { h: "Selectie en werving", p: "Objectief kiezen tussen kandidaten, met een match-score op je eigen functieprofiel." },
      { h: "Ontwikkeling", p: "Talenten en ontwikkelpunten in kaart, met concrete acties per competentie." },
      { h: "Leiderschap", p: "Leiderschapspotentieel meten met persoonlijkheid, capaciteiten en 360 graden feedback." },
      { h: "Teams", p: "Inzicht in rollen en samenwerking, en in wat een team nodig heeft om beter te presteren." } ] },
    nieuw: { title: "Nieuw in het kenniscentrum", lead: "Praktische artikelen voor werkgevers en HR over selectie, ontwikkeling, leiderschap en teams.", more: "Lees het artikel", all: "Naar het kenniscentrum" },
  },
  en: {
    stats: [{ b: "242,000", label: "assessments a year" }, { b: "1,200+", label: "organisations" }, { b: "29", label: "language versions" }, { b: "4.9", label: "on Google" }],
    outcome: { statBold: "40% to 70% of the annual salary", statRest: "is the difference in output between a strong performer and an average employee in the same role.", note: "Source: Schmidt, Hunter, McKenzie and Muldrow (1979), Journal of Applied Psychology 64(6). In the hrmforce handbook we take a cautious 40%." },
    vragen: { title: "What do you want to work on?", lead: "Choose your HR question and see which assessments and approach fit.", cta: "See the approach", items: [
      { h: "Recruitment and selection", p: "Choose objectively between candidates, with a match score on your own job profile." },
      { h: "Development", p: "Strengths and development areas mapped, with concrete actions per competency." },
      { h: "Leadership", p: "Measure leadership potential with personality, ability and 360-degree feedback." },
      { h: "Teams", p: "Insight into roles and collaboration, and into what a team needs to perform better." } ] },
    nieuw: { title: "New in the knowledge centre", lead: "Practical articles for employers and HR on selection, development, leadership and teams.", more: "Read the article", all: "Go to the knowledge centre" },
  },
  de: {
    stats: [{ b: "242.000", label: "Tests pro Jahr" }, { b: "1.200+", label: "Organisationen" }, { b: "29", label: "Sprachversionen" }, { b: "4,9", label: "bei Google" }],
    outcome: { statBold: "40% bis 70% des Jahresgehalts", statRest: "beträgt der Unterschied im Ertrag zwischen einem leistungsstarken und einem durchschnittlichen Mitarbeiter in derselben Funktion.", note: "Quelle: Schmidt, Hunter, McKenzie und Muldrow (1979), Journal of Applied Psychology 64(6). Im hrmforce-Handbuch rechnen wir vorsichtig mit 40%." },
    vragen: { title: "Woran möchten Sie arbeiten?", lead: "Wählen Sie Ihre HR-Frage und sehen Sie, welche Assessments und welcher Ansatz passen.", cta: "Zum Ansatz", items: [
      { h: "Auswahl und Recruiting", p: "Objektiv zwischen Kandidaten wählen, mit einem Match-Score auf Ihr eigenes Stellenprofil." },
      { h: "Entwicklung", p: "Stärken und Entwicklungsfelder im Blick, mit konkreten Maßnahmen je Kompetenz." },
      { h: "Führung", p: "Führungspotenzial messen mit Persönlichkeit, Fähigkeiten und 360-Grad-Feedback." },
      { h: "Teams", p: "Einblick in Rollen und Zusammenarbeit und in das, was ein Team braucht, um besser zu arbeiten." } ] },
    nieuw: { title: "Neu im Wissenszentrum", lead: "Praxisnahe Artikel für Arbeitgeber und HR zu Auswahl, Entwicklung, Führung und Teams.", more: "Artikel lesen", all: "Zum Wissenszentrum" },
  },
  fr: {
    stats: [{ b: "242 000", label: "évaluations par an" }, { b: "1 200+", label: "organisations" }, { b: "29", label: "versions linguistiques" }, { b: "4,9", label: "sur Google" }],
    outcome: { statBold: "40% à 70% du salaire annuel", statRest: "représente l'écart de rendement entre un collaborateur performant et un collaborateur moyen au même poste.", note: "Source : Schmidt, Hunter, McKenzie et Muldrow (1979), Journal of Applied Psychology 64(6). Dans le manuel hrmforce, nous retenons prudemment 40%." },
    vragen: { title: "Sur quoi voulez-vous travailler ?", lead: "Choisissez votre question RH et découvrez les évaluations et l'approche adaptées.", cta: "Voir l'approche", items: [
      { h: "Sélection et recrutement", p: "Choisir objectivement entre candidats, avec un score de correspondance sur votre propre profil de poste." },
      { h: "Développement", p: "Talents et axes de progrès identifiés, avec des actions concrètes par compétence." },
      { h: "Leadership", p: "Mesurer le potentiel de leadership avec la personnalité, les aptitudes et le feedback 360°." },
      { h: "Équipes", p: "Comprendre les rôles et la collaboration, et ce dont une équipe a besoin pour mieux performer." } ] },
    nieuw: { title: "Nouveau dans le centre de connaissances", lead: "Des articles pratiques pour les employeurs et les RH sur la sélection, le développement, le leadership et les équipes.", more: "Lire l'article", all: "Vers le centre de connaissances" },
  },
  es: {
    stats: [{ b: "242.000", label: "evaluaciones al año" }, { b: "1.200+", label: "organizaciones" }, { b: "29", label: "versiones de idioma" }, { b: "4,9", label: "en Google" }],
    outcome: { statBold: "Del 40% al 70% del salario anual", statRest: "es la diferencia de rendimiento entre un empleado de alto desempeño y uno medio en el mismo puesto.", note: "Fuente: Schmidt, Hunter, McKenzie y Muldrow (1979), Journal of Applied Psychology 64(6). En el manual de hrmforce calculamos con prudencia un 40%." },
    vragen: { title: "¿En qué quiere trabajar?", lead: "Elija su pregunta de RR. HH. y vea qué evaluaciones y enfoque encajan.", cta: "Ver el enfoque", items: [
      { h: "Selección y contratación", p: "Elegir objetivamente entre candidatos, con una puntuación de coincidencia con su propio perfil de puesto." },
      { h: "Desarrollo", p: "Talentos y áreas de mejora identificados, con acciones concretas por competencia." },
      { h: "Liderazgo", p: "Medir el potencial de liderazgo con personalidad, aptitudes y feedback 360°." },
      { h: "Equipos", p: "Conocer los roles y la colaboración, y lo que un equipo necesita para rendir mejor." } ] },
    nieuw: { title: "Novedades en el centro de conocimiento", lead: "Artículos prácticos para empleadores y RR. HH. sobre selección, desarrollo, liderazgo y equipos.", more: "Leer el artículo", all: "Ir al centro de conocimiento" },
  },
  ro: {
    stats: [{ b: "242.000", label: "evaluări pe an" }, { b: "1.200+", label: "organizații" }, { b: "29", label: "versiuni lingvistice" }, { b: "4,9", label: "pe Google" }],
    outcome: { statBold: "Între 40% și 70% din salariul anual", statRest: "este diferența de randament dintre un angajat performant și unul mediu pe același post.", note: "Sursa: Schmidt, Hunter, McKenzie și Muldrow (1979), Journal of Applied Psychology 64(6). În manualul hrmforce calculăm prudent cu 40%." },
    vragen: { title: "La ce vrei să lucrezi?", lead: "Alege întrebarea ta de HR și vezi ce evaluări și ce abordare se potrivesc.", cta: "Vezi abordarea", items: [
      { h: "Selecție și recrutare", p: "Alegi obiectiv între candidați, cu un scor de potrivire pe propriul profil de post." },
      { h: "Dezvoltare", p: "Talente și puncte de dezvoltare identificate, cu acțiuni concrete pe competență." },
      { h: "Leadership", p: "Măsori potențialul de leadership cu personalitate, aptitudini și feedback 360°." },
      { h: "Echipe", p: "Înțelegi rolurile și colaborarea, și de ce are nevoie o echipă ca să performeze mai bine." } ] },
    nieuw: { title: "Nou în centrul de cunoștințe", lead: "Articole practice pentru angajatori și HR despre selecție, dezvoltare, leadership și echipe.", more: "Citește articolul", all: "Spre centrul de cunoștințe" },
  },
};
for (const [taal, v] of Object.entries(P140)) {
  const c = homepageContent[taal];
  if (!c) continue;
  c.glass.stats = v.stats;
  Object.assign(c.outcome, v.outcome);
  c.vragen140 = v.vragen;
  c.nieuw140 = v.nieuw;
}

'''
    t = t.replace(anker, blok + anker)
    schrijf(P, t)

# ---------- 2. Home.astro ----------
P = "src/components/Home.astro"; t = lees(P)
if "vragen140" not in t:
    imp = 'import { localizePath, sanitizeBodyLinks, navHref } from "../i18n/utils.js";'
    if t.count(imp) != 1: fail.append(P + ": import utils")
    t = t.replace(imp, imp + '''
// Patch 140: ingangen per HR-vraag en nieuwste artikelen uit Sanity.
import { createClient } from "@sanity/client";
import { localizeExisting } from "../i18n/utils.js";
import { BRONTALEN } from "../i18n/ui.js";
import { kenniscentrumContent } from "../data/kenniscentrum-content.js";
import { DUBBELE_ARTIKELEN } from "../data/kenniscentrum-duplicaten.js";
import { merknaam } from "../lib/merknaam.js";''')
    fm_end = "const faqLd = {"
    if t.count(fm_end) != 1: fail.append(P + ": faqLd")
    t = t.replace(fm_end, '''// Patch 140: hubs per HR-vraag (zelfde als het kenniscentrum, variant C).
const HUBS140 = ["/advies/selectie-assessment/", "/assessments/ontwikkelassessment/", "/advies/executive-assessment/", "/assessments/teamanalyse/"];
const vragen140 = c.vragen140 ? c.vragen140.items.map((it, i) => ({ ...it, href: localizeExisting(HUBS140[i], lang, validPaths) })) : [];
let nieuw140 = [];
try {
  const kt140 = kenniscentrumContent[lang] || kenniscentrumContent.en;
  const sc140 = createClient({ projectId: "hqo56w28", dataset: "production", apiVersion: "2024-01-01", useCdn: false });
  const ruw140 = await sc140.fetch(`*[_type == "article" && defined(path) && defined(body) && (${kt140.sanityMatch})] | order(date desc)[0...80]{title, path, date}`);
  const verv140 = new Set(Object.keys(DUBBELE_ARTIKELEN));
  const NIEUWS140 = /wekelijkse-update|weekly-update|wochen-update|update-hebdo|actualizacion-semanal|actualizare-saptamanala/i;
  const NIEUWSTITEL140 = /\\bweek\\s*\\d|wekelijkse|weekly|wöchentlich|hebdomadaire|semanal|săptămânal/i;
  nieuw140 = ruw140
    .filter((a) => { const p = String(a.path || ""); return a.title && !verv140.has(p) && !verv140.has(p + "/") && !NIEUWS140.test(p) && !NIEUWSTITEL140.test(a.title); })
    .slice(0, 3)
    .map((a) => ({ title: merknaam(a.title), href: BRONTALEN.includes(lang) ? localizeExisting(a.path, lang, validPaths) : a.path }));
} catch (e) { nieuw140 = []; }
const kcHref140 = lp("/kenniscentrum/");
const faqLd = {''')
    # sectie ingangen: direct voor de vergelijkingssectie
    i = t.find("{c.compare.title}")
    s = t.rfind("<section", 0, i)
    if i < 0 or s < 0: fail.append(P + ": compare-sectie")
    sec1 = '''{vragen140.length > 0 && (
<section class="vragen140" data-b2b="home-vragen">
  <div class="wrap" style="display:block">
    <h2 class="section-title center">{c.vragen140.title}</h2>
    <p class="lead center" style="margin:0 0 32px">{c.vragen140.lead}</p>
    <div class="v140-grid">
      {vragen140.map((v) => (
        <a class="v140-card" href={v.href}>
          <h3>{v.h}</h3>
          <p>{v.p}</p>
          <span class="readmore">{c.vragen140.cta} &rarr;</span>
        </a>
      ))}
    </div>
  </div>
</section>
)}

'''
    t = t[:s] + sec1 + t[s:]
    anker2 = '<section class="itc-sec">'
    if t.count(anker2) != 1: fail.append(P + ": itc-sec")
    sec2 = '''{nieuw140.length > 0 && c.nieuw140 && (
<section class="nieuw140 bg-soft">
  <div class="wrap" style="display:block">
    <h2 class="section-title center">{c.nieuw140.title}</h2>
    <p class="lead center" style="margin:0 0 32px">{c.nieuw140.lead}</p>
    <div class="n140-grid">
      {nieuw140.map((a) => (
        <a class="n140-card" href={a.href}>
          <h3>{a.title}</h3>
          <span class="readmore">{c.nieuw140.more} &rarr;</span>
        </a>
      ))}
    </div>
    <div class="center" style="margin-top:28px"><a class="btn btn-light" href={kcHref140}>{c.nieuw140.all}</a></div>
  </div>
</section>
)}

'''
    t = t.replace(anker2, sec2 + anker2)
    css_oud = ".glass-stats { display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; margin-bottom: 18px; }"
    if t.count(css_oud) != 1: fail.append(P + ": glass-stats css")
    t = t.replace(css_oud, ".glass-stats { display: grid; grid-template-columns: repeat(2, 1fr); gap: 10px; margin-bottom: 18px; }\n  .v140-grid, .n140-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 18px; }\n  .v140-card, .n140-card { display: flex; flex-direction: column; gap: 8px; background: #fff; border: 1px solid #e3e9f2; border-radius: var(--radius); padding: 22px; text-decoration: none; color: inherit; transition: border-color .15s, transform .15s; }\n  .v140-card:hover, .n140-card:hover { border-color: var(--blue, #037ACB); transform: translateY(-2px); }\n  .v140-card h3, .n140-card h3 { font-size: 18px; margin: 0; }\n  .v140-card p { font-size: 15px; color: #4a5a70; margin: 0; flex: 1; }\n  .n140-card h3 { flex: 1; font-size: 17px; line-height: 1.35; }")
    schrijf(P, t)

# ---------- 3. tarieven-content.js ----------
P = "src/data/tarieven-content.js"; t = lees(P)
if "P140" not in t:
    anker = 'for (const taal of ["en", "de", "fr", "es", "ro"]) {\n  tarievenContent[taal] = vulRest('
    if t.count(anker) != 1: fail.append(P + ": anker vulRest")
    blok = r'''// Patch 140 (9 dec 2026, akkoord Floor): Pro "op maat", losse prijzen en staffel
// vanaf 10 stuks, keuzehulp onder 25 medewerkers, 3 extra veelgestelde vragen.
const P140 = {
  nl: { pro: ["Op maat", "op basis van de gekozen modules"], note: "Losse afname per kandidaat: persoonlijkheidstest €94,-, capaciteitentest €64,-, 360 graden feedback €94,-. Vanaf 10 stuks geldt een staffelprijs in overleg. ",
    tier: ["Minder dan 25", "Bij <b>minder dan 25 medewerkers</b> is losse afname meestal het handigst: geen vaste kosten, je betaalt per kandidaat. Vanaf 10 afnames geldt een staffelprijs."],
    faqs: [
      { q: "Kan ik assessments afnemen zonder abonnement?", a: "Ja. Je kunt per assessment afnemen zonder vaste kosten. Een persoonlijkheidstest kost €94,-, een capaciteitentest €64,- en een 360 graden feedback €94,- per kandidaat. Draai je meerdere trajecten per jaar, dan is een jaarlicentie met eigen portal meestal voordeliger." },
      { q: "Is er korting bij grotere aantallen?", a: "Ja. Vanaf 10 afnames geldt een staffelprijs. Die stemmen we in overleg af, afhankelijk van het aantal en de assessments die je inzet." },
      { q: "Zijn er extra kosten?", a: "Bij losse afname betaal je alleen per kandidaat. Bij een jaarlicentie komen er eenmalige inrichtingskosten bij, afhankelijk van het onboardingpakket: Light is gratis, Basic kost vanaf €1.750,- en Pro vanaf €3.750,-." } ] },
  en: { pro: ["Custom", "based on the modules you choose"], note: "Single use per candidate: personality test €94, ability test €64, 360-degree feedback €94. From 10 units a volume price applies, by arrangement. ",
    tier: ["Under 25", "With <b>fewer than 25 employees</b> single use is usually easiest: no fixed costs, you pay per candidate. From 10 assessments a volume price applies."],
    faqs: [
      { q: "Can I use assessments without a subscription?", a: "Yes. You can buy per assessment with no fixed costs. A personality test costs €94, an ability test €64 and a 360-degree feedback €94 per candidate. If you run several projects a year, an annual licence with your own portal is usually better value." },
      { q: "Is there a discount for larger volumes?", a: "Yes. From 10 assessments a volume price applies. We agree it with you, depending on the number and the assessments you use." },
      { q: "Are there any extra costs?", a: "With single use you only pay per candidate. An annual licence adds a one-off setup fee depending on the onboarding package: Light is free, Basic starts at €1,750 and Pro at €3,750." } ] },
  de: { pro: ["Individuell", "je nach gewählten Modulen"], note: "Einzelabnahme pro Kandidat: Persönlichkeitstest 94 €, Fähigkeitstest 64 €, 360-Grad-Feedback 94 €. Ab 10 Stück gilt ein Staffelpreis nach Absprache. ",
    tier: ["Unter 25", "Bei <b>weniger als 25 Mitarbeitern</b> ist die Einzelabnahme meist am einfachsten: keine Fixkosten, Sie zahlen pro Kandidat. Ab 10 Tests gilt ein Staffelpreis."],
    faqs: [
      { q: "Kann ich Assessments ohne Abonnement nutzen?", a: "Ja. Sie können einzelne Assessments ohne Fixkosten bestellen. Ein Persönlichkeitstest kostet 94 €, ein Fähigkeitstest 64 € und ein 360-Grad-Feedback 94 € pro Kandidat. Bei mehreren Projekten pro Jahr ist eine Jahreslizenz mit eigenem Portal meist günstiger." },
      { q: "Gibt es Rabatt bei größeren Mengen?", a: "Ja. Ab 10 Tests gilt ein Staffelpreis. Diesen stimmen wir mit Ihnen ab, je nach Anzahl und eingesetzten Assessments." },
      { q: "Fallen zusätzliche Kosten an?", a: "Bei der Einzelabnahme zahlen Sie nur pro Kandidat. Bei einer Jahreslizenz kommen einmalige Einrichtungskosten je nach Onboarding-Paket hinzu: Light ist kostenlos, Basic ab 1.750 € und Pro ab 3.750 €." } ] },
  fr: { pro: ["Sur mesure", "selon les modules choisis"], note: "Achat à l'unité par candidat : test de personnalité 94 €, test d'aptitudes 64 €, feedback 360° 94 €. À partir de 10 unités, un tarif dégressif s'applique, sur accord. ",
    tier: ["Moins de 25", "Avec <b>moins de 25 collaborateurs</b>, l'achat à l'unité est généralement le plus simple : pas de frais fixes, vous payez par candidat. À partir de 10 évaluations, un tarif dégressif s'applique."],
    faqs: [
      { q: "Puis-je utiliser des évaluations sans abonnement ?", a: "Oui. Vous pouvez acheter à l'unité, sans frais fixes. Un test de personnalité coûte 94 €, un test d'aptitudes 64 € et un feedback 360° 94 € par candidat. Si vous menez plusieurs projets par an, une licence annuelle avec votre propre portail est généralement plus avantageuse." },
      { q: "Y a-t-il une remise pour de plus grands volumes ?", a: "Oui. À partir de 10 évaluations, un tarif dégressif s'applique. Nous le convenons avec vous, selon le nombre et les évaluations utilisées." },
      { q: "Y a-t-il des frais supplémentaires ?", a: "À l'unité, vous ne payez que par candidat. Une licence annuelle comporte des frais de mise en place uniques selon le pack d'onboarding : Light est gratuit, Basic à partir de 1 750 € et Pro à partir de 3 750 €." } ] },
  es: { pro: ["A medida", "según los módulos elegidos"], note: "Compra suelta por candidato: test de personalidad 94 €, test de aptitudes 64 €, feedback 360° 94 €. A partir de 10 unidades se aplica un precio escalonado, a convenir. ",
    tier: ["Menos de 25", "Con <b>menos de 25 empleados</b> la compra suelta suele ser lo más práctico: sin costes fijos, paga por candidato. A partir de 10 evaluaciones se aplica un precio escalonado."],
    faqs: [
      { q: "¿Puedo usar evaluaciones sin suscripción?", a: "Sí. Puede comprar evaluaciones sueltas sin costes fijos. Un test de personalidad cuesta 94 €, un test de aptitudes 64 € y un feedback 360° 94 € por candidato. Si realiza varios procesos al año, una licencia anual con portal propio suele salir más a cuenta." },
      { q: "¿Hay descuento por volumen?", a: "Sí. A partir de 10 evaluaciones se aplica un precio escalonado. Lo acordamos con usted según el número y las evaluaciones que utilice." },
      { q: "¿Hay costes adicionales?", a: "En la compra suelta solo paga por candidato. Una licencia anual incluye un coste único de configuración según el paquete de onboarding: Light es gratuito, Basic desde 1.750 € y Pro desde 3.750 €." } ] },
  ro: { pro: ["Personalizat", "în funcție de modulele alese"], note: "Achiziție individuală per candidat: test de personalitate 94 €, test de aptitudini 64 €, feedback 360° 94 €. De la 10 bucăți se aplică un preț în trepte, prin acord. ",
    tier: ["Sub 25", "La <b>mai puțin de 25 de angajați</b>, achiziția individuală este de obicei cea mai simplă: fără costuri fixe, plătiți per candidat. De la 10 evaluări se aplică un preț în trepte."],
    faqs: [
      { q: "Pot folosi evaluări fără abonament?", a: "Da. Puteți cumpăra evaluări individuale fără costuri fixe. Un test de personalitate costă 94 €, un test de aptitudini 64 € și un feedback 360° 94 € per candidat. Dacă derulați mai multe procese pe an, o licență anuală cu portal propriu este de obicei mai avantajoasă." },
      { q: "Există reducere pentru volume mai mari?", a: "Da. De la 10 evaluări se aplică un preț în trepte. Îl stabilim împreună, în funcție de număr și de evaluările folosite." },
      { q: "Există costuri suplimentare?", a: "La achiziția individuală plătiți doar per candidat. La o licență anuală se adaugă un cost unic de configurare, în funcție de pachetul de onboarding: Light este gratuit, Basic de la 1.750 € și Pro de la 3.750 €." } ] },
};
for (const [taal, v] of Object.entries(P140)) {
  const t = tarievenContent[taal];
  if (!t) continue;
  t.plans[2].price = v.pro[0]; t.plans[2].priceFrom = false; t.plans[2].priceNote = v.pro[1];
  t.plansNote = v.note + t.plansNote;
  t.fit.tiers = [v.tier[0], ...t.fit.tiers];
  t.fit.out = [v.tier[1], ...t.fit.out];
  t.faqs = [...t.faqs, ...v.faqs];
}

'''
    t = t.replace(anker, blok + anker)
    # 36+ i.p.v. 37 (besluit Floor), in alle talen na het aanvullen
    eind = "Object.assign(tarievenContent, vulAan(tarievenContent));"
    if t.count(eind) != 1: fail.append(P + ": anker vulAan")
    t = t.replace(eind, eind + '''
// Patch 140: overal 36+ vragenlijsten (gelijk aan de homepage).
const _n140 = (s) => (typeof s === "string" ? s.replace(/\\b37\\b/g, "36+") : s);
for (const t of Object.values(tarievenContent)) {
  for (const p of t.plans || []) for (const g of p.groups || []) g.items = g.items.map(_n140);
  for (const r of (t.compare && t.compare.rows) || []) { r.pay = _n140(r.pay); r.adv = _n140(r.adv); r.pro = _n140(r.pro); }
}
// De brontalen toonden hier nog Nederlands ("37 vragenlijsten"); nu in de eigen taal.
const _v140 = { en: ["36+ questionnaires", "36+ + custom"], de: ["36+ Fragebögen", "36+ + individuell"], fr: ["36+ questionnaires", "36+ + sur mesure"], es: ["36+ cuestionarios", "36+ + a medida"], ro: ["36+ chestionare", "36+ + personalizat"] };
for (const [taal, [vl, mw]] of Object.entries(_v140)) {
  const t = tarievenContent[taal]; if (!t) continue;
  for (const p of t.plans || []) for (const g of p.groups || []) g.items = g.items.map((s) => (s === "36+ vragenlijsten" ? vl : s));
  for (const r of (t.compare && t.compare.rows) || []) if (r.adv === "36+ + maatwerk") r.adv = mw;
}''')
    schrijf(P, t)

# ---------- 4. oud cijfer 10.000 ----------
P = "src/pages/assessments/[slug].astro"; t = lees(P)
if "10.000+ deelnemers" in t:
    t = t.replace("10.000+ deelnemers", "242.000 afnames per jaar"); schrijf(P, t)
P = "src/data/assessments.js"; t = lees(P)
if "10.000+ professionals gingen je voor." in t:
    t = t.replace("10.000+ professionals gingen je voor.", "Ruim 1.200 organisaties gingen je voor."); schrijf(P, t)
P = "src/data/assessments-i18n.js"; t = lees(P); t0 = t
t = t.replace("More than 10,000 professionals preceded you.", "More than 1,200 organisations went before you.")
t = t.replace("Mehr als 10.000 Fachleute sind Ihnen vorausgegangen.", "Mehr als 1.200 Organisationen sind Ihnen vorausgegangen.")
t = re.sub(r"Plus de 10[\s  ]000 professionnels vous ont précédé\.", "Plus de 1 200 organisations vous ont précédé.", t)
t = t.replace("Más de 10.000 profesionales le precedieron.", "Más de 1.200 organizaciones le precedieron.")
t = t.replace("Peste 10.000 de profesioniști v-au precedat.", "Peste 1.200 de organizații v-au precedat.")
if t != t0: schrijf(P, t)
P = "src/data/online-assessments-content.js"; t = lees(P); t0 = t
V = [
 ("Online assessments | 10.000+ deelnemers, 4,9 sterren", "Online assessments | 242.000 afnames per jaar, 4,9 op Google"),
 ("Beoordeeld met 4,9 sterren door 10.000+ deelnemers.", "242.000 afnames per jaar bij 1.200+ organisaties, 4,9 sterren op Google."),
 ("Online assessments | 10,000+ participants, 4.9 stars", "Online assessments | 242,000 assessments a year, 4.9 on Google"),
 ("Rated 4.9 stars by 10,000+ participants.", "242,000 assessments a year at 1,200+ organisations, 4.9 stars on Google."),
 ("Online-Assessments | 10.000+ Teilnehmer, 4,9 Sterne", "Online-Assessments | 242.000 Tests pro Jahr, 4,9 bei Google"),
 ("Mit 4,9 Sternen von über 10.000 Teilnehmern bewertet.", "242.000 Tests pro Jahr bei über 1.200 Organisationen, 4,9 Sterne bei Google."),
 ("Assessments en línea | 10.000+ participantes, 4,9 estrellas", "Assessments en línea | 242.000 evaluaciones al año, 4,9 en Google"),
 ("Valorados con 4,9 estrellas por más de 10.000 participantes.", "242.000 evaluaciones al año en más de 1.200 organizaciones, 4,9 estrellas en Google."),
 ("Assessment-e online | 10.000+ participanți, 4,9 stele", "Assessment-e online | 242.000 evaluări pe an, 4,9 pe Google"),
 ("Evaluate cu 4,9 stele de peste 10.000 de participanți.", "242.000 evaluări pe an la peste 1.200 de organizații, 4,9 stele pe Google."),
]
for a, b in V: t = t.replace(a, b)
t = re.sub(r"Assessments en ligne \| 10[\s  ]000\+ participants, 4,9 étoiles", "Assessments en ligne | 242 000 évaluations par an, 4,9 sur Google", t)
t = re.sub(r"Notés 4,9 étoiles par plus de 10[\s  ]000 participants\.", "242 000 évaluations par an dans plus de 1 200 organisations, 4,9 étoiles sur Google.", t)
if t != t0: schrijf(P, t)
rest = [p for p in ["src/pages/assessments/[slug].astro", "src/data/assessments.js", "src/data/assessments-i18n.js", "src/data/online-assessments-content.js"] if re.search(r"10[.,\s  ]000", lees(p))]
if rest: print("  LET OP: nog 10.000 in", rest)

if fail:
    print("FOUT:", *fail, sep="\n  "); sys.exit(1)
print("Python-patch klaar.")
PYIN
echo; echo "== DeepL voor $TALEN =="
[ -n "${DEEPL_API_KEY:-}" ] || { echo "STOP: DEEPL_API_KEY ontbreekt in de Codespace"; exit 1; }
for F in homepage-content.js tarieven-content.js assessments.js online-assessments-content.js; do
  HSF_ONLY=$F node scripts/hsf-translate-content.mjs $TALEN > /tmp/deepl-140-$F.log 2>&1 || { echo "DeepL mislukt voor $F, zie /tmp/deepl-140-$F.log"; tail -20 /tmp/deepl-140-$F.log; exit 1; }
  echo "  $F: $(tail -1 /tmp/deepl-140-$F.log)"
done
grep -q '"Waar wil je mee aan de slag?"' src/data/translations-content/sv.json && echo "  vertaling homepage sv ok" || { echo "  vertaling homepage sv ontbreekt"; exit 1; }
grep -q '"Minder dan 25"' src/data/translations-content/sv.json && echo "  vertaling tarieven sv ok" || { echo "  vertaling tarieven sv ontbreekt"; exit 1; }
echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-140.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-140.log 2>&1 || { echo "Build mislukt, zie /tmp/build-140.log"; tail -30 /tmp/build-140.log; exit 1; }
echo "Build ok."
ok() { grep -q "$2" "$1" && echo "  ok: $3" || { echo "  FOUT: $3 ($1)"; exit 1; }; }
niet() { if grep -q "$2" "$1"; then echo "  FOUT: $3 ($1)"; exit 1; else echo "  ok: $3"; fi; }
ok dist/index.html 'data-b2b="home-vragen"' "homepage blok HR-vragen"
ok dist/index.html 'taalversies' "cijferbalk NL"
ok dist/index.html 'Schmidt' "bron rendementsclaim"
ok dist/index.html 'advies/selectie-assessment' "link naar selectiehub"
grep -q 'n140-card' dist/index.html && echo "  ok: nieuwste artikelen" || echo "  LET OP: geen artikelblok (Sanity gaf niets), rest gaat door"
ok dist/en/index.html 'language versions' "cijferbalk EN"
niet dist/sv/index.html 'Waar wil je mee aan de slag' "homepage SV vertaald"
ok dist/tarieven/index.html 'Minder dan 25' "keuzehulp onder 25"
ok dist/tarieven/index.html 'Zijn er extra kosten' "extra FAQ"
ok dist/tarieven/index.html '€94' "losse prijzen"
niet dist/tarieven/index.html '37 vragenlijsten' "36+ vragenlijsten"
niet dist/tarieven/index.html 'proefafname' "geen proefafname"
ok dist/en/tarieven/index.html '36+ questionnaires' "EN 36+"
niet dist/sv/tarieven/index.html 'Minder dan 25' "tarieven SV vertaald"
N=$(grep -rl '10.000+ deelnemers' dist/assessments dist/online-assessments 2>/dev/null | wc -l); echo "  pagina's met oud cijfer 10.000: $N"
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add src/components/Home.astro src/data/homepage-content.js src/data/tarieven-content.js "src/pages/assessments/[slug].astro" src/data/assessments.js src/data/assessments-i18n.js src/data/online-assessments-content.js src/data/translations-content/
git commit -q -m "Week 50: homepage (cijferbalk, onderbouwde claim, ingangen per HR-vraag, nieuwste artikelen) en tarieven (Pro op maat, losse prijzen, staffel vanaf 10, keuzehulp onder 25, FAQ), alle talen (patch 140)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy controleert Claude de homepage en /tarieven/ in nl, en en sv."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
