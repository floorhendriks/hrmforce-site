// Content voor de pagina /werkgevers/ (Assessment voor werkgevers), gebruikt door src/components/Werkgevers.astro.
// NL is leidend; EN/DE/FR/ES/RO met de hand geschreven (patch 116, 16 nov 2026).
// Overige talen (pl, da, sv, it, pt) komen uit src/data/translations-content/<taal>.json (DeepL-pijplijn).
import { vulAan } from "./vertaal-inhoud.js";

export const werkgeversContent = {
 "nl": {
  "meta": {
   "title": "Assessment voor werkgevers | Selectie en ontwikkeling | hrmforce",
   "description": "Assessments voor selectie, ontwikkeling en teams: gevalideerd, in 29 talen en gekoppeld aan je HR-systeem. Plan een gratis demo met je eigen functieprofiel."
  },
  "crumb": "Voor werkgevers",
  "hero": {
   "eyebrow": "Voor werkgevers",
   "title": "Assessments voor werkgevers: beter kiezen en gericht ontwikkelen",
   "intro": "Met een assessment van hrmforce zie je vooraf hoe iemand denkt, werkt en samenwerkt. Je vergelijkt kandidaten met de juiste normgroep, bespreekt de uitslag met de kandidaat en gebruikt dezelfde inzichten later voor onboarding en ontwikkeling.",
   "cta": "Plan een gratis demo",
   "cta2": "Bekijk alle assessments",
   "trust": "Vertrouwd door 1.200+ organisaties"
  },
  "ways": {
   "eyebrow": "Toepassingen",
   "title": "Drie manieren om assessments in te zetten",
   "more": "Meer informatie",
   "items": [
    {
     "title": "Selectie assessment",
     "text": "Voor werving: persoonlijkheid (Big Fifty), capaciteiten (Ability Scan) en drijfveren, afgestemd op het functieprofiel. Je ziet waar een kandidaat past en welke vragen je in het tweede gesprek stelt.",
     "href": "/assessment-overzicht/"
    },
    {
     "title": "Ontwikkelassessment",
     "text": "Voor medewerkers die doorgroeien of een nieuwe rol krijgen. Sterke punten, valkuilen en ontwikkeladvies in één rapport, als basis voor een ontwikkelplan of coaching.",
     "href": "/assessments/ontwikkelassessment/"
    },
    {
     "title": "360 graden feedback",
     "text": "Feedback van manager, collega's en medewerkers op dezelfde competenties. Geschikt voor leidinggevenden en teams, ook als eenmalige ronde.",
     "href": "/assessments/360-graden-feedback/"
    }
   ]
  },
  "how": {
   "eyebrow": "Werkwijze",
   "title": "Zo werkt het",
   "steps": [
    "Kies de functie of het competentieprofiel, of gebruik een functieprofiel uit het skills framework.",
    "Nodig kandidaten of medewerkers uit. Zij maken de vragenlijsten en tests online, in hun eigen taal.",
    "Je ontvangt direct een rapport per schaal, vergeleken met de passende normgroep.",
    "Bespreek de uitkomst in het gesprek, desgewenst met een debrief door een van onze psychologen."
   ]
  },
  "why": {
   "eyebrow": "Waarom hrmforce",
   "title": "Waarom werkgevers voor hrmforce kiezen",
   "items": [
    "Gevalideerde instrumenten met normgroepen, onder meer per opleidingsniveau.",
    "29 taalversies, voor internationale kandidaten en teams.",
    "Koppelingen met HR-systemen zoals AFAS, Visma, Nmbrs, SuccessFactors, Recruitee en OTYS.",
    "AVG-proof: gegevens worden in de EU verwerkt.",
    "Transparante prijzen: per assessment via de shop of met een licentie voor structureel gebruik.",
    "Begeleiding door NIP-psychologen bij interpretatie en debrief."
   ]
  },
  "price": {
   "title": "Prijzen",
   "text": "Incidenteel een assessment nodig? Bestel per assessment in de shop en start direct. Structureel gebruik, eigen branding en gebruikersbeheer? Dan past een licentie; die is meestal binnen 2 tot 3 uur ingericht.",
   "shop": "Naar de shop",
   "tarieven": "Bekijk de tarieven"
  },
  "faq": {
   "title": "Veelgestelde vragen",
   "items": [
    {
     "q": "Wat kost een assessment?",
     "a": "Losse assessments (pay-as-you-go) kosten van € 19 tot € 423 per test, afhankelijk van het instrument; je bestelt ze direct in de shop. Draai je meerdere trajecten per jaar, dan is een jaarlicentie met eigen portal meestal voordeliger: vanaf € 1 per medewerker per maand, met onbeperkt gebruik van de vragenlijsten. Alle pakketten staan op de pagina tarieven; voor grotere aantallen maken we een voorstel op maat."
    },
    {
     "q": "Wat kost het inrichten van een licentie?",
     "a": "Onboarding Light is gratis: een basisinrichting met online instructie- en supportportal. Basic (vanaf € 1.750) en Pro (vanaf € 3.750) zijn eenmalig en omvatten onder meer het inrichten van competentie- en matchprofielen en de certificatietraining. Een pilot met losse assessments kan altijd eerst."
    },
    {
     "q": "Hoe lang duurt een assessment voor de kandidaat?",
     "a": "Dat hangt af van de combinatie van vragenlijsten en tests. Je kiest zelf welke onderdelen je inzet."
    },
    {
     "q": "Kan de kandidaat zich voorbereiden?",
     "a": "Ja. Kandidaten kunnen gratis oefenen met onze oefentests en het oefen-assessment, zodat ze weten wat ze kunnen verwachten."
    },
    {
     "q": "Werkt het samen met ons ATS of HR-systeem?",
     "a": "Ja, via API en SSO met onder meer AFAS, Visma, Nmbrs, SuccessFactors, Recruitee en OTYS."
    },
    {
     "q": "Hoe snel kunnen we starten?",
     "a": "Via de shop direct. Een licentie met eigen omgeving is meestal binnen 2 tot 3 uur ingericht."
    }
   ]
  },
  "ctaBand": {
   "title": "Benieuwd hoe het eruitziet voor jouw functie?",
   "text": "In een gratis demo laten we een rapport zien op basis van een functieprofiel uit jouw organisatie.",
   "primary": "Plan een gratis demo",
   "secondary": "Bekijk de tarieven"
  }
 },
 "en": {
  "meta": {
   "title": "Assessments for employers | Selection and development | hrmforce",
   "description": "Assessments for selection, development and teams: validated, in 29 languages and connected to your HR system. Book a free demo with your own job profile."
  },
  "crumb": "For employers",
  "hero": {
   "eyebrow": "For employers",
   "title": "Assessments for employers: choose better and develop with purpose",
   "intro": "An hrmforce assessment shows you in advance how someone thinks, works and collaborates. You compare candidates with the right norm group, discuss the results with the candidate and reuse the same insights later for onboarding and development.",
   "cta": "Book a free demo",
   "cta2": "View all assessments",
   "trust": "Trusted by 1,200+ organisations"
  },
  "ways": {
   "eyebrow": "Applications",
   "title": "Three ways to use assessments",
   "more": "Learn more",
   "items": [
    {
     "title": "Selection assessment",
     "text": "For recruitment: personality (Big Fifty), abilities (Ability Scan) and motivators, matched to the job profile. You see where a candidate fits and which questions to ask in the second interview.",
     "href": "/assessment-overzicht/"
    },
    {
     "title": "Development assessment",
     "text": "For employees who move up or take on a new role. Strengths, pitfalls and development advice in one report, as the basis for a development plan or coaching.",
     "href": "/assessments/ontwikkelassessment/"
    },
    {
     "title": "360-degree feedback",
     "text": "Feedback from managers, colleagues and direct reports on the same competencies. Suitable for leaders and teams, also as a one-off round.",
     "href": "/assessments/360-graden-feedback/"
    }
   ]
  },
  "how": {
   "eyebrow": "How it works",
   "title": "How it works",
   "steps": [
    "Choose the role or competency profile, or use a job profile from the skills framework.",
    "Invite candidates or employees. They complete the questionnaires and tests online, in their own language.",
    "You receive a report straight away, per scale, compared with the appropriate norm group.",
    "Discuss the results in the interview, optionally with a debrief by one of our psychologists."
   ]
  },
  "why": {
   "eyebrow": "Why hrmforce",
   "title": "Why employers choose hrmforce",
   "items": [
    "Validated instruments with norm groups, including by education level.",
    "29 language versions for international candidates and teams.",
    "Integrations with HR systems such as AFAS, Visma, Nmbrs, SuccessFactors, Recruitee and OTYS.",
    "GDPR-compliant: data is processed in the EU.",
    "Transparent pricing: per assessment in the shop or with a licence for structural use.",
    "Support from NIP-registered psychologists for interpretation and debriefs."
   ]
  },
  "price": {
   "title": "Pricing",
   "text": "Need an assessment now and then? Order per assessment in the shop and start right away. Structural use, your own branding and user management? Then a licence fits; it is usually set up within 2 to 3 hours.",
   "shop": "Go to the shop",
   "tarieven": "View pricing"
  },
  "faq": {
   "title": "Frequently asked questions",
   "items": [
    {
     "q": "What does an assessment cost?",
     "a": "It depends on the instrument and the number of candidates. You can see the price per assessment in the shop; for larger numbers we prepare a tailored proposal."
    },
    {
     "q": "How long does an assessment take for the candidate?",
     "a": "That depends on the combination of questionnaires and tests. You choose which parts to use."
    },
    {
     "q": "Can candidates prepare?",
     "a": "Yes. Candidates can practise for free with our practice tests and the practice assessment, so they know what to expect."
    },
    {
     "q": "Does it work with our ATS or HR system?",
     "a": "Yes, via API and SSO with AFAS, Visma, Nmbrs, SuccessFactors, Recruitee and OTYS, among others."
    },
    {
     "q": "How quickly can we start?",
     "a": "Immediately via the shop. A licence with your own environment is usually set up within 2 to 3 hours."
    }
   ]
  },
  "ctaBand": {
   "title": "Curious what it looks like for your role?",
   "text": "In a free demo we show a report based on a job profile from your organisation.",
   "primary": "Book a free demo",
   "secondary": "View pricing"
  }
 },
 "de": {
  "meta": {
   "title": "Assessments für Arbeitgeber | Auswahl und Entwicklung | hrmforce",
   "description": "Assessments für Auswahl, Entwicklung und Teams: validiert, in 29 Sprachen und an Ihr HR-System angebunden. Vereinbaren Sie eine kostenlose Demo mit Ihrem eigenen Stellenprofil."
  },
  "crumb": "Für Arbeitgeber",
  "hero": {
   "eyebrow": "Für Arbeitgeber",
   "title": "Assessments für Arbeitgeber: besser auswählen und gezielt entwickeln",
   "intro": "Mit einem Assessment von hrmforce sehen Sie vorab, wie jemand denkt, arbeitet und zusammenarbeitet. Sie vergleichen Kandidaten mit der passenden Normgruppe, besprechen das Ergebnis mit dem Kandidaten und nutzen dieselben Erkenntnisse später für Onboarding und Entwicklung.",
   "cta": "Kostenlose Demo vereinbaren",
   "cta2": "Alle Assessments ansehen",
   "trust": "Über 1.200 Organisationen vertrauen uns"
  },
  "ways": {
   "eyebrow": "Einsatzbereiche",
   "title": "Drei Möglichkeiten, Assessments einzusetzen",
   "more": "Mehr erfahren",
   "items": [
    {
     "title": "Auswahl-Assessment",
     "text": "Für die Personalgewinnung: Persönlichkeit (Big Fifty), Fähigkeiten (Ability Scan) und Motive, abgestimmt auf das Stellenprofil. Sie sehen, wo ein Kandidat passt und welche Fragen Sie im zweiten Gespräch stellen.",
     "href": "/assessment-overzicht/"
    },
    {
     "title": "Entwicklungs-Assessment",
     "text": "Für Mitarbeitende, die sich weiterentwickeln oder eine neue Rolle übernehmen. Stärken, Fallstricke und Entwicklungsempfehlungen in einem Bericht, als Grundlage für einen Entwicklungsplan oder ein Coaching.",
     "href": "/assessments/ontwikkelassessment/"
    },
    {
     "title": "360-Grad-Feedback",
     "text": "Feedback von Führungskraft, Kollegen und Mitarbeitenden zu denselben Kompetenzen. Geeignet für Führungskräfte und Teams, auch als einmalige Runde.",
     "href": "/assessments/360-graden-feedback/"
    }
   ]
  },
  "how": {
   "eyebrow": "Vorgehen",
   "title": "So funktioniert es",
   "steps": [
    "Wählen Sie die Funktion oder das Kompetenzprofil, oder nutzen Sie ein Stellenprofil aus dem Skills Framework.",
    "Laden Sie Kandidaten oder Mitarbeitende ein. Sie bearbeiten die Fragebögen und Tests online in ihrer eigenen Sprache.",
    "Sie erhalten sofort einen Bericht pro Skala, verglichen mit der passenden Normgruppe.",
    "Besprechen Sie das Ergebnis im Gespräch, auf Wunsch mit einem Debriefing durch eine unserer Psychologinnen oder Psychologen."
   ]
  },
  "why": {
   "eyebrow": "Warum hrmforce",
   "title": "Warum Arbeitgeber sich für hrmforce entscheiden",
   "items": [
    "Validierte Instrumente mit Normgruppen, unter anderem nach Bildungsniveau.",
    "29 Sprachversionen für internationale Kandidaten und Teams.",
    "Anbindungen an HR-Systeme wie AFAS, Visma, Nmbrs, SuccessFactors, Recruitee und OTYS.",
    "DSGVO-konform: Daten werden in der EU verarbeitet.",
    "Transparente Preise: pro Assessment im Shop oder mit einer Lizenz für den regelmäßigen Einsatz.",
    "Begleitung durch NIP-registrierte Psychologen bei Interpretation und Debriefing."
   ]
  },
  "price": {
   "title": "Preise",
   "text": "Nur gelegentlich ein Assessment nötig? Bestellen Sie pro Assessment im Shop und starten Sie sofort. Regelmäßiger Einsatz, eigenes Branding und Benutzerverwaltung? Dann passt eine Lizenz; sie ist in der Regel innerhalb von 2 bis 3 Stunden eingerichtet.",
   "shop": "Zum Shop",
   "tarieven": "Preise ansehen"
  },
  "faq": {
   "title": "Häufige Fragen",
   "items": [
    {
     "q": "Was kostet ein Assessment?",
     "a": "Das hängt vom Instrument und der Anzahl der Kandidaten ab. Den Preis pro Assessment sehen Sie im Shop; für größere Mengen erstellen wir ein individuelles Angebot."
    },
    {
     "q": "Wie lange dauert ein Assessment für den Kandidaten?",
     "a": "Das hängt von der Kombination aus Fragebögen und Tests ab. Sie wählen selbst, welche Teile Sie einsetzen."
    },
    {
     "q": "Können sich Kandidaten vorbereiten?",
     "a": "Ja. Kandidaten können kostenlos mit unseren Übungstests und dem Übungs-Assessment üben, damit sie wissen, was sie erwartet."
    },
    {
     "q": "Funktioniert es mit unserem ATS oder HR-System?",
     "a": "Ja, über API und SSO, unter anderem mit AFAS, Visma, Nmbrs, SuccessFactors, Recruitee und OTYS."
    },
    {
     "q": "Wie schnell können wir starten?",
     "a": "Über den Shop sofort. Eine Lizenz mit eigener Umgebung ist in der Regel innerhalb von 2 bis 3 Stunden eingerichtet."
    }
   ]
  },
  "ctaBand": {
   "title": "Neugierig, wie es für Ihre Stelle aussieht?",
   "text": "In einer kostenlosen Demo zeigen wir einen Bericht auf Basis eines Stellenprofils aus Ihrer Organisation.",
   "primary": "Kostenlose Demo vereinbaren",
   "secondary": "Preise ansehen"
  }
 },
 "fr": {
  "meta": {
   "title": "Assessments pour employeurs | Sélection et développement | hrmforce",
   "description": "Des assessments pour la sélection, le développement et les équipes : validés, en 29 langues et connectés à votre SIRH. Réservez une démo gratuite avec votre propre profil de poste."
  },
  "crumb": "Pour les employeurs",
  "hero": {
   "eyebrow": "Pour les employeurs",
   "title": "Assessments pour employeurs : mieux choisir et développer de façon ciblée",
   "intro": "Avec un assessment hrmforce, vous voyez à l'avance comment une personne pense, travaille et collabore. Vous comparez les candidats au bon groupe normatif, discutez des résultats avec eux et réutilisez les mêmes informations pour l'intégration et le développement.",
   "cta": "Réserver une démo gratuite",
   "cta2": "Voir tous les assessments",
   "trust": "Plus de 1 200 organisations nous font confiance"
  },
  "ways": {
   "eyebrow": "Utilisations",
   "title": "Trois façons d'utiliser les assessments",
   "more": "En savoir plus",
   "items": [
    {
     "title": "Assessment de sélection",
     "text": "Pour le recrutement : personnalité (Big Fifty), aptitudes (Ability Scan) et motivations, adaptées au profil de poste. Vous voyez où un candidat a sa place et quelles questions poser lors du deuxième entretien.",
     "href": "/assessment-overzicht/"
    },
    {
     "title": "Assessment de développement",
     "text": "Pour les collaborateurs qui évoluent ou prennent un nouveau rôle. Points forts, pièges et conseils de développement dans un seul rapport, comme base d'un plan de développement ou d'un coaching.",
     "href": "/assessments/ontwikkelassessment/"
    },
    {
     "title": "Feedback à 360 degrés",
     "text": "Le retour du manager, des collègues et des collaborateurs sur les mêmes compétences. Adapté aux managers et aux équipes, également en une seule session.",
     "href": "/assessments/360-graden-feedback/"
    }
   ]
  },
  "how": {
   "eyebrow": "Méthode",
   "title": "Comment ça marche",
   "steps": [
    "Choisissez le poste ou le profil de compétences, ou utilisez un profil de poste du skills framework.",
    "Invitez les candidats ou les collaborateurs. Ils remplissent les questionnaires et tests en ligne, dans leur propre langue.",
    "Vous recevez immédiatement un rapport par échelle, comparé au groupe normatif approprié.",
    "Discutez des résultats lors de l'entretien, si vous le souhaitez avec un débriefing par l'un de nos psychologues."
   ]
  },
  "why": {
   "eyebrow": "Pourquoi hrmforce",
   "title": "Pourquoi les employeurs choisissent hrmforce",
   "items": [
    "Des outils validés avec des groupes normatifs, notamment par niveau d'études.",
    "29 versions linguistiques pour les candidats et équipes internationaux.",
    "Intégrations avec des SIRH comme AFAS, Visma, Nmbrs, SuccessFactors, Recruitee et OTYS.",
    "Conforme au RGPD : les données sont traitées dans l'UE.",
    "Des prix transparents : par assessment dans la boutique ou avec une licence pour un usage régulier.",
    "Accompagnement par des psychologues agréés NIP pour l'interprétation et le débriefing."
   ]
  },
  "price": {
   "title": "Tarifs",
   "text": "Besoin d'un assessment de temps en temps ? Commandez par assessment dans la boutique et commencez tout de suite. Usage régulier, votre propre image de marque et gestion des utilisateurs ? Une licence convient alors ; elle est généralement configurée en 2 à 3 heures.",
   "shop": "Aller à la boutique",
   "tarieven": "Voir les tarifs"
  },
  "faq": {
   "title": "Questions fréquentes",
   "items": [
    {
     "q": "Combien coûte un assessment ?",
     "a": "Cela dépend de l'outil et du nombre de candidats. Le prix par assessment figure dans la boutique ; pour des volumes plus importants, nous établissons une proposition sur mesure."
    },
    {
     "q": "Combien de temps dure un assessment pour le candidat ?",
     "a": "Cela dépend de la combinaison de questionnaires et de tests. Vous choisissez vous-même les éléments à utiliser."
    },
    {
     "q": "Les candidats peuvent-ils se préparer ?",
     "a": "Oui. Les candidats peuvent s'entraîner gratuitement avec nos tests d'entraînement et l'assessment d'entraînement, afin de savoir à quoi s'attendre."
    },
    {
     "q": "Est-ce compatible avec notre ATS ou notre SIRH ?",
     "a": "Oui, via API et SSO, notamment avec AFAS, Visma, Nmbrs, SuccessFactors, Recruitee et OTYS."
    },
    {
     "q": "En combien de temps pouvons-nous commencer ?",
     "a": "Immédiatement via la boutique. Une licence avec votre propre environnement est généralement configurée en 2 à 3 heures."
    }
   ]
  },
  "ctaBand": {
   "title": "Curieux de voir ce que cela donne pour votre poste ?",
   "text": "Lors d'une démo gratuite, nous vous montrons un rapport basé sur un profil de poste de votre organisation.",
   "primary": "Réserver une démo gratuite",
   "secondary": "Voir les tarifs"
  }
 },
 "es": {
  "meta": {
   "title": "Assessments para empleadores | Selección y desarrollo | hrmforce",
   "description": "Assessments para selección, desarrollo y equipos: validados, en 29 idiomas y conectados a su sistema de RR. HH. Reserve una demo gratuita con su propio perfil de puesto."
  },
  "crumb": "Para empleadores",
  "hero": {
   "eyebrow": "Para empleadores",
   "title": "Assessments para empleadores: elegir mejor y desarrollar con propósito",
   "intro": "Con un assessment de hrmforce ve de antemano cómo piensa, trabaja y colabora una persona. Compara a los candidatos con el grupo normativo adecuado, comenta los resultados con el candidato y reutiliza la misma información para la incorporación y el desarrollo.",
   "cta": "Reservar una demo gratuita",
   "cta2": "Ver todos los assessments",
   "trust": "Más de 1.200 organizaciones confían en nosotros"
  },
  "ways": {
   "eyebrow": "Aplicaciones",
   "title": "Tres formas de usar los assessments",
   "more": "Más información",
   "items": [
    {
     "title": "Assessment de selección",
     "text": "Para la contratación: personalidad (Big Fifty), aptitudes (Ability Scan) y motivaciones, ajustadas al perfil del puesto. Ve dónde encaja un candidato y qué preguntas hacer en la segunda entrevista.",
     "href": "/assessment-overzicht/"
    },
    {
     "title": "Assessment de desarrollo",
     "text": "Para empleados que crecen o asumen un nuevo rol. Fortalezas, trampas y consejos de desarrollo en un solo informe, como base para un plan de desarrollo o coaching.",
     "href": "/assessments/ontwikkelassessment/"
    },
    {
     "title": "Feedback 360 grados",
     "text": "Opiniones del responsable, compañeros y colaboradores sobre las mismas competencias. Adecuado para directivos y equipos, también como ronda única.",
     "href": "/assessments/360-graden-feedback/"
    }
   ]
  },
  "how": {
   "eyebrow": "Método",
   "title": "Cómo funciona",
   "steps": [
    "Elija el puesto o el perfil de competencias, o use un perfil de puesto del skills framework.",
    "Invite a candidatos o empleados. Completan los cuestionarios y pruebas en línea, en su propio idioma.",
    "Recibe al instante un informe por escala, comparado con el grupo normativo adecuado.",
    "Comente los resultados en la entrevista, si lo desea con una sesión de feedback de uno de nuestros psicólogos."
   ]
  },
  "why": {
   "eyebrow": "Por qué hrmforce",
   "title": "Por qué los empleadores eligen hrmforce",
   "items": [
    "Instrumentos validados con grupos normativos, entre otros por nivel educativo.",
    "29 versiones lingüísticas para candidatos y equipos internacionales.",
    "Integraciones con sistemas de RR. HH. como AFAS, Visma, Nmbrs, SuccessFactors, Recruitee y OTYS.",
    "Conforme al RGPD: los datos se tratan en la UE.",
    "Precios transparentes: por assessment en la tienda o con una licencia para uso continuado.",
    "Apoyo de psicólogos registrados en el NIP para la interpretación y el feedback."
   ]
  },
  "price": {
   "title": "Precios",
   "text": "¿Necesita un assessment de forma puntual? Pida por assessment en la tienda y empiece de inmediato. ¿Uso continuado, su propia marca y gestión de usuarios? Entonces encaja una licencia; normalmente queda configurada en 2 a 3 horas.",
   "shop": "Ir a la tienda",
   "tarieven": "Ver precios"
  },
  "faq": {
   "title": "Preguntas frecuentes",
   "items": [
    {
     "q": "¿Cuánto cuesta un assessment?",
     "a": "Depende del instrumento y del número de candidatos. El precio por assessment aparece en la tienda; para volúmenes mayores preparamos una propuesta a medida."
    },
    {
     "q": "¿Cuánto dura un assessment para el candidato?",
     "a": "Depende de la combinación de cuestionarios y pruebas. Usted elige qué partes utilizar."
    },
    {
     "q": "¿Pueden prepararse los candidatos?",
     "a": "Sí. Los candidatos pueden practicar gratis con nuestras pruebas de práctica y el assessment de práctica, para saber qué esperar."
    },
    {
     "q": "¿Funciona con nuestro ATS o sistema de RR. HH.?",
     "a": "Sí, mediante API y SSO con AFAS, Visma, Nmbrs, SuccessFactors, Recruitee y OTYS, entre otros."
    },
    {
     "q": "¿Con qué rapidez podemos empezar?",
     "a": "De inmediato a través de la tienda. Una licencia con su propio entorno normalmente queda configurada en 2 a 3 horas."
    }
   ]
  },
  "ctaBand": {
   "title": "¿Quiere ver cómo sería para su puesto?",
   "text": "En una demo gratuita le mostramos un informe basado en un perfil de puesto de su organización.",
   "primary": "Reservar una demo gratuita",
   "secondary": "Ver precios"
  }
 },
 "ro": {
  "meta": {
   "title": "Evaluări pentru angajatori | Selecție și dezvoltare | hrmforce",
   "description": "Evaluări pentru selecție, dezvoltare și echipe: validate, în 29 de limbi și conectate la sistemul dvs. de HR. Programați o demonstrație gratuită cu propriul profil de post."
  },
  "crumb": "Pentru angajatori",
  "hero": {
   "eyebrow": "Pentru angajatori",
   "title": "Evaluări pentru angajatori: alegeți mai bine și dezvoltați țintit",
   "intro": "Cu o evaluare hrmforce vedeți dinainte cum gândește, lucrează și colaborează o persoană. Comparați candidații cu grupul normativ potrivit, discutați rezultatele cu candidatul și folosiți aceleași informații ulterior pentru integrare și dezvoltare.",
   "cta": "Programați o demonstrație gratuită",
   "cta2": "Vedeți toate evaluările",
   "trust": "Peste 1.200 de organizații au încredere în noi"
  },
  "ways": {
   "eyebrow": "Utilizări",
   "title": "Trei moduri de a folosi evaluările",
   "more": "Aflați mai multe",
   "items": [
    {
     "title": "Evaluare pentru selecție",
     "text": "Pentru recrutare: personalitate (Big Fifty), aptitudini (Ability Scan) și motivații, adaptate profilului postului. Vedeți unde se potrivește un candidat și ce întrebări să puneți la al doilea interviu.",
     "href": "/assessment-overzicht/"
    },
    {
     "title": "Evaluare de dezvoltare",
     "text": "Pentru angajații care avansează sau preiau un rol nou. Puncte forte, capcane și recomandări de dezvoltare într-un singur raport, ca bază pentru un plan de dezvoltare sau coaching.",
     "href": "/assessments/ontwikkelassessment/"
    },
    {
     "title": "Feedback 360 de grade",
     "text": "Feedback de la manager, colegi și subordonați pe aceleași competențe. Potrivit pentru lideri și echipe, inclusiv ca rundă unică.",
     "href": "/assessments/360-graden-feedback/"
    }
   ]
  },
  "how": {
   "eyebrow": "Metodă",
   "title": "Cum funcționează",
   "steps": [
    "Alegeți postul sau profilul de competențe ori folosiți un profil de post din skills framework.",
    "Invitați candidați sau angajați. Aceștia completează chestionarele și testele online, în propria limbă.",
    "Primiți imediat un raport pe scale, comparat cu grupul normativ potrivit.",
    "Discutați rezultatele la interviu, dacă doriți cu o sesiune de feedback cu unul dintre psihologii noștri."
   ]
  },
  "why": {
   "eyebrow": "De ce hrmforce",
   "title": "De ce angajatorii aleg hrmforce",
   "items": [
    "Instrumente validate cu grupuri normative, inclusiv pe nivel de studii.",
    "29 de versiuni lingvistice pentru candidați și echipe internaționale.",
    "Integrări cu sisteme HR precum AFAS, Visma, Nmbrs, SuccessFactors, Recruitee și OTYS.",
    "Conform GDPR: datele sunt procesate în UE.",
    "Prețuri transparente: per evaluare în magazin sau cu o licență pentru utilizare constantă.",
    "Sprijin din partea psihologilor înregistrați NIP pentru interpretare și feedback."
   ]
  },
  "price": {
   "title": "Prețuri",
   "text": "Aveți nevoie ocazional de o evaluare? Comandați per evaluare în magazin și începeți imediat. Utilizare constantă, propriul branding și administrarea utilizatorilor? Atunci se potrivește o licență; de obicei este configurată în 2 până la 3 ore.",
   "shop": "Mergeți la magazin",
   "tarieven": "Vedeți tarifele"
  },
  "faq": {
   "title": "Întrebări frecvente",
   "items": [
    {
     "q": "Cât costă o evaluare?",
     "a": "Depinde de instrument și de numărul de candidați. Prețul per evaluare îl vedeți în magazin; pentru volume mai mari pregătim o ofertă personalizată."
    },
    {
     "q": "Cât durează o evaluare pentru candidat?",
     "a": "Depinde de combinația de chestionare și teste. Dvs. alegeți ce componente folosiți."
    },
    {
     "q": "Se pot pregăti candidații?",
     "a": "Da. Candidații pot exersa gratuit cu testele de exersare și evaluarea de exersare, ca să știe la ce să se aștepte."
    },
    {
     "q": "Funcționează cu ATS-ul sau sistemul nostru HR?",
     "a": "Da, prin API și SSO, printre altele cu AFAS, Visma, Nmbrs, SuccessFactors, Recruitee și OTYS."
    },
    {
     "q": "Cât de repede putem începe?",
     "a": "Imediat prin magazin. O licență cu propriul mediu este de obicei configurată în 2 până la 3 ore."
    }
   ]
  },
  "ctaBand": {
   "title": "Curioși cum ar arăta pentru postul dvs.?",
   "text": "Într-o demonstrație gratuită vă arătăm un raport bazat pe un profil de post din organizația dvs.",
   "primary": "Programați o demonstrație gratuită",
   "secondary": "Vedeți tarifele"
  }
 }
};

// Talen zonder eigen tekst in dit bestand worden aangevuld uit
// src/data/translations-content/<taal>.json. Zie vertaal-inhoud.js.
Object.assign(werkgeversContent, vulAan(werkgeversContent));
