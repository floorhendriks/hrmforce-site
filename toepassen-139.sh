#!/usr/bin/env bash
# toepassen-139.sh  (hrmforce-site, 9 december 2026)
# Besluit Floor 9 dec: kenniscentrum indelen volgens variant C.
#  1. Hoofdindeling per toepassing: Selectie & werving, Ontwikkeling, Leiderschap,
#     Teams, Kosten & kiezen, Aanbod & platform, plus Voor kandidaten en Nieuws.
#     Tweede filter: meetdomein (persoonlijkheid, capaciteiten, drijfveren,
#     competenties, 360 graden feedback, welzijn). Per cluster een link naar de
#     hoofdpagina (koopintentie). URL's van artikelen veranderen niet.
#  2. Labels in nl, en, de, fr, es, ro met de hand; de andere 21 talen via DeepL
#     (alleen kenniscentrum-content.js). Artikelen: andere talen tonen de Engelse set.
#  3. Tijdelijke sitemap /sitemap-opschoning.xml met de oude wekelijkse updates
#     (noindex), om ze sneller uit Google te krijgen.
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-139
BR=patch-139
TALEN="pl da sv it pt tr fi nb el cs uk hu lt bg sk sl et lv hr sr ru"
cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PYIN'
import pathlib, sys, re
fail=[]
def rep(t, old, new, name):
    n=t.count(old)
    if n!=1: fail.append(f"{name}: {old[:70]!r} {n}x"); return t
    return t.replace(old,new)

