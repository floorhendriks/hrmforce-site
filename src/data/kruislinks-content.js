// Patch 142: teksten voor de kruislinks tussen pagina's die op elkaar lijken.
// NL is leidend; en, de, fr, es en ro met de hand; de andere talen via DeepL.
import { vulAan } from "./vertaal-inhoud.js";

export const kruislinksContent = {
  nl: {
    "/advies/ontwikkel-assessment/": { tekst: "Liever eerst online vragenlijsten, zonder assessor? Bekijk het online ontwikkelassessment met persoonlijkheid, drijfveren en 360 graden feedback.", knop: "Bekijk het online ontwikkelassessment" },
    "/assessments/ontwikkelassessment/": { tekst: "Zoek je een traject met een assessor, interview en potentieelbeoordeling in plaats van alleen online vragenlijsten?", knop: "Bekijk het ontwikkel-assessment met assessor" },
    "/toepassingen/werving-en-selectie/": { tekst: "Wil je weten hoe een selectie-assessment werkt, van functieprofiel tot advies?", knop: "Alles over het selectie-assessment" },
    "/assessments/leiderschapstest/": { tekst: "Gaat het om een benoeming in directie of senior management? Dan is een executive assessment op maat vaak de betere keuze.", knop: "Bekijk het executive assessment" },
    "/advies/executive-assessment/": { tekst: "Zoek je een online leiderschapstest voor leidinggevenden, zonder maatwerktraject?", knop: "Bekijk de leiderschapstest" },
    "/assessments/big-five/": { tekst: "Twijfel je welke persoonlijkheidstest bij jouw vraag past? Vergelijk de Big Five met DISC en andere tests.", knop: "Persoonlijkheidstests vergelijken" },
  },
  en: {
    "/advies/ontwikkel-assessment/": { tekst: "Prefer online questionnaires first, without an assessor? See the online development assessment with personality, motivators and 360 feedback.", knop: "See the online development assessment" },
    "/assessments/ontwikkelassessment/": { tekst: "Looking for a programme with an assessor, interview and potential assessment rather than online questionnaires only?", knop: "See the development assessment with an assessor" },
    "/toepassingen/werving-en-selectie/": { tekst: "Want to know how a selection assessment works, from job profile to advice?", knop: "All about the selection assessment" },
    "/assessments/leiderschapstest/": { tekst: "Appointing someone to a board or senior management role? A tailored executive assessment is often the better choice.", knop: "See the executive assessment" },
    "/advies/executive-assessment/": { tekst: "Looking for an online leadership test for managers, without a tailored programme?", knop: "See the leadership test" },
  },
  de: {
    "/advies/ontwikkel-assessment/": { tekst: "Lieber zuerst Online-Fragebögen, ohne Assessor? Zum Online-Entwicklungs-Assessment mit Persönlichkeit, Motiven und 360-Grad-Feedback.", knop: "Zum Online-Entwicklungs-Assessment" },
    "/assessments/ontwikkelassessment/": { tekst: "Sie suchen ein Verfahren mit Assessor, Interview und Potenzialanalyse statt nur Online-Fragebögen?", knop: "Zum Entwicklungs-Assessment mit Assessor" },
    "/toepassingen/werving-en-selectie/": { tekst: "Sie möchten wissen, wie ein Auswahl-Assessment abläuft, vom Anforderungsprofil bis zur Empfehlung?", knop: "Alles zum Auswahl-Assessment" },
    "/assessments/leiderschapstest/": { tekst: "Geht es um eine Besetzung in Geschäftsführung oder oberem Management? Dann ist ein maßgeschneidertes Executive Assessment oft die bessere Wahl.", knop: "Zum Executive Assessment" },
    "/advies/executive-assessment/": { tekst: "Sie suchen einen Online-Führungstest für Führungskräfte, ohne maßgeschneidertes Programm?", knop: "Zum Führungstest" },
  },
  fr: {
    "/advies/ontwikkel-assessment/": { tekst: "Vous préférez d'abord des questionnaires en ligne, sans assesseur ? Découvrez l'assessment de développement en ligne : personnalité, motivations et feedback 360.", knop: "Voir l'assessment de développement en ligne" },
    "/assessments/ontwikkelassessment/": { tekst: "Vous cherchez un parcours avec un assesseur, un entretien et une évaluation du potentiel, plutôt que des questionnaires en ligne seuls ?", knop: "Voir l'assessment de développement avec assesseur" },
    "/toepassingen/werving-en-selectie/": { tekst: "Vous voulez savoir comment se déroule un assessment de sélection, du profil de poste à l'avis ?", knop: "Tout sur l'assessment de sélection" },
    "/assessments/leiderschapstest/": { tekst: "Il s'agit d'une nomination à la direction ou au management supérieur ? Un executive assessment sur mesure est alors souvent le meilleur choix.", knop: "Voir l'executive assessment" },
    "/advies/executive-assessment/": { tekst: "Vous cherchez un test de leadership en ligne pour vos managers, sans programme sur mesure ?", knop: "Voir le test de leadership" },
  },
  es: {
    "/advies/ontwikkel-assessment/": { tekst: "¿Prefiere empezar con cuestionarios online, sin evaluador? Vea el assessment de desarrollo online con personalidad, motivaciones y feedback 360.", knop: "Ver el assessment de desarrollo online" },
    "/assessments/ontwikkelassessment/": { tekst: "¿Busca un proceso con un evaluador, entrevista y evaluación del potencial, en lugar de solo cuestionarios online?", knop: "Ver el assessment de desarrollo con evaluador" },
    "/toepassingen/werving-en-selectie/": { tekst: "¿Quiere saber cómo funciona un assessment de selección, del perfil del puesto al informe?", knop: "Todo sobre el assessment de selección" },
    "/assessments/leiderschapstest/": { tekst: "¿Se trata de un nombramiento en la dirección o la alta gerencia? Entonces un executive assessment a medida suele ser la mejor opción.", knop: "Ver el executive assessment" },
    "/advies/executive-assessment/": { tekst: "¿Busca un test de liderazgo online para mandos, sin un programa a medida?", knop: "Ver el test de liderazgo" },
  },
  ro: {
    "/advies/ontwikkel-assessment/": { tekst: "Preferați mai întâi chestionare online, fără evaluator? Vedeți assessment-ul de dezvoltare online, cu personalitate, motivații și feedback 360.", knop: "Vedeți assessment-ul de dezvoltare online" },
    "/assessments/ontwikkelassessment/": { tekst: "Căutați un program cu evaluator, interviu și evaluarea potențialului, nu doar chestionare online?", knop: "Vedeți assessment-ul de dezvoltare cu evaluator" },
    "/toepassingen/werving-en-selectie/": { tekst: "Vreți să știți cum funcționează un assessment de selecție, de la profilul postului la recomandare?", knop: "Totul despre assessment-ul de selecție" },
    "/assessments/leiderschapstest/": { tekst: "Este vorba despre o numire în conducere sau în managementul superior? Atunci un executive assessment personalizat este adesea alegerea mai bună.", knop: "Vezi executive assessment" },
    "/advies/executive-assessment/": { tekst: "Cauți un test de leadership online pentru manageri, fără un program personalizat?", knop: "Vezi testul de leadership" },
  },
};

// Talen zonder eigen tekst worden aangevuld uit translations-content/<taal>.json.
Object.assign(kruislinksContent, vulAan(kruislinksContent));
