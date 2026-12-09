// Patch 142: teksten voor de kruislinks tussen pagina's die op elkaar lijken.
// NL is leidend; en, de, fr, es en ro met de hand; de andere talen via DeepL.
import { vulAan } from "./vertaal-inhoud.js";

export const kruislinksContent = {
  nl: {
    "/assessments/leiderschapstest/": { tekst: "Gaat het om een benoeming in directie of senior management? Dan is een executive assessment op maat vaak de betere keuze.", knop: "Bekijk het executive assessment" },
    "/advies/executive-assessment/": { tekst: "Zoek je een online leiderschapstest voor leidinggevenden, zonder maatwerktraject?", knop: "Bekijk de leiderschapstest" },
    "/assessments/big-five/": { tekst: "Twijfel je welke persoonlijkheidstest bij jouw vraag past? Vergelijk de Big Five met DISC en andere tests.", knop: "Persoonlijkheidstests vergelijken" },
  },
  en: {
    "/assessments/leiderschapstest/": { tekst: "Appointing someone to a board or senior management role? A tailored executive assessment is often the better choice.", knop: "See the executive assessment" },
    "/advies/executive-assessment/": { tekst: "Looking for an online leadership test for managers, without a tailored programme?", knop: "See the leadership test" },
  },
  de: {
    "/assessments/leiderschapstest/": { tekst: "Geht es um eine Besetzung in Geschäftsführung oder oberem Management? Dann ist ein maßgeschneidertes Executive Assessment oft die bessere Wahl.", knop: "Zum Executive Assessment" },
    "/advies/executive-assessment/": { tekst: "Sie suchen einen Online-Führungstest für Führungskräfte, ohne maßgeschneidertes Programm?", knop: "Zum Führungstest" },
  },
  fr: {
    "/assessments/leiderschapstest/": { tekst: "Il s'agit d'une nomination à la direction ou au management supérieur ? Un executive assessment sur mesure est alors souvent le meilleur choix.", knop: "Voir l'executive assessment" },
    "/advies/executive-assessment/": { tekst: "Vous cherchez un test de leadership en ligne pour vos managers, sans programme sur mesure ?", knop: "Voir le test de leadership" },
  },
  es: {
    "/assessments/leiderschapstest/": { tekst: "¿Se trata de un nombramiento en la dirección o la alta gerencia? Entonces un executive assessment a medida suele ser la mejor opción.", knop: "Ver el executive assessment" },
    "/advies/executive-assessment/": { tekst: "¿Busca un test de liderazgo online para mandos, sin un programa a medida?", knop: "Ver el test de liderazgo" },
  },
  ro: {
    "/assessments/leiderschapstest/": { tekst: "Este vorba despre o numire în conducere sau în managementul superior? Atunci un executive assessment personalizat este adesea alegerea mai bună.", knop: "Vezi executive assessment" },
    "/advies/executive-assessment/": { tekst: "Cauți un test de leadership online pentru manageri, fără un program personalizat?", knop: "Vezi testul de leadership" },
  },
};

// Talen zonder eigen tekst worden aangevuld uit translations-content/<taal>.json.
Object.assign(kruislinksContent, vulAan(kruislinksContent));