# ---------- Kenniscentrum.astro ----------
p=pathlib.Path("src/components/Kenniscentrum.astro"); t=p.read_text(encoding="utf-8")
if "Patch 139" not in t:
    t=rep(t, 'function firstImage(body) {', r'''// Patch 139: indeling variant C. Hoofdindeling per toepassing (clusters voor
// werkgevers), plus "Voor kandidaten" en "Nieuws". Tweede filter: meetdomein.
// De oude CATS blijven alleen voor de getekende omslag. Volgorde: specifiek
// naar algemeen; het eerste cluster dat matcht wint. Titel en pad tellen mee.
const CLUSTERS = [
  { key: "nieuws", kw: ["- week", "wekelijkse update", "in hrmforce", "hrmforce portal", "nieuw in", "release", "update", "lancering", "white label", "superuser", "facturatie", "authenticatie", "kandidatenaccount", "rapportagepublicatie", "new in", "neu in", "nouveau", "novedad"] },
  { key: "kandidaten", kw: ["oefentest", "oefenen", "oefen-assessment", "oefenvragen", "voorbereid", "slagen", "hoe maak je", "hoe bereid", " iq ", " iq-", "mbti", "16 types", "16 persoonlijkheid", "kleurentest", "kleuren test", "enneagram", "studiekeuze", "beroepskeuze", "jouw persoonlijkheid", "practice test", "prepare for", "study choice", "üben", "vorbereit", "studienwahl", "préparer", "preparar", "pregăt"] },
  { key: "kosten", kw: ["kost", "prijs", "tarie", "budget", "roi", "rendement", "kiezen", "vergelijk", "bureau", "aanbieder", "leverancier", "avg", "privacy", "gdpr", "cost", "price", "pricing", "choose", "compare", "kosten", "preis", "auswahl eines", "coût", "prix", "coste", "precio", "cost", "preț"] },
  { key: "platform", kw: ["online assessment", "platform", "software", "portal", "koppeling", "integratie", " api ", " ai ", " ai-", "(ai)", "kunstmatige", "algoritme", "digitaal", "digitale", "tool", "integration", "plattform", "plateforme", "plataforma", "platformă"] },
  { key: "leiderschap", kw: ["leider", "leidinggev", "management", "manager", "executive", "directie", "bestuur", "leadership", "führ", "leader", "liderazgo", "lider"] },
  { key: "teams", kw: ["team", "samenwerk", "groepsrol", "lencioni", "belbin", "groepsdynamiek", "conflict", "cultuur", "collaborat", "zusammenarbeit", "équipe", "equipo", "echip"] },
  { key: "selectie", kw: ["selectie", "werving", "recruit", "sollicit", "kandidaat", "kandidaten", "matching", "matchprofiel", "aanname", "vacature", "functieprofiel", "hire", "hiring", "selection", "auswahl", "rekrutier", "sélection", "recrut", "selección", "reclut", "selecți"] },
  { key: "ontwikkeling", kw: ["ontwikkel", "360", "feedback", "coaching", "competentie", "talent", "groei", "leren", "leerstijl", "training", "gesprek", "beoordel", "functioneren", "verzuim", "veerkracht", "welzijn", "stress", "burn-out", "burnout", "drijfveer", "motivat", "engagement", "betrokkenheid", "development", "learning", "entwicklung", "développement", "desarrollo", "dezvoltare"] },
];
const DOMEINEN = [
  { key: "feedback360", kw: ["360", "feedback"] },
  { key: "capaciteiten", kw: ["capaciteit", "cognit", "intelligentie", " iq ", " iq-", "abstract", "numeriek", "verbaal", "redeneer", "ability", "aptitude", "fähigkeit", "cognici", "cogniți"] },
  { key: "drijfveren", kw: ["drijfveer", "drijfveren", "motivat", "waarden", "engagement", "drives", "antrieb", "motivaci", "motivați"] },
  { key: "competenties", kw: ["competentie", "competenc", "kompetenz", "vaardighe", "skills"] },
  { key: "persoonlijkheid", kw: ["persoonlijk", "big five", "big 5", "big fifty", "disc", "karakter", "temperament", "typolog", "jung", "kleuren", "personality", "persönlich", "personnalit", "personalidad", "personalitate"] },
  { key: "welzijn", kw: ["veerkracht", "stress", "burn-out", "burnout", "vitaliteit", "verzuim", "welzijn", "mentale", "resilien", "wellbeing", "well-being"] },
];
// Hoofdpagina per cluster: elk cluster linkt naar de pagina met koopintentie.
const HUBS = { selectie: "/advies/selectie-assessment/", ontwikkeling: "/assessments/ontwikkelassessment/", leiderschap: "/advies/executive-assessment/", teams: "/assessments/teamanalyse/", kosten: "/tarieven/", platform: "/online-assessments/", kandidaten: "/voorbereiding/" };
function kies(lijst, tekst, standaard) {
  const s = (tekst || "").toLowerCase();
  for (const c of lijst) if (c.kw.some((k) => s.includes(k))) return c.key;
  return standaard;
}
const domeinVan = (a) => kies(DOMEINEN, " " + (a.title || "") + " ", "");
// Zonder treffer beslist het meetdomein: competenties, drijfveren, 360 en welzijn
// horen bij ontwikkeling, de rest bij selectie.
const clusterVan = (a) => kies(CLUSTERS, " " + (a.title || "") + " " + String(a.path || "").replace(/[-/]/g, " ") + " ", ["competenties", "drijfveren", "feedback360", "welzijn"].includes(domeinVan(a)) ? "ontwikkeling" : "selectie");
function firstImage(body) {''', "kc: clusters")
    t=rep(t, 'return { title: p.title, path: p.path, date: p.date, cat: key, catLabel: t.cats[key] || t.cats.overig,',
             'const cl = clusterVan(p); const dom = domeinVan(p);\n    return { title: p.title, path: p.path, date: p.date, cat: key, cl, dom, catLabel: (t.clusters && t.clusters[cl]) || t.cats[key] || t.cats.overig,', "kc: map")
    t=rep(t, 'const activeCats = CATS.concat([{ key: "overig" }]).filter((c) => catCounts[c.key]).map((c) => ({ key: c.key, label: t.cats[c.key] }));',
             '''const activeCats = CATS.concat([{ key: "overig" }]).filter((c) => catCounts[c.key]).map((c) => ({ key: c.key, label: t.cats[c.key] }));
// Patch 139: tellingen per cluster en per meetdomein, en de hoofdpagina per cluster.
const clCounts = {}; const domCounts = {};
rest.forEach((p) => { clCounts[p.cl] = (clCounts[p.cl] || 0) + 1; if (p.dom) domCounts[p.dom] = (domCounts[p.dom] || 0) + 1; });
const activeClusters = CLUSTERS.map((c) => c.key).sort((a, b) => ["selectie","ontwikkeling","leiderschap","teams","kosten","platform","kandidaten","nieuws"].indexOf(a) - ["selectie","ontwikkeling","leiderschap","teams","kosten","platform","kandidaten","nieuws"].indexOf(b)).filter((k) => clCounts[k]).map((k) => ({ key: k, label: (t.clusters || {})[k] || k }));
const activeDomeinen = DOMEINEN.map((d) => d.key).filter((k) => domCounts[k]).map((k) => ({ key: k, label: (t.domeinen || {})[k] || k }));
const hubLinks = Object.entries(HUBS).map(([k, pad]) => ({ key: k, href: localizeExisting(pad, lang, validPaths), label: (t.hubs || {})[k] || "" })).filter((h) => h.label);''', "kc: counts")
    t=rep(t, '''          <div class="kc-chips" role="group" aria-label={t.allThemes}>
            <button class="chip is-active" data-cat="">{t.allThemes} ({rest.length})</button>
            {activeCats.map((c) => <button class="chip" data-cat={c.key}>{c.label} ({catCounts[c.key]})</button>)}
          </div>''', '''          <div class="kc-chips" role="group" aria-label={t.allThemes}>
            <button class="chip is-active" data-cat="">{t.allThemes} ({rest.length})</button>
            {activeClusters.map((c) => <button class="chip" data-cat={c.key}>{c.label} ({clCounts[c.key]})</button>)}
          </div>
          {activeDomeinen.length > 0 && (
            <div class="kc-chips kc-dom" role="group" aria-label={t.domeinLabel || ""}>
              <span class="kc-domlabel">{t.domeinLabel}</span>
              {activeDomeinen.map((d) => <button class="chip chip-sm" data-dom={d.key}>{d.label} ({domCounts[d.key]})</button>)}
            </div>
          )}
          {hubLinks.map((h) => <a class="kc-hub" href={h.href} data-hub={h.key} hidden>{h.label} &rarr;</a>)}''', "kc: chips")
    t=rep(t, '<a class="post" href={artikelHref(p.path)} data-cat={p.cat} data-title={p.title.toLowerCase()}>',
             '<a class="post" href={artikelHref(p.path)} data-cat={p.cl} data-dom={p.dom} data-title={p.title.toLowerCase()}>', "kc: post attrs")
    t=rep(t, '  .result-count{color:var(--muted);font-size:14px;margin:0 2px 18px}',
             '''  .result-count{color:var(--muted);font-size:14px;margin:0 2px 18px}
  .kc-dom{align-items:center}
  .kc-domlabel{color:var(--muted);font-size:13px;font-weight:700;margin-right:4px}
  .chip-sm{font-size:12.5px;padding:6px 12px;font-weight:600}
  .chip-sm.is-active{background:var(--blue);border-color:var(--blue)}
  .kc-hub{display:inline-block;color:var(--accent);font-weight:700;font-size:15px;text-decoration:none}
  .kc-hub:hover{text-decoration:underline}''', "kc: css")
    t=rep(t, '''    const chips = Array.from(document.querySelectorAll(".chip[data-cat]"));''', '''    const chips = Array.from(document.querySelectorAll(".chip[data-cat]"));
    const domChips = Array.from(document.querySelectorAll(".chip[data-dom]"));
    const hubs = Array.from(document.querySelectorAll(".kc-hub"));
    let dom = "";''', "kc: js vars")
    t=rep(t, '''        const okCat = !cat || p.dataset.cat === cat;''', '''        const okCat = (!cat || p.dataset.cat === cat) && (!dom || p.dataset.dom === dom);''', "kc: js filter")
    t=rep(t, '''      noResult.hidden = shown !== 0;
    }''', '''      noResult.hidden = shown !== 0;
      hubs.forEach((h) => { h.hidden = !cat || h.dataset.hub !== cat; });
    }
    domChips.forEach((ch) => ch.addEventListener("click", () => {
      const aan = !ch.classList.contains("is-active");
      domChips.forEach((x) => x.classList.remove("is-active"));
      if (aan) ch.classList.add("is-active");
      dom = aan ? ch.dataset.dom : "";
      apply();
    }));''', "kc: js dom")
    t=rep(t, '''      q.value = ""; cat = ""; chips.forEach''', '''      q.value = ""; cat = ""; dom = ""; domChips.forEach((x) => x.classList.remove("is-active")); chips.forEach''', "kc: js reset")
    p.write_text(t, encoding="utf-8"); print("  aangepast: Kenniscentrum.astro")
