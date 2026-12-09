// Vergelijkingspagina's. Feitelijk en neutraal geformuleerd; geen verzonnen
// claims over concurrenten. hrmforce's onderscheidende punten centraal.

// Omschrijving van de detailpagina /vergelijking/<slug>/. {naam} wordt
// vervangen door de naam van de aanbieder.
import { vulAan } from "./vertaal-inhoud.js";

export const VERG_DETAIL_D = {
  nl: "hrmforce naast {naam}: wat de instrumenten meten, in welke talen ze beschikbaar zijn en wat een licentie kost. Zonder verkooppraat.",
  en: "hrmforce next to {naam}: what the instruments measure, which languages they cover and what a licence costs. No sales talk.",
  de: "hrmforce neben {naam}: was die Instrumente messen, in welchen Sprachen sie verfügbar sind und was eine Lizenz kostet. Ohne Verkaufsgerede.",
  fr: "hrmforce face à {naam} : ce que mesurent les instruments, dans quelles langues ils existent et ce que coûte une licence. Sans discours commercial.",
  es: "hrmforce frente a {naam}: qué miden los instrumentos, en qué idiomas están disponibles y qué cuesta una licencia. Sin discurso comercial.",
  ro: "hrmforce față de {naam}: ce măsoară instrumentele, în ce limbi sunt disponibile și cât costă o licență. Fără discurs comercial.",
};

export function vergDetailD(lang, naam) {
  return (VERG_DETAIL_D[lang] || VERG_DETAIL_D.nl).replace("{naam}", naam);
}

