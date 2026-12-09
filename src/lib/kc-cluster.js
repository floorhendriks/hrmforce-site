// Patch 142: clusterindeling van het kenniscentrum (variant C) als gedeelde module,
// zodat ook de artikelpagina weet bij welke hoofdpagina een artikel hoort.
export const CLUSTERS = [
  { key: "nieuws", kw: ["- week", "wekelijkse update", "in hrmforce", "hrmforce portal", "nieuw in", "release", "update", "lancering", "white label", "superuser", "facturatie", "authenticatie", "kandidatenaccount", "rapportagepublicatie", "new in", "neu in", "nouveau", "novedad"] },
  { key: "kandidaten", kw: ["oefentest", "oefenen", "oefen-assessment", "oefenvragen", "voorbereid", "slagen", "hoe maak je", "hoe bereid", " iq ", " iq-", "mbti", "16 types", "16 persoonlijkheid", "kleurentest", "kleuren test", "enneagram", "studiekeuze", "beroepskeuze", "jouw persoonlijkheid", "practice test", "prepare for", "study choice", "üben", "vorbereit", "studienwahl", "préparer", "preparar", "pregăt"] },
  { key: "kosten", kw: ["kost", "prijs", "tarie", "budget", "roi", "rendement", "kiezen", "vergelijk", "bureau", "aanbieder", "leverancier", "avg", "privacy", "gdpr", "cost", "price", "pricing", "choose", "compare", "kosten", "preis", "auswahl eines", "coût", "prix", "coste", "precio", "cost", "preț"] },
  { key: "platform", kw: ["online assessment", "platform", "software", "portal", "koppeling", "integratie", " api ", " ai ", " ai-", "(ai)", "kunstmatige", "algoritme", "digitaal", "digitale", "tool", "integration", "plattform", "plateforme", "plataforma", "platformă"] },
  { key: "leiderschap", kw: ["leider", "leidinggev", "management", "manager", "executive", "directie", "bestuur", "leadership", "führ", "leader", "liderazgo", "lider"] },
  { key: "teams", kw: ["team", "samenwerk", "groepsrol", "lencioni", "belbin", "groepsdynamiek", "conflict", "cultuur", "collaborat", "zusammenarbeit", "équipe", "equipo", "echip"] },
  { key: "selectie", kw: ["selectie", "werving", "recruit", "sollicit", "kandidaat", "kandidaten", "matching", "matchprofiel", "aanname", "vacature", "functieprofiel", "hire", "hiring", "selection", "auswahl", "rekrutier", "sélection", "recrut", "selección", "reclut", "selecți"] },
  { key: "ontwikkeling", kw: ["ontwikkel", "360", "feedback", "coaching", "competentie", "talent", "groei", "leren", "leerstijl", "training", "gesprek", "beoordel", "functioneren", "verzuim", "veerkracht", "welzijn", "stress", "burn-out", "burnout", "drijfveer", "motivat", "engagement", "betrokkenheid", "development", "learning", "entwicklung", "développement", "desarrollo", "dezvoltare"] },
];
export const DOMEINEN = [
  { key: "feedback360", kw: ["360", "feedback"] },
  { key: "capaciteiten", kw: ["capaciteit", "cognit", "intelligentie", " iq ", " iq-", "abstract", "numeriek", "verbaal", "redeneer", "ability", "aptitude", "fähigkeit", "cognici", "cogniți"] },
  { key: "drijfveren", kw: ["drijfveer", "drijfveren", "motivat", "waarden", "engagement", "drives", "antrieb", "motivaci", "motivați"] },
  { key: "competenties", kw: ["competentie", "competenc", "kompetenz", "vaardighe", "skills"] },
  { key: "persoonlijkheid", kw: ["persoonlijk", "big five", "big 5", "big fifty", "disc", "karakter", "temperament", "typolog", "jung", "kleuren", "personality", "persönlich", "personnalit", "personalidad", "personalitate"] },
  { key: "welzijn", kw: ["veerkracht", "stress", "burn-out", "burnout", "vitaliteit", "verzuim", "welzijn", "mentale", "resilien", "wellbeing", "well-being"] },
];
// Hoofdpagina per cluster: elk cluster linkt naar de pagina met koopintentie.
export const HUBS = { selectie: "/advies/selectie-assessment/", ontwikkeling: "/assessments/ontwikkelassessment/", leiderschap: "/advies/executive-assessment/", teams: "/assessments/teamanalyse/", kosten: "/tarieven/", platform: "/online-assessments/", kandidaten: "/voorbereiding/" };
function kies(lijst, tekst, standaard) {
  const s = (tekst || "").toLowerCase();
  for (const c of lijst) if (c.kw.some((k) => s.includes(k))) return c.key;
  return standaard;
}
export const domeinVan = (a) => kies(DOMEINEN, a.title, "");
// Zonder treffer beslist het meetdomein: competenties, drijfveren, 360 en welzijn
// horen bij ontwikkeling, de rest bij selectie.
export const clusterVan = (a) => kies(CLUSTERS, " " + (a.title || "") + " " + String(a.path || "").replace(/[-/]/g, " ") + " ", ["competenties", "drijfveren", "feedback360", "welzijn"].includes(domeinVan(a)) ? "ontwikkeling" : "selectie");
