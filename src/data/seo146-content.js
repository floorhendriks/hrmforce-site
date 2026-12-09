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