else: print("  al aanwezig: Kenniscentrum.astro")

# ---------- kenniscentrum-content.js ----------
L = {
 "nl": ('{ selectie: "Selectie & werving", ontwikkeling: "Ontwikkeling", leiderschap: "Leiderschap", teams: "Teams", kosten: "Kosten & kiezen", platform: "Aanbod & platform", kandidaten: "Voor kandidaten", nieuws: "Nieuws" }',
        '{ persoonlijkheid: "Persoonlijkheid", capaciteiten: "Capaciteiten", drijfveren: "Drijfveren", competenties: "Competenties", feedback360: "360 graden feedback", welzijn: "Welzijn & veerkracht" }',
        '{ selectie: "Alles over het selectie-assessment", ontwikkeling: "Bekijk het ontwikkelassessment", leiderschap: "Assessment voor leidinggevenden", teams: "Bekijk de teamanalyse", kosten: "Bekijk de tarieven", platform: "Bekijk onze online assessments", kandidaten: "Zo bereid je je voor op een assessment" }',
        '"Wat wil je meten?"'),
 "en": ('{ selectie: "Recruitment & selection", ontwikkeling: "Development", leiderschap: "Leadership", teams: "Teams", kosten: "Costs & choosing", platform: "Offering & platform", kandidaten: "For candidates", nieuws: "News" }',
        '{ persoonlijkheid: "Personality", capaciteiten: "Abilities", drijfveren: "Drives", competenties: "Competencies", feedback360: "360-degree feedback", welzijn: "Wellbeing & resilience" }',
        '{ selectie: "All about the selection assessment", ontwikkeling: "See the development assessment", leiderschap: "Assessment for managers", teams: "See the team analysis", kosten: "See our pricing", platform: "See our online assessments", kandidaten: "How to prepare for an assessment" }',
        '"What do you want to measure?"'),
 "de": ('{ selectie: "Rekrutierung & Auswahl", ontwikkeling: "Entwicklung", leiderschap: "Führung", teams: "Teams", kosten: "Kosten & Auswahl", platform: "Angebot & Plattform", kandidaten: "Für Kandidaten", nieuws: "Neuigkeiten" }',
        '{ persoonlijkheid: "Persönlichkeit", capaciteiten: "Fähigkeiten", drijfveren: "Antriebe", competenties: "Kompetenzen", feedback360: "360-Grad-Feedback", welzijn: "Wohlbefinden & Resilienz" }',
        '{ selectie: "Alles über das Auswahl-Assessment", ontwikkeling: "Zum Entwicklungs-Assessment", leiderschap: "Assessment für Führungskräfte", teams: "Zur Teamanalyse", kosten: "Zu den Preisen", platform: "Zu unseren Online-Assessments", kandidaten: "So bereiten Sie sich auf ein Assessment vor" }',
        '"Was möchten Sie messen?"'),
 "fr": ('{ selectie: "Recrutement & sélection", ontwikkeling: "Développement", leiderschap: "Leadership", teams: "Équipes", kosten: "Coûts & choix", platform: "Offre & plateforme", kandidaten: "Pour les candidats", nieuws: "Actualités" }',
        '{ persoonlijkheid: "Personnalité", capaciteiten: "Aptitudes", drijfveren: "Motivations", competenties: "Compétences", feedback360: "Feedback à 360 degrés", welzijn: "Bien-être & résilience" }',
        '{ selectie: "Tout sur l\'assessment de sélection", ontwikkeling: "Voir l\'assessment de développement", leiderschap: "Assessment pour managers", teams: "Voir l\'analyse d\'équipe", kosten: "Voir les tarifs", platform: "Voir nos évaluations en ligne", kandidaten: "Se préparer à un assessment" }',
        '"Que voulez-vous mesurer ?"'),
 "es": ('{ selectie: "Reclutamiento y selección", ontwikkeling: "Desarrollo", leiderschap: "Liderazgo", teams: "Equipos", kosten: "Costes y elección", platform: "Oferta y plataforma", kandidaten: "Para candidatos", nieuws: "Noticias" }',
        '{ persoonlijkheid: "Personalidad", capaciteiten: "Aptitudes", drijfveren: "Motivaciones", competenties: "Competencias", feedback360: "Feedback 360 grados", welzijn: "Bienestar y resiliencia" }',
        '{ selectie: "Todo sobre el assessment de selección", ontwikkeling: "Ver el assessment de desarrollo", leiderschap: "Assessment para directivos", teams: "Ver el análisis de equipo", kosten: "Ver las tarifas", platform: "Ver nuestras evaluaciones online", kandidaten: "Cómo prepararse para un assessment" }',
        '"¿Qué quieres medir?"'),
 "ro": ('{ selectie: "Recrutare & selecție", ontwikkeling: "Dezvoltare", leiderschap: "Leadership", teams: "Echipe", kosten: "Costuri & alegere", platform: "Ofertă & platformă", kandidaten: "Pentru candidați", nieuws: "Noutăți" }',
        '{ persoonlijkheid: "Personalitate", capaciteiten: "Aptitudini", drijfveren: "Motivații", competenties: "Competențe", feedback360: "Feedback 360 de grade", welzijn: "Bunăstare & reziliență" }',
        '{ selectie: "Totul despre assessmentul de selecție", ontwikkeling: "Vezi assessmentul de dezvoltare", leiderschap: "Assessment pentru manageri", teams: "Vezi analiza de echipă", kosten: "Vezi tarifele", platform: "Vezi evaluările noastre online", kandidaten: "Cum te pregătești pentru un assessment" }',
        '"Ce vrei să măsori?"'),
}
p=pathlib.Path("src/data/kenniscentrum-content.js"); t=p.read_text(encoding="utf-8")
if "clusters:" not in t:
    blocks=list(re.finditer(r'\n  ([a-z]{2}): \{', t))
    for lang,(cl,dom,hub,lab) in L.items():
        m=[b for b in blocks if b.group(1)==lang]
        if not m: fail.append("content: taalblok "+lang); continue
    for lang,(cl,dom,hub,lab) in L.items():
        pat=re.compile(r'(\n  '+lang+r': \{.*?\n    cats: \{[^\n]*\},\n)', re.S)
        mm=pat.search(t)
        if not mm: fail.append("content: cats "+lang); continue
        ins=f"    clusters: {cl},\n    domeinen: {dom},\n    hubs: {hub},\n    domeinLabel: {lab},\n"
        t=t[:mm.end()]+ins+t[mm.end():]
    t=t.replace('Filter op thema of zoek direct in ons kenniscentrum.', 'Artikelen voor werkgevers en HR over selectie, ontwikkeling, leiderschap en teams. Filter op toepassing of meetdomein.',1)
    p.write_text(t, encoding="utf-8"); print("  aangepast: kenniscentrum-content.js")