export const VERG_UI = {
 "nl": {
  "faqTitle": "Veelgestelde vragen bij het vergelijken",
  "guideTitle": "Hulp bij kiezen",
  "guideText": "Niet zeker welke test of aanbieder past? Gebruik de testkiezer of lees de complete gids.",
  "guideBtn": "Naar de testkiezer",
  "guideBtn2": "Lees de keuzegids",
  "faqs": [{ q:"Waarom hrmforce kiezen boven een andere aanbieder?", a:"hrmforce is een compleet platform (werving, ontwikkeling én teams) met transparante prijzen, afname in 29 taalversies, AVG-conforme EU-data en zonder verplichte certificering. Voor veel organisaties is dat completer en voordeliger dan losse tools of enterprise-only aanbieders." },{ q:"Is hrmforce voordeliger dan grote internationale aanbieders?", a:"Vaak wel: je neemt los af via de shop of tegen een vaste jaarprijs via een eigen portal, zonder verplicht enterprise-contract. Zo betaal je voor wat je gebruikt." },{ q:"In welke talen kan ik de assessments afnemen?", a:"In maximaal 29 taalversies, handig bij internationale of meertalige teams." },{ q:"Zijn de tests wetenschappelijk gevalideerd?", a:"Ja. De instrumenten zijn ontwikkeld en gecontroleerd door NIP-geregistreerde psychologen en gebaseerd op erkende modellen." },{ q:"Hoe kies ik de juiste test of aanbieder?", a:"Bepaal eerst je doel (selecteren, ontwikkelen of teams versterken). De testkiezer helpt je in een paar klikken; de keuzegids geeft een compleet afwegingskader." }],

  "edgeTitle": "Waarom organisaties voor hrmforce kiezen",
  "verdict": "Zoek je compleetheid, meertaligheid en transparante prijzen, dan is hrmforce vaak beter passend en voordeliger dan losse tools of enterprise-only aanbieders.",
  "edges": ["Compleet platform, geen losse tool: werving, ontwikkeling én teams in één omgeving.","Transparante prijzen: los afnemen via de shop of een vaste jaarprijs, zonder verplicht enterprise-contract.","In 29 taalversies af te nemen, breder dan de meeste aanbieders.","AVG-proof met dataverwerking binnen de EU.","Geen verplichte certificering; persoonlijke begeleiding is inbegrepen.","Koppelingen met Nederlandse HR-systemen (AFAS, Nmbrs, Visma, Loket, Recruitee, Carerix, OTYS)."],

  "metaT": "hrmforce vergelijken | Alternatief voor assessment-aanbieders",
  "metaD": "Op zoek naar een assessment-aanbieder? Zie hoe hrmforce zich onderscheidt: meertalig, AVG-proof, wetenschappelijk gevalideerd en flexibel af te nemen.",
  "crumb": "Vergelijken",
  "eyebrow": "Vergelijken",
  "hero": "hrmforce vergelijken met andere aanbieders",
  "intro": "Kies je een assessment-partner, dan wil je zeker weten dat die past bij jouw organisatie, taal en budget. Hieronder zie je waar hrmforce zich onderscheidt en hoe we ons verhouden tot bekende internationale aanbieders.",
  "diffTitle": "Waarin hrmforce zich onderscheidt",
  "diffs": [
   [
    "Wetenschappelijk gevalideerd",
    "Instrumenten ontwikkeld en gecontroleerd door NIP-geregistreerde psychologen."
   ],
   [
    "Meertalig afnemen",
    "Assessments beschikbaar in 29 taalversies, ideaal voor internationale teams."
   ],
   [
    "AVG-proof, EU-data",
    "Gegevensverwerking binnen de EU, volgens de AVG."
   ],
   [
    "Flexibel: shop of portal",
    "Neem per stuk af via de shop, of onbeperkt via een eigen portal op licentiebasis."
   ],
   [
    "Integraties met HR-systemen",
    "Koppelingen met AFAS, Nmbrs, Visma, Loket.nl, Recruitee, Carerix en OTYS."
   ],
   [
    "Persoonlijke begeleiding",
    "Geen verplichte certificering; je krijgt persoonlijke ondersteuning bij interpretatie."
   ]
  ],
  "compareTitle": "Aanbieders naast elkaar",
  "altPrefix": "hrmforce als alternatief voor",
  "ctaTitle": "Benieuwd of hrmforce bij je past?",
  "ctaText": "Plan een vrijblijvende demo, dan bekijken we samen welke aanpak aansluit bij jouw vraag.",
  "ctaBtn": "Plan een gratis demo",
  "viewCta": "Lees de vergelijking",
  "neutralNote": "Informatie over andere aanbieders is algemeen van aard; raadpleeg hun website voor de actuele details."
 },
 "en": {
  "faqTitle": "Frequently asked questions about comparing",
  "guideTitle": "Help choosing",
  "guideText": "Not sure which test or provider fits? Use the test chooser or read the complete guide.",
  "guideBtn": "Go to the test chooser",
  "guideBtn2": "Read the choosing guide",
  "faqs": [{ q:"Why choose hrmforce over another provider?", a:"hrmforce is a complete platform (recruitment, development and teams) with transparent pricing, delivery in 29 language versions, GDPR-compliant EU data and no mandatory certification. For many organisations that is more complete and better value than single-point tools or enterprise-only providers." },{ q:"Is hrmforce better value than large international providers?", a:"Often yes: you order per unit via the shop or at a fixed annual price via your own portal, without a mandatory enterprise contract. So you pay for what you use." },{ q:"In which languages can I administer the assessments?", a:"In up to 29 language versions, handy for international or multilingual teams." },{ q:"Are the tests scientifically validated?", a:"Yes. The instruments are developed and checked by registered (NIP) psychologists and based on recognised models." },{ q:"How do I choose the right test or provider?", a:"First define your goal (selecting, developing or strengthening teams). The test chooser helps in a few clicks; the choosing guide gives a complete framework." }],

  "edgeTitle": "Why organisations choose hrmforce",
  "verdict": "If you want completeness, multilingual delivery and transparent pricing, hrmforce is often a better fit and better value than single-point tools or enterprise-only providers.",
  "edges": ["A complete platform, not a single tool: recruitment, development and teams in one place.","Transparent pricing: order per unit via the shop or a fixed annual price, without a mandatory enterprise contract.","Delivered in 29 language versions, broader than most providers.","GDPR-proof with data processing within the EU.","No mandatory certification; personal guidance is included.","Connectors with Dutch HR systems (AFAS, Nmbrs, Visma, Loket, Recruitee, Carerix, OTYS)."],

  "metaT": "Compare hrmforce | Alternative to assessment providers",
  "metaD": "Looking for an assessment provider? See how hrmforce stands out: multilingual, GDPR-proof, scientifically validated and flexible to deploy.",
  "crumb": "Compare",
  "eyebrow": "Compare",
  "hero": "Compare hrmforce with other providers",
  "intro": "When you choose an assessment partner, you want to be sure it fits your organisation, language and budget. Below you'll see where hrmforce stands out and how we compare to well-known international providers.",
  "diffTitle": "What sets hrmforce apart",
  "diffs": [
   [
    "Scientifically validated",
    "Instruments developed and checked by registered (NIP) psychologists."
   ],
   [
    "Multilingual delivery",
    "Assessments available in 29 language versions, ideal for international teams."
   ],
   [
    "GDPR-proof, EU data",
    "Data processing within the EU, in line with the GDPR."
   ],
   [
    "Flexible: shop or portal",
    "Order per unit via the shop, or unlimited via your own portal on a licence basis."
   ],
   [
    "Integrations with HR systems",
    "Connectors with AFAS, Nmbrs, Visma, Loket.nl, Recruitee, Carerix and OTYS."
   ],
   [
    "Personal guidance",
    "No mandatory certification; you get personal support with interpretation."
   ]
  ],
  "compareTitle": "Providers side by side",
  "altPrefix": "hrmforce as an alternative to",
  "ctaTitle": "Curious whether hrmforce fits you?",
  "ctaText": "Book a no-obligation demo and we'll look together at which approach suits your question.",
  "ctaBtn": "Book a free demo",
  "viewCta": "Read the comparison",
  "neutralNote": "Information about other providers is general in nature; check their website for current details."
 },
 "de": {
  "faqTitle": "Häufige Fragen zum Vergleich",
  "guideTitle": "Hilfe bei der Wahl",
  "guideText": "Unsicher, welcher Test oder Anbieter passt? Nutzen Sie den Testfinder oder lesen Sie den kompletten Leitfaden.",
  "guideBtn": "Zum Testfinder",
  "guideBtn2": "Auswahl-Leitfaden lesen",
  "faqs": [{ q:"Warum hrmforce statt eines anderen Anbieters wählen?", a:"hrmforce ist eine komplette Plattform (Recruiting, Entwicklung und Teams) mit transparenten Preisen, Durchführung in 29 Sprachversionen, DSGVO-konformen EU-Daten und ohne verpflichtende Zertifizierung. Für viele Organisationen ist das vollständiger und günstiger als Einzeltools oder reine Enterprise-Anbieter." },{ q:"Ist hrmforce günstiger als große internationale Anbieter?", a:"Oft ja: Sie kaufen einzeln über den Shop oder zum festen Jahrespreis über ein eigenes Portal, ohne verpflichtenden Enterprise-Vertrag. So zahlen Sie für das, was Sie nutzen." },{ q:"In welchen Sprachen kann ich die Assessments durchführen?", a:"In bis zu 29 Sprachversionen, praktisch bei internationalen oder mehrsprachigen Teams." },{ q:"Sind die Tests wissenschaftlich validiert?", a:"Ja. Die Instrumente werden von registrierten (NIP) Psychologen entwickelt und geprüft und basieren auf anerkannten Modellen." },{ q:"Wie wähle ich den richtigen Test oder Anbieter?", a:"Definieren Sie zuerst Ihr Ziel (Auswahl, Entwicklung oder Teamstärkung). Der Testfinder hilft in wenigen Klicks; der Auswahl-Leitfaden bietet einen kompletten Rahmen." }],

  "edgeTitle": "Warum Organisationen sich für hrmforce entscheiden",
  "verdict": "Wenn Sie Vollständigkeit, mehrsprachige Durchführung und transparente Preise suchen, passt hrmforce oft besser und ist günstiger als Einzeltools oder reine Enterprise-Anbieter.",
  "edges": ["Eine komplette Plattform, kein Einzeltool: Recruiting, Entwicklung und Teams an einem Ort.","Transparente Preise: einzeln über den Shop oder zum festen Jahrespreis, ohne verpflichtenden Enterprise-Vertrag.","In 29 Sprachversionen durchführbar, breiter als die meisten Anbieter.","DSGVO-konform mit Datenverarbeitung innerhalb der EU.","Keine verpflichtende Zertifizierung; persönliche Begleitung inklusive.","Anbindungen an niederländische HR-Systeme (AFAS, Nmbrs, Visma, Loket, Recruitee, Carerix, OTYS)."],

  "metaT": "hrmforce vergleichen | Alternative zu Assessment-Anbietern",
  "metaD": "Auf der Suche nach einem Assessment-Anbieter? Sehen Sie, wie sich hrmforce abhebt: mehrsprachig, DSGVO-konform, wissenschaftlich validiert und flexibel einsetzbar.",
  "crumb": "Vergleichen",
  "eyebrow": "Vergleichen",
  "hero": "hrmforce mit anderen Anbietern vergleichen",
  "intro": "Bei der Wahl eines Assessment-Partners möchten Sie sicher sein, dass er zu Ihrer Organisation, Sprache und Ihrem Budget passt. Nachfolgend sehen Sie, wo sich hrmforce abhebt und wie wir uns zu bekannten internationalen Anbietern verhalten.",
  "diffTitle": "Wodurch sich hrmforce abhebt",
  "diffs": [
   [
    "Wissenschaftlich validiert",
    "Instrumente entwickelt und geprüft von registrierten (NIP) Psychologen."
   ],
   [
    "Mehrsprachige Durchführung",
    "Assessments in 29 Sprachversionen verfügbar, ideal für internationale Teams."
   ],
   [
    "DSGVO-konform, EU-Daten",
    "Datenverarbeitung innerhalb der EU, gemäß der DSGVO."
   ],
   [
    "Flexibel: Shop oder Portal",
    "Einzeln über den Shop oder unbegrenzt über ein eigenes Portal auf Lizenzbasis."
   ],
   [
    "Integrationen mit HR-Systemen",
    "Anbindungen an AFAS, Nmbrs, Visma, Loket.nl, Recruitee, Carerix und OTYS."
   ],
   [
    "Persönliche Begleitung",
    "Keine verpflichtende Zertifizierung; persönliche Unterstützung bei der Interpretation."
   ]
  ],
  "compareTitle": "Anbieter nebeneinander",
  "altPrefix": "hrmforce als Alternative zu",
  "ctaTitle": "Neugierig, ob hrmforce zu Ihnen passt?",
  "ctaText": "Buchen Sie eine unverbindliche Demo, dann schauen wir gemeinsam, welcher Ansatz passt.",
  "ctaBtn": "Kostenlose Demo buchen",
  "viewCta": "Vergleich lesen",
  "neutralNote": "Informationen zu anderen Anbietern sind allgemeiner Art; aktuelle Details finden Sie auf deren Website."
 },
 "fr": {
  "faqTitle": "Questions fréquentes sur la comparaison",
  "guideTitle": "Aide au choix",
  "guideText": "Vous ne savez pas quel test ou fournisseur convient ? Utilisez le sélecteur de test ou lisez le guide complet.",
  "guideBtn": "Vers le sélecteur de test",
  "guideBtn2": "Lire le guide de choix",
  "faqs": [{ q:"Pourquoi choisir hrmforce plutôt qu'un autre fournisseur ?", a:"hrmforce est une plateforme complète (recrutement, développement et équipes) avec des prix transparents, une passation en 29 versions linguistiques, des données UE conformes au RGPD et sans certification obligatoire. Pour beaucoup d'organisations, c'est plus complet et plus avantageux que des outils ponctuels ou des fournisseurs réservés aux grands comptes." },{ q:"hrmforce est-il plus avantageux que les grands fournisseurs internationaux ?", a:"Souvent oui : vous commandez à l'unité via la boutique ou à prix annuel fixe via votre propre portail, sans contrat entreprise obligatoire. Vous payez ce que vous utilisez." },{ q:"Dans quelles langues puis-je administrer les assessments ?", a:"Jusqu'à 29 versions linguistiques, pratique pour des équipes internationales ou multilingues." },{ q:"Les tests sont-ils validés scientifiquement ?", a:"Oui. Les instruments sont développés et contrôlés par des psychologues enregistrés (NIP) et basés sur des modèles reconnus." },{ q:"Comment choisir le bon test ou fournisseur ?", a:"Définissez d'abord votre objectif (sélectionner, développer ou renforcer les équipes). Le sélecteur de test aide en quelques clics ; le guide de choix fournit un cadre complet." }],

  "edgeTitle": "Pourquoi les organisations choisissent hrmforce",
  "verdict": "Si vous recherchez la complétude, la passation multilingue et des prix transparents, hrmforce est souvent plus adapté et plus avantageux que les outils ponctuels ou les fournisseurs réservés aux grands comptes.",
  "edges": ["Une plateforme complète, pas un simple outil : recrutement, développement et équipes au même endroit.","Prix transparents : à l'unité via la boutique ou à prix annuel fixe, sans contrat entreprise obligatoire.","Disponible en 29 versions linguistiques, plus large que la plupart des fournisseurs.","Conforme au RGPD, traitement des données au sein de l'UE.","Pas de certification obligatoire ; accompagnement personnel inclus.","Connexions aux systèmes RH néerlandais (AFAS, Nmbrs, Visma, Loket, Recruitee, Carerix, OTYS)."],

  "metaT": "Comparer hrmforce | Alternative aux fournisseurs d'assessments",
  "metaD": "À la recherche d'un fournisseur d'assessments ? Découvrez ce qui distingue hrmforce : multilingue, conforme au RGPD, validé scientifiquement et flexible.",
  "crumb": "Comparer",
  "eyebrow": "Comparer",
  "hero": "Comparer hrmforce à d'autres fournisseurs",
  "intro": "Quand vous choisissez un partenaire d'assessment, vous voulez être sûr qu'il convient à votre organisation, votre langue et votre budget. Voici ce qui distingue hrmforce et comment nous nous situons face à des fournisseurs internationaux connus.",
  "diffTitle": "Ce qui distingue hrmforce",
  "diffs": [
   [
    "Validé scientifiquement",
    "Outils développés et contrôlés par des psychologues enregistrés (NIP)."
   ],
   [
    "Passation multilingue",
    "Assessments disponibles en 29 versions linguistiques, idéal pour les équipes internationales."
   ],
   [
    "Conforme RGPD, données UE",
    "Traitement des données au sein de l'UE, conformément au RGPD."
   ],
   [
    "Flexible : boutique ou portail",
    "À l'unité via la boutique, ou en illimité via votre propre portail sous licence."
   ],
   [
    "Intégrations aux systèmes RH",
    "Connexions avec AFAS, Nmbrs, Visma, Loket.nl, Recruitee, Carerix et OTYS."
   ],
   [
    "Accompagnement personnalisé",
    "Pas de certification obligatoire ; un accompagnement personnel à l'interprétation."
   ]
  ],
  "compareTitle": "Les fournisseurs côte à côte",
  "altPrefix": "hrmforce comme alternative à",
  "ctaTitle": "Envie de savoir si hrmforce vous convient ?",
  "ctaText": "Réservez une démo sans engagement et nous verrons ensemble quelle approche convient.",
  "ctaBtn": "Réserver une démo gratuite",
  "viewCta": "Lire la comparaison",
  "neutralNote": "Les informations sur les autres fournisseurs sont de nature générale ; consultez leur site pour les détails actuels."
 },
 "es": {
  "faqTitle": "Preguntas frecuentes sobre la comparación",
  "guideTitle": "Ayuda para elegir",
  "guideText": "¿No sabes qué test o proveedor encaja? Usa el selector de test o lee la guía completa.",
  "guideBtn": "Ir al selector de test",
  "guideBtn2": "Leer la guía de elección",
  "faqs": [{ q:"¿Por qué elegir hrmforce frente a otro proveedor?", a:"hrmforce es una plataforma completa (selección, desarrollo y equipos) con precios transparentes, aplicación en 29 versiones de idioma, datos en la UE conformes al RGPD y sin certificación obligatoria. Para muchas organizaciones es más completo y económico que herramientas puntuales o proveedores solo para grandes empresas." },{ q:"¿Es hrmforce más económico que los grandes proveedores internacionales?", a:"A menudo sí: pides por unidad en la tienda o a precio anual fijo con tu propio portal, sin contrato enterprise obligatorio. Pagas por lo que usas." },{ q:"¿En qué idiomas puedo aplicar las evaluaciones?", a:"Hasta en 29 versiones de idioma, útil para equipos internacionales o multilingües." },{ q:"¿Los tests están validados científicamente?", a:"Sí. Los instrumentos los desarrollan y revisan psicólogos registrados (NIP) y se basan en modelos reconocidos." },{ q:"¿Cómo elijo el test o proveedor adecuado?", a:"Primero define tu objetivo (seleccionar, desarrollar o reforzar equipos). El selector de test ayuda en pocos clics; la guía de elección ofrece un marco completo." }],

  "edgeTitle": "Por qué las organizaciones eligen hrmforce",
  "verdict": "Si buscas integridad, aplicación multilingüe y precios transparentes, hrmforce suele encajar mejor y ser más económico que las herramientas puntuales o los proveedores solo para grandes empresas.",
  "edges": ["Una plataforma completa, no una herramienta suelta: selección, desarrollo y equipos en un solo lugar.","Precios transparentes: por unidad en la tienda o precio anual fijo, sin contrato enterprise obligatorio.","Disponible en 29 versiones de idioma, más amplia que la mayoría de proveedores.","Conforme al RGPD, con tratamiento de datos dentro de la UE.","Sin certificación obligatoria; acompañamiento personal incluido.","Conexiones con sistemas de RR. HH. neerlandeses (AFAS, Nmbrs, Visma, Loket, Recruitee, Carerix, OTYS)."],

  "metaT": "Comparar hrmforce | Alternativa a proveedores de evaluaciones",
  "metaD": "¿Buscas un proveedor de evaluaciones? Descubre qué distingue a hrmforce: multilingüe, conforme al RGPD, validado científicamente y flexible.",
  "crumb": "Comparar",
  "eyebrow": "Comparar",
  "hero": "Comparar hrmforce con otros proveedores",
  "intro": "Al elegir un socio de evaluación quieres asegurarte de que encaja con tu organización, idioma y presupuesto. A continuación ves qué distingue a hrmforce y cómo nos comparamos con proveedores internacionales conocidos.",
  "diffTitle": "Qué distingue a hrmforce",
  "diffs": [
   [
    "Validado científicamente",
    "Instrumentos desarrollados y revisados por psicólogos registrados (NIP)."
   ],
   [
    "Aplicación multilingüe",
    "Evaluaciones disponibles en 29 versiones de idioma, ideal para equipos internacionales."
   ],
   [
    "Conforme al RGPD, datos en la UE",
    "Tratamiento de datos dentro de la UE, conforme al RGPD."
   ],
   [
    "Flexible: tienda o portal",
    "Por unidad en la tienda, o ilimitado con tu propio portal con licencia."
   ],
   [
    "Integraciones con sistemas de RR. HH.",
    "Conexiones con AFAS, Nmbrs, Visma, Loket.nl, Recruitee, Carerix y OTYS."
   ],
   [
    "Acompañamiento personal",
    "Sin certificación obligatoria; soporte personal en la interpretación."
   ]
  ],
  "compareTitle": "Proveedores en paralelo",
  "altPrefix": "hrmforce como alternativa a",
  "ctaTitle": "¿Quieres saber si hrmforce encaja contigo?",
  "ctaText": "Reserva una demo sin compromiso y veremos juntos qué enfoque encaja.",
  "ctaBtn": "Reservar una demo gratuita",
  "viewCta": "Leer la comparación",
  "neutralNote": "La información sobre otros proveedores es de carácter general; consulta su web para los detalles actuales."
 },
 "ro": {
  "faqTitle": "Întrebări frecvente despre comparație",
  "guideTitle": "Ajutor la alegere",
  "guideText": "Nu ești sigur ce test sau furnizor se potrivește? Folosește selectorul de teste sau citește ghidul complet.",
  "guideBtn": "Spre selectorul de teste",
  "guideBtn2": "Citește ghidul de alegere",
  "faqs": [{ q:"De ce să alegi hrmforce în locul altui furnizor?", a:"hrmforce este o platformă completă (recrutare, dezvoltare și echipe) cu prețuri transparente, administrare în 29 versiuni lingvistice, date în UE conforme GDPR și fără certificare obligatorie. Pentru multe organizații e mai completă și mai avantajoasă decât instrumentele punctuale sau furnizorii doar pentru enterprise." },{ q:"Este hrmforce mai avantajos decât marii furnizori internaționali?", a:"Adesea da: comanzi per unitate prin magazin sau la preț anual fix prin propriul portal, fără contract enterprise obligatoriu. Plătești pentru ce folosești." },{ q:"În ce limbi pot administra evaluările?", a:"În până la 29 versiuni lingvistice, util pentru echipe internaționale sau multilingve." },{ q:"Testele sunt validate științific?", a:"Da. Instrumentele sunt dezvoltate și verificate de psihologi înregistrați (NIP) și bazate pe modele recunoscute." },{ q:"Cum aleg testul sau furnizorul potrivit?", a:"Întâi definește-ți obiectivul (selecție, dezvoltare sau întărirea echipelor). Selectorul de teste ajută în câteva clicuri; ghidul de alegere oferă un cadru complet." }],

  "edgeTitle": "De ce aleg organizațiile hrmforce",
  "verdict": "Dacă vrei completitudine, administrare multilingvă și prețuri transparente, hrmforce se potrivește adesea mai bine și este mai avantajos decât instrumentele punctuale sau furnizorii doar pentru enterprise.",
  "edges": ["O platformă completă, nu un simplu instrument: recrutare, dezvoltare și echipe într-un singur loc.","Prețuri transparente: per unitate prin magazin sau preț anual fix, fără contract enterprise obligatoriu.","Disponibilă în 29 versiuni lingvistice, mai largă decât majoritatea furnizorilor.","Conformă GDPR, cu prelucrarea datelor în UE.","Fără certificare obligatorie; îndrumare personală inclusă.","Conexiuni cu sisteme HR neerlandeze (AFAS, Nmbrs, Visma, Loket, Recruitee, Carerix, OTYS)."],

  "metaT": "Compară hrmforce | Alternativă la furnizorii de evaluări",
  "metaD": "Cauți un furnizor de evaluări? Vezi ce diferențiază hrmforce: multilingv, conform GDPR, validat științific și flexibil.",
  "crumb": "Comparație",
  "eyebrow": "Comparație",
  "hero": "Compară hrmforce cu alți furnizori",
  "intro": "Când alegi un partener de evaluare vrei să fii sigur că se potrivește organizației, limbii și bugetului tău. Mai jos vezi ce diferențiază hrmforce și cum ne raportăm la furnizori internaționali cunoscuți.",
  "diffTitle": "Ce diferențiază hrmforce",
  "diffs": [
   [
    "Validat științific",
    "Instrumente dezvoltate și verificate de psihologi înregistrați (NIP)."
   ],
   [
    "Administrare multilingvă",
    "Evaluări disponibile în 29 versiuni lingvistice, ideal pentru echipe internaționale."
   ],
   [
    "Conform GDPR, date în UE",
    "Prelucrarea datelor în UE, conform GDPR."
   ],
   [
    "Flexibil: magazin sau portal",
    "Per unitate prin magazin, sau nelimitat printr-un portal propriu pe bază de licență."
   ],
   [
    "Integrări cu sisteme HR",
    "Conexiuni cu AFAS, Nmbrs, Visma, Loket.nl, Recruitee, Carerix și OTYS."
   ],
   [
    "Îndrumare personală",
    "Fără certificare obligatorie; sprijin personal la interpretare."
   ]
  ],
  "compareTitle": "Furnizorii comparativ",
  "altPrefix": "hrmforce ca alternativă la",
  "ctaTitle": "Curios dacă hrmforce ți se potrivește?",
  "ctaText": "Rezervă o demonstrație fără obligații și vedem împreună ce abordare se potrivește.",
  "ctaBtn": "Rezervă o demonstrație gratuită",
  "viewCta": "Citește comparația",
  "neutralNote": "Informațiile despre alți furnizori sunt de natură generală; consultă site-ul lor pentru detalii actuale."
 }
};
export const COMPETITORS = {
 "shl": {
  "name": "SHL",
  "intro": {
   "nl": "SHL is een grote, internationale aanbieder van talent-assessments, vooral gericht op grote ondernemingen. Zoek je een aanpak die persoonlijker, meertalig en flexibel af te nemen is, dan is hrmforce een sterk alternatief.",
   "en": "SHL is a large, international provider of talent assessments, focused mainly on large enterprises. If you want a more personal, multilingual and flexible approach, hrmforce is a strong alternative.",
   "de": "SHL ist ein großer, internationaler Anbieter von Talent-Assessments, vor allem für Großunternehmen. Wenn Sie einen persönlicheren, mehrsprachigen und flexibel einsetzbaren Ansatz suchen, ist hrmforce eine starke Alternative.",
   "fr": "SHL est un grand fournisseur international d'assessments de talents, surtout orienté grandes entreprises. Si vous souhaitez une approche plus personnelle, multilingue et flexible, hrmforce est une alternative solide.",
   "es": "SHL es un gran proveedor internacional de evaluaciones de talento, orientado sobre todo a grandes empresas. Si buscas un enfoque más personal, multilingüe y flexible, hrmforce es una alternativa sólida.",
   "ro": "SHL este un furnizor internațional mare de evaluări de talent, orientat mai ales către companii mari. Dacă vrei o abordare mai personală, multilingvă și flexibilă, hrmforce este o alternativă solidă."
  }
 },
 "thomas-international": {
  "name": "Thomas International",
  "intro": {
   "nl": "Thomas International is een bekende internationale aanbieder van gedrags- en aanlegtests. hrmforce biedt een breed, wetenschappelijk gevalideerd instrumentarium met meertalige afname, EU-datahosting en koppelingen met Nederlandse HR-systemen.",
   "en": "Thomas International is a well-known international provider of behavioural and aptitude tests. hrmforce offers a broad, scientifically validated toolkit with multilingual delivery, EU data hosting and connectors to Dutch HR systems.",
   "de": "Thomas International ist ein bekannter internationaler Anbieter von Verhaltens- und Eignungstests. hrmforce bietet ein breites, wissenschaftlich validiertes Instrumentarium mit mehrsprachiger Durchführung, EU-Datenhosting und Anbindungen an niederländische HR-Systeme.",
   "fr": "Thomas International est un fournisseur international reconnu de tests comportementaux et d'aptitude. hrmforce propose une palette large et validée scientifiquement, avec passation multilingue, hébergement des données dans l'UE et connexions aux systèmes RH néerlandais.",
   "es": "Thomas International es un proveedor internacional conocido de tests de comportamiento y aptitud. hrmforce ofrece un conjunto amplio y validado científicamente, con aplicación multilingüe, alojamiento de datos en la UE y conexiones con sistemas de RR. HH. neerlandeses.",
   "ro": "Thomas International este un furnizor internațional cunoscut de teste comportamentale și de aptitudini. hrmforce oferă un set larg, validat științific, cu administrare multilingvă, găzduirea datelor în UE și conexiuni cu sisteme HR neerlandeze."
  }
 },
 "ixly": {
  "name": "Ixly",
  "intro": {
   "nl": "Ixly is een Nederlandse uitgever van online psychologische tests en vragenlijsten. hrmforce biedt naast wetenschappelijk gevalideerde tests een compleet talentmanagement-platform: 36+ assessments, een shop en eigen portal, 29 taalversies en koppelingen met Nederlandse HR-systemen.",
   "en": "Ixly is a Dutch publisher of online psychological tests and questionnaires. Alongside scientifically validated tests, hrmforce offers a complete talent-management platform: 36+ assessments, a shop and own portal, 29 language versions and connectors to Dutch HR systems.",
   "de": "Ixly ist ein niederländischer Anbieter von psychologischen Online-Tests und Fragebögen. Neben wissenschaftlich validierten Tests bietet hrmforce eine komplette Talentmanagement-Plattform: 36+ Assessments, Shop und eigenes Portal, 29 Sprachversionen und Anbindungen an niederländische HR-Systeme.",
   "fr": "Ixly est un éditeur néerlandais de tests psychologiques et de questionnaires en ligne. Outre des tests validés scientifiquement, hrmforce propose une plateforme complète de gestion des talents : 36+ assessments, une boutique et un portail propre, 29 versions linguistiques et des connexions aux systèmes RH néerlandais.",
   "es": "Ixly es un editor neerlandés de tests psicológicos y cuestionarios online. Además de tests validados científicamente, hrmforce ofrece una plataforma completa de gestión del talento: 36+ evaluaciones, una tienda y un portal propio, 29 versiones de idioma y conexiones con sistemas de RR. HH. neerlandeses.",
   "ro": "Ixly este un editor neerlandez de teste psihologice și chestionare online. Pe lângă teste validate științific, hrmforce oferă o platformă completă de management al talentelor: 36+ evaluări, un magazin și un portal propriu, 29 versiuni lingvistice și conexiuni cu sisteme HR neerlandeze."
  }
 },
 "gitp": {
  "name": "GITP",
  "intro": {
   "nl": "GITP is een gevestigd Nederlands adviesbureau voor assessment en ontwikkeling (met PiCompany voor online assessments). hrmforce biedt een selfservice-platform met 36+ wetenschappelijk gevalideerde online assessments, meertalig, AVG-conform en direct af te nemen.",
   "en": "GITP is an established Dutch consultancy for assessment and development (with PiCompany for online assessments). hrmforce offers a self-service platform with 36+ scientifically validated online assessments, multilingual, GDPR-compliant and ready to deploy instantly.",
   "de": "GITP ist eine etablierte niederländische Beratung für Assessment und Entwicklung (mit PiCompany für Online-Assessments). hrmforce bietet eine Self-Service-Plattform mit 36+ wissenschaftlich validierten Online-Assessments, mehrsprachig, DSGVO-konform und sofort einsetzbar.",
   "fr": "GITP est un cabinet de conseil néerlandais reconnu en assessment et développement (avec PiCompany pour les assessments en ligne). hrmforce propose une plateforme en libre-service avec 36+ assessments validés scientifiquement, multilingue, conforme au RGPD et immédiatement utilisable.",
   "es": "GITP es una consultora neerlandesa consolidada de evaluación y desarrollo (con PiCompany para evaluaciones online). hrmforce ofrece una plataforma de autoservicio con 36+ evaluaciones validadas científicamente, multilingüe, conforme al RGPD y lista para usar al instante.",
   "ro": "GITP este o firmă de consultanță neerlandeză consacrată în evaluare și dezvoltare (cu PiCompany pentru evaluări online). hrmforce oferă o platformă self-service cu 36+ evaluări validate științific, multilingvă, conformă GDPR și gata de utilizat imediat."
  }
 },
 "testgorilla": {
  "name": "TestGorilla",
  "intro": {
   "nl": "TestGorilla is een internationaal platform met een brede bibliotheek van skills-tests. hrmforce richt zich op wetenschappelijk gevalideerde persoonlijkheids-, capaciteiten- en drijfverentests, ontwikkeld met NIP-psychologen, meertalig en AVG-conform binnen de EU.",
   "en": "TestGorilla is an international platform with a broad library of skills tests. hrmforce focuses on scientifically validated personality, cognitive-ability and drives tests, developed with registered (NIP) psychologists, multilingual and GDPR-compliant within the EU.",
   "de": "TestGorilla ist eine internationale Plattform mit einer breiten Bibliothek von Skills-Tests. hrmforce konzentriert sich auf wissenschaftlich validierte Persönlichkeits-, Fähigkeits- und Antriebstests, entwickelt mit registrierten (NIP) Psychologen, mehrsprachig und DSGVO-konform in der EU.",
   "fr": "TestGorilla est une plateforme internationale avec une large bibliothèque de tests de compétences. hrmforce se concentre sur des tests de personnalité, d'aptitude et de motivations validés scientifiquement, développés avec des psychologues enregistrés (NIP), multilingues et conformes au RGPD au sein de l'UE.",
   "es": "TestGorilla es una plataforma internacional con una amplia biblioteca de tests de habilidades. hrmforce se centra en tests de personalidad, aptitud y motivaciones validados científicamente, desarrollados con psicólogos registrados (NIP), multilingües y conformes al RGPD dentro de la UE.",
   "ro": "TestGorilla este o platformă internațională cu o bibliotecă amplă de teste de competențe. hrmforce se concentrează pe teste de personalitate, aptitudini și motivații validate științific, dezvoltate cu psihologi înregistrați (NIP), multilingve și conforme GDPR în UE."
  }
 },
 "assessfirst": {
  "name": "AssessFirst",
  "intro": {
   "nl": "AssessFirst is een internationaal, op AI en gedrag gericht assessmentplatform. hrmforce biedt wetenschappelijk gevalideerde instrumenten met transparante, direct bruikbare rapportage, 29 taalversies, EU-datahosting en koppelingen met Nederlandse HR-systemen.",
   "en": "AssessFirst is an international, AI- and behaviour-focused assessment platform. hrmforce offers scientifically validated instruments with transparent, directly usable reporting, 29 language versions, EU data hosting and connectors to Dutch HR systems.",
   "de": "AssessFirst ist eine internationale, auf KI und Verhalten ausgerichtete Assessment-Plattform. hrmforce bietet wissenschaftlich validierte Instrumente mit transparenter, direkt nutzbarer Berichterstattung, 29 Sprachversionen, EU-Datenhosting und Anbindungen an niederländische HR-Systeme.",
   "fr": "AssessFirst est une plateforme d'assessment internationale axée sur l'IA et le comportement. hrmforce propose des instruments validés scientifiquement avec un reporting transparent et directement exploitable, 29 versions linguistiques, hébergement des données dans l'UE et connexions aux systèmes RH néerlandais.",
   "es": "AssessFirst es una plataforma de evaluación internacional centrada en la IA y el comportamiento. hrmforce ofrece instrumentos validados científicamente con informes transparentes y directamente utilizables, 29 versiones de idioma, alojamiento de datos en la UE y conexiones con sistemas de RR. HH. neerlandeses.",
   "ro": "AssessFirst este o platformă de evaluare internațională axată pe AI și comportament. hrmforce oferă instrumente validate științific cu raportare transparentă și direct utilizabilă, 29 versiuni lingvistice, găzduirea datelor în UE și conexiuni cu sisteme HR neerlandeze."
  }
 },
 "tma-method": {
  "name": "TMA Methode",
  "intro": {
   "nl": "De TMA Methode (Talenten Motivatie Analyse) is een Nederlands instrument voor talent- en drijfverenanalyse. hrmforce biedt een breed, wetenschappelijk gevalideerd instrumentarium met capaciteiten-, persoonlijkheids-, drijfveren- en 360-graden-instrumenten, meertalig en AVG-conform.",
   "en": "The TMA Method (Talent Motivation Analysis) is a Dutch instrument for talent and drives analysis. hrmforce offers a broad, scientifically validated toolkit with cognitive-ability, personality, drives and 360-degree instruments, multilingual and GDPR-compliant.",
   "de": "Die TMA-Methode (Talent-Motivations-Analyse) ist ein niederländisches Instrument zur Talent- und Antriebsanalyse. hrmforce bietet ein breites, wissenschaftlich validiertes Instrumentarium mit Fähigkeits-, Persönlichkeits-, Antriebs- und 360-Grad-Instrumenten, mehrsprachig und DSGVO-konform.",
   "fr": "La méthode TMA (Analyse des Talents et Motivations) est un instrument néerlandais d'analyse des talents et des motivations. hrmforce propose une palette large et validée scientifiquement avec des instruments d'aptitude, de personnalité, de motivations et de feedback à 360 degrés, multilingue et conforme au RGPD.",
   "es": "El método TMA (Análisis de Talentos y Motivaciones) es un instrumento neerlandés de análisis de talentos y motivaciones. hrmforce ofrece un conjunto amplio y validado científicamente con instrumentos de aptitud, personalidad, motivaciones y feedback de 360 grados, multilingüe y conforme al RGPD.",
   "ro": "Metoda TMA (Analiza Talentelor și Motivației) este un instrument neerlandez de analiză a talentelor și motivației. hrmforce oferă un set larg, validat științific, cu instrumente de aptitudini, personalitate, motivații și feedback 360 de grade, multilingv și conform GDPR."
  }
 },
 "hogan": {
  "name": "Hogan",
  "intro": {
   "nl": "Hogan is een internationaal bekende aanbieder van persoonlijkheidsassessments, vaak certificering-gedreven en enterprise-gericht. hrmforce biedt wetenschappelijk gevalideerde instrumenten zonder verplichte certificering, meertalig, AVG-conform en direct af te nemen tegen transparante prijzen.",
   "en": "Hogan is an internationally known provider of personality assessments, often certification-driven and enterprise-focused. hrmforce offers scientifically validated instruments without mandatory certification, multilingual, GDPR-compliant and ready to deploy at transparent prices.",
   "de": "Hogan ist ein international bekannter Anbieter von Persönlichkeitsassessments, oft zertifizierungsgetrieben und enterprise-orientiert. hrmforce bietet wissenschaftlich validierte Instrumente ohne verpflichtende Zertifizierung, mehrsprachig, DSGVO-konform und sofort zu transparenten Preisen einsetzbar.",
   "fr": "Hogan est un fournisseur mondialement connu d'assessments de personnalité, souvent basé sur la certification et orienté grands comptes. hrmforce propose des instruments validés scientifiquement sans certification obligatoire, multilingues, conformes au RGPD et immédiatement disponibles à des prix transparents.",
   "es": "Hogan es un proveedor internacionalmente conocido de evaluaciones de personalidad, a menudo basado en certificación y orientado a grandes empresas. hrmforce ofrece instrumentos validados científicamente sin certificación obligatoria, multilingües, conformes al RGPD y listos para usar a precios transparentes.",
   "ro": "Hogan este un furnizor cunoscut internațional de evaluări de personalitate, adesea bazat pe certificare și orientat spre enterprise. hrmforce oferă instrumente validate științific fără certificare obligatorie, multilingve, conforme GDPR și gata de utilizat la prețuri transparente."
  }
 },
 "criteria": {
  "name": "Criteria",
  "intro": {
   "nl": "Criteria is een internationaal assessmentplatform met capaciteiten- en persoonlijkheidstests. hrmforce biedt een completer talentmanagement-platform met shop en eigen portal, 29 taalversies, AVG-conforme EU-data en koppelingen met Nederlandse HR-systemen.",
   "en": "Criteria is an international assessment platform with cognitive-ability and personality tests. hrmforce offers a more complete talent-management platform with shop and own portal, 29 language versions, GDPR-compliant EU data and connectors to Dutch HR systems.",
   "de": "Criteria ist eine internationale Assessment-Plattform mit Fähigkeits- und Persönlichkeitstests. hrmforce bietet eine vollständigere Talentmanagement-Plattform mit Shop und eigenem Portal, 29 Sprachversionen, DSGVO-konformen EU-Daten und Anbindungen an niederländische HR-Systeme.",
   "fr": "Criteria est une plateforme d'assessment internationale proposant des tests d'aptitude et de personnalité. hrmforce propose une plateforme de gestion des talents plus complète avec boutique et portail propre, 29 versions linguistiques, données UE conformes au RGPD et connexions aux systèmes RH néerlandais.",
   "es": "Criteria es una plataforma de evaluación internacional con tests de aptitud y personalidad. hrmforce ofrece una plataforma de gestión del talento más completa con tienda y portal propio, 29 versiones de idioma, datos en la UE conformes al RGPD y conexiones con sistemas de RR. HH. neerlandeses.",
   "ro": "Criteria este o platformă internațională de evaluare cu teste de aptitudini și personalitate. hrmforce oferă o platformă de management al talentelor mai completă, cu magazin și portal propriu, 29 versiuni lingvistice, date în UE conforme GDPR și conexiuni cu sisteme HR neerlandeze."
  }
 },
 "bryq": {
  "name": "Bryq",
  "intro": {
   "nl": "Bryq is een internationaal, sterk op AI en skills gericht assessmentplatform. hrmforce biedt wetenschappelijk gevalideerde psychometrie met NIP-psychologen, transparante rapportage, 29 taalversies en EU-datahosting, plus een compleet HR-cyclus-platform.",
   "en": "Bryq is an international, strongly AI- and skills-focused assessment platform. hrmforce offers scientifically validated psychometrics with registered (NIP) psychologists, transparent reporting, 29 language versions and EU data hosting, plus a complete HR-cycle platform.",
   "de": "Bryq ist eine internationale, stark auf KI und Skills ausgerichtete Assessment-Plattform. hrmforce bietet wissenschaftlich validierte Psychometrie mit registrierten (NIP) Psychologen, transparente Berichte, 29 Sprachversionen und EU-Datenhosting sowie eine komplette HR-Zyklus-Plattform.",
   "fr": "Bryq est une plateforme d'assessment internationale fortement axée sur l'IA et les compétences. hrmforce propose une psychométrie validée scientifiquement avec des psychologues enregistrés (NIP), un reporting transparent, 29 versions linguistiques et un hébergement des données dans l'UE, ainsi qu'une plateforme complète de cycle RH.",
   "es": "Bryq es una plataforma de evaluación internacional muy centrada en la IA y las habilidades. hrmforce ofrece psicometría validada científicamente con psicólogos registrados (NIP), informes transparentes, 29 versiones de idioma y alojamiento de datos en la UE, además de una plataforma completa del ciclo de RR. HH.",
   "ro": "Bryq este o platformă internațională de evaluare puternic axată pe AI și competențe. hrmforce oferă psihometrie validată științific cu psihologi înregistrați (NIP), raportare transparentă, 29 versiuni lingvistice și găzduirea datelor în UE, plus o platformă completă a ciclului HR."
  }
 },
 "hellotest": {
  "name": "Hellotest",
  "intro": {
   "nl": "Hellotest is een Nederlandse oefensite waar sollicitanten zich voorbereiden op capaciteitentests en assessments van andere testleveranciers. Het is zelf geen testleverancier voor werkgevers. hrmforce levert de gevalideerde tests en assessments die werkgevers inzetten bij selectie en ontwikkeling, en biedt kandidaten daarnaast gratis oefentests en een gratis oefen-assessment.",
   "en": "Hellotest is a Dutch practice site where job applicants prepare for aptitude tests and assessments from other test publishers. It is not a test publisher for employers itself. hrmforce supplies the validated tests and assessments that employers use for selection and development, and also offers candidates free practice tests and a free practice assessment.",
   "de": "Hellotest ist eine niederländische Übungsseite, auf der sich Bewerber auf Eignungstests und Assessments anderer Testanbieter vorbereiten. Selbst ist es kein Testanbieter für Arbeitgeber. hrmforce liefert die validierten Tests und Assessments, die Arbeitgeber für Auswahl und Entwicklung einsetzen, und bietet Kandidaten zusätzlich kostenlose Übungstests und ein kostenloses Übungs-Assessment.",
   "fr": "Hellotest est un site néerlandais d'entraînement où les candidats se préparent aux tests d'aptitude et aux assessments d'autres éditeurs. Ce n'est pas lui-même un éditeur de tests pour les employeurs. hrmforce fournit les tests et assessments validés que les employeurs utilisent pour la sélection et le développement, et propose aussi aux candidats des tests d'entraînement et un assessment d'entraînement gratuits.",
   "es": "Hellotest es un sitio neerlandés de práctica donde los candidatos se preparan para pruebas de aptitud y assessments de otros proveedores. No es en sí un proveedor de pruebas para empleadores. hrmforce suministra las pruebas y los assessments validados que los empleadores usan en selección y desarrollo, y ofrece además a los candidatos pruebas de práctica y un assessment de práctica gratuitos.",
   "ro": "Hellotest este un site olandez de exersare unde candidații se pregătesc pentru testele de aptitudini și evaluările altor furnizori. Nu este el însuși un furnizor de teste pentru angajatori. hrmforce furnizează testele și evaluările validate pe care angajatorii le folosesc în selecție și dezvoltare și oferă candidaților și teste de exersare gratuite și o evaluare de exersare gratuită."
  }
 },
 "selection-lab": {
  "name": "Selection Lab",
  "intro": {
   "nl": "Selection Lab is een Nederlands assessmentplatform uit Amsterdam met onder meer een adaptieve intelligentietest, een Big Five-vragenlijst en een AI-chatbot voor de eerste screening, vooral gericht op werving. hrmforce biedt daarnaast instrumenten voor ontwikkeling en teams, 29 taalversies, transparante prijzen via de shop en koppelingen met Nederlandse HR-systemen.",
   "en": "Selection Lab is a Dutch assessment platform from Amsterdam offering, among other things, an adaptive intelligence test, a Big Five questionnaire and an AI chatbot for initial screening, mainly aimed at recruitment. hrmforce also offers instruments for development and teams, 29 language versions, transparent pricing in the shop and integrations with Dutch HR systems.",
   "de": "Selection Lab ist eine niederländische Assessment-Plattform aus Amsterdam mit unter anderem einem adaptiven Intelligenztest, einem Big-Five-Fragebogen und einem KI-Chatbot für die Vorauswahl, vor allem für die Personalgewinnung. hrmforce bietet zusätzlich Instrumente für Entwicklung und Teams, 29 Sprachversionen, transparente Preise im Shop und Anbindungen an HR-Systeme.",
   "fr": "Selection Lab est une plateforme d'évaluation néerlandaise basée à Amsterdam, proposant notamment un test d'intelligence adaptatif, un questionnaire Big Five et un chatbot IA pour la présélection, surtout pour le recrutement. hrmforce propose en plus des outils pour le développement et les équipes, 29 versions linguistiques, des prix transparents dans la boutique et des intégrations avec des systèmes RH.",
   "es": "Selection Lab es una plataforma de evaluación neerlandesa de Ámsterdam que ofrece, entre otros, un test de inteligencia adaptativo, un cuestionario Big Five y un chatbot de IA para la preselección, sobre todo para la selección de personal. hrmforce ofrece además instrumentos para el desarrollo y los equipos, 29 versiones lingüísticas, precios transparentes en la tienda e integraciones con sistemas de RR. HH.",
   "ro": "Selection Lab este o platformă olandeză de evaluare din Amsterdam care oferă, printre altele, un test de inteligență adaptiv, un chestionar Big Five și un chatbot AI pentru preselecție, în special pentru recrutare. hrmforce oferă în plus instrumente pentru dezvoltare și echipe, 29 de versiuni lingvistice, prețuri transparente în magazin și integrări cu sisteme HR."
  }
 },
 "testgroup": {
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
 "equalture": {
  "name": "Equalture",
  "intro": {
   "nl": "Equalture is een internationaal platform met gamified, op neuroscience gebaseerde assessments voor werving. hrmforce biedt een breder, wetenschappelijk gevalideerd instrumentarium voor zowel werving als ontwikkeling en teams, meertalig en AVG-conform.",
   "en": "Equalture is an international platform with gamified, neuroscience-based assessments for hiring. hrmforce offers a broader, scientifically validated toolkit for recruitment as well as development and teams, multilingual and GDPR-compliant.",
   "de": "Equalture ist eine internationale Plattform mit gamifizierten, neurowissenschaftlich basierten Assessments für die Personalgewinnung. hrmforce bietet ein breiteres, wissenschaftlich validiertes Instrumentarium für Recruiting sowie Entwicklung und Teams, mehrsprachig und DSGVO-konform.",
   "fr": "Equalture est une plateforme internationale proposant des assessments ludiques basés sur les neurosciences pour le recrutement. hrmforce propose une palette plus large et validée scientifiquement pour le recrutement mais aussi le développement et les équipes, multilingue et conforme au RGPD.",
   "es": "Equalture es una plataforma internacional con evaluaciones gamificadas basadas en la neurociencia para la selección. hrmforce ofrece un conjunto más amplio y validado científicamente tanto para selección como para desarrollo y equipos, multilingüe y conforme al RGPD.",
   "ro": "Equalture este o platformă internațională cu evaluări gamificate, bazate pe neuroștiință, pentru recrutare. hrmforce oferă un set mai larg, validat științific, atât pentru recrutare, cât și pentru dezvoltare și echipe, multilingv și conform GDPR."
  }
 }
};

// Talen zonder eigen tekst in dit bestand worden aangevuld uit
// src/data/translations-content/<taal>.json. Zie vertaal-inhoud.js.
Object.assign(COMPETITORS, vulAan(COMPETITORS));
Object.assign(VERG_DETAIL_D, vulAan(VERG_DETAIL_D));
Object.assign(VERG_UI, vulAan(VERG_UI));