else: print("  al aanwezig: kenniscentrum-content.js")

# ---------- tijdelijke sitemap voor oude wekelijkse updates ----------
p=pathlib.Path("src/pages/sitemap-opschoning.xml.ts")
if not p.exists():
    p.write_text('''// Patch 139: tijdelijke sitemap met de oude wekelijkse updates (noindex), zodat
// Google ze sneller opnieuw bezoekt en uit de index haalt. Weghalen zodra ze
// uit de index zijn (zie werknotities).
import { createClient } from "@sanity/client";
export async function GET() {
  const client = createClient({ projectId: "hqo56w28", dataset: "production", apiVersion: "2024-01-01", useCdn: false });
  const paden = await client.fetch(`*[defined(path) && string::startsWith(path, "/kenniscentrum/wekelijkse-update/")].path`);
  const urls = [...new Set(paden)].map((p) => `  <url><loc>https://hrmforce.com${p.endsWith("/") ? p : p + "/"}</loc><lastmod>2026-12-09</lastmod></url>`).join("\\n");
  const body = `<?xml version="1.0" encoding="UTF-8"?>\\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\\n${urls}\\n</urlset>\\n`;
  return new Response(body, { headers: { "Content-Type": "application/xml; charset=utf-8" } });
}
''', encoding="utf-8"); print("  nieuw: sitemap-opschoning.xml.ts")

if fail:
    print("STOP:"); [print("  "+f) for f in fail]; sys.exit(1)
PYIN

echo; echo "== DeepL voor $TALEN (alleen kenniscentrum-content.js) =="
[ -n "${DEEPL_API_KEY:-}" ] || { echo "STOP: DEEPL_API_KEY ontbreekt in de Codespace"; exit 1; }
HSF_ONLY=kenniscentrum-content.js node scripts/hsf-translate-content.mjs $TALEN > /tmp/deepl-139.log 2>&1 || { echo "DeepL mislukt, zie /tmp/deepl-139.log"; tail -20 /tmp/deepl-139.log; exit 1; }
tail -3 /tmp/deepl-139.log
grep -q '"Selectie & werving"' src/data/translations-content/sv.json && echo "  vertaling sv ok" || { echo "  vertaling sv ontbreekt"; exit 1; }

echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-139.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-139.log 2>&1 || { echo "Build mislukt, zie /tmp/build-139.log"; tail -30 /tmp/build-139.log; exit 1; }
echo "Build ok."
grep -q 'Selectie &amp; werving\|Selectie & werving' dist/kenniscentrum/index.html && echo "  clusters NL ok" || { echo "  clusters NL ontbreken"; exit 1; }
grep -q 'data-hub="selectie"' dist/kenniscentrum/index.html && echo "  hoofdpagina-links ok" || { echo "  hoofdpagina-links ontbreken"; exit 1; }
grep -q 'Recruitment &amp; selection\|Recruitment & selection' dist/en/kenniscentrum/index.html && echo "  clusters EN ok" || { echo "  clusters EN ontbreken"; exit 1; }
if grep -q 'Selectie &amp; werving\|Selectie & werving' dist/sv/kenniscentrum/index.html; then echo "  STOP: sv toont Nederlands"; exit 1; else echo "  clusters SV vertaald ok"; fi
grep -q 'wekelijkse-update' dist/sitemap-opschoning.xml && echo "  sitemap-opschoning ok ($(grep -c '<loc>' dist/sitemap-opschoning.xml) urls)" || { echo "  sitemap-opschoning leeg"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add src/components/Kenniscentrum.astro src/data/kenniscentrum-content.js src/pages/sitemap-opschoning.xml.ts src/data/translations-content/
git commit -q -m "Week 50: kenniscentrum variant C (clusters per toepassing, filter meetdomein, hoofdpagina-links), alle talen; tijdelijke sitemap oude updates (patch 139)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy controleert Claude /kenniscentrum/ in nl, en en sv en dient sitemap-opschoning.xml in bij Search Console."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
