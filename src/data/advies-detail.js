// Advies-detailpagina's (NL). Eén item per advies-/trainingsonderwerp.
// De template /advies/[slug] maakt er een pagina van (zelfde patroon als de assessments).
// Content overgenomen en samengevat van de originele hrmforce.com/advies/<slug>/-pagina's.
//
// De tekst staat alleen in het Nederlands. vertaalAlles maakt er een kopie per
// taal van met de vertalingen uit src/data/translations-content/<taal>.json.

import { vertaalAlles } from "./vertaal-inhoud.js";

const ADVIES_NL = [
  {
    slug: "certificatietraining",
    image: "/media/stock/pexels-3184465.webp",
    title: "Certificatietraining",
    metaTitle: "Certificatietraining | Gecertificeerd hrmforce-gebruiker worden | hrmforce",
    metaDescription:
      "Gebruikers voorbereiden op de praktijk rond de implementatie en het gebruik van hrmforce en de vragenlijsten. Word gecertificeerd hrmforce-gebruiker.",
    intro: [
      "Voor een deel van de vragenlijsten en oplossingen van hrmforce is een training nodig. Laat je vooraf informeren over hoe je de instrumenten inzet. Zeker bij persoonlijkheidsvragenlijsten is een training op maat aan te raden.",
      "Doel van de training: gebruikers voorbereiden op de praktijk rond de implementatie en het gebruik van hrmforce en de vragenlijsten.",
    ],
    body: [
      "We organiseren live trainingen waarin we deelnemers leren werken met hrmforce en de mogelijkheid bieden om gecertificeerd hrmforce-gebruiker te worden. De certificatietraining is bedoeld voor managers die coachend leidinggeven, (loopbaan)begeleiders en coaches, HR-verantwoordelijken, opleiders en trainers en P&O-deskundigen die met hrmforce willen werken. Daarnaast is de training geschikt voor medewerkers die hun interne deskundigheid rond het werken met vragenlijsten willen vergroten.",
      "Na afloop van de training kent de deelnemer de mogelijkheden en toepassingen van de instrumenten en is bekend met de theorie rond persoonlijkheid en competenties.",
    ],
    bullets: [
      "Kent de mogelijkheden en toepassingen van de instrumenten",
      "Is bekend met de theorie rond persoonlijkheid en competenties",
      "Heeft inzicht in het eigen profiel op de verschillende vragenlijsten",
      "Kan feedbackgesprekken met medewerkers organiseren en voeren",
      "Heeft onder begeleiding concrete feedbackgesprekken gevoerd en geëvalueerd",
      "Kan resultaten interpreteren voor loopbaan- en persoonlijke ontwikkelingsvragen",
      "Kan de basis leggen voor een coachingtraject",
    ],
    cta: "Plan een kennismaking",
  },
  {
    slug: "loopbaan-assessment",
    image: "/media/stock/pexels-1181533.webp",
    title: "Loopbaan-assessment",
    metaTitle: "Loopbaan-assessment | Beroepskeuze en carrièreadvies | hrmforce",
    metaDescription:
      "Een wetenschappelijk onderbouwd loopbaan-assessment dat persoonlijkheid, talenten en interesses samenbrengt in een onderbouwd advies over passende beroepsgroepen.",
    intro: [
      "Sta je op een kruispunt in je loopbaan of twijfel je tussen verschillende richtingen? Het loopbaan-assessment van hrmforce helpt je een onderbouwde keuze te maken.",
      "Het assessment brengt de resultaten van meerdere gevalideerde vragenlijsten samen in een advies over passende en minder passende beroepsgroepen.",
    ],
    body: [
      "In het assessment staan drie fundamentele vragen centraal. Wie ben ik: een analyse van persoonlijkheid, waarden en drijfveren aan de hand van gevalideerde psychometrische methoden. Wat kan ik: het in kaart brengen van talenten, vaardigheden en competenties. Wat wil ik: het onderzoeken van interesses, motivaties en carrièredoelen.",
      "Deze drie vragen worden met drie verschillende, valide vragenlijsten gemeten. De resultaten worden samengebracht in een persoonlijk rapport met concrete beroepssuggesties, inclusief ontwikkeladvies en actiestappen. Het assessment is geschikt voor young professionals, doorgewinterde professionals die toe zijn aan een carrièreswitch, managers die hun volgende stap plannen en schoolverlaters die hun studiekeuze willen afstemmen op hun toekomstige carrière.",
    ],
    bullets: [
      "Wie ben ik: persoonlijkheid, waarden en drijfveren",
      "Wat kan ik: talenten, vaardigheden en competenties",
      "Wat wil ik: interesses, motivaties en carrièredoelen",
      "Persoonlijk rapport met concrete beroepssuggesties en ontwikkeladvies",
      "Optioneel uit te breiden met persoonlijke coaching",
    ],
    cta: "Plan een kennismaking",
  },
  {
    slug: "medezeggenschap",
    image: "/media/stock/pexels-3182812.webp",
    title: "Medezeggenschapstraining",
    metaTitle: "Medezeggenschapstraining | Training voor de MR | hrmforce",
    metaDescription:
      "Maatwerktraining voor leden van de medezeggenschapsraad van scholen. Van een afwachtende naar een pro-actieve en daadkrachtige MR.",
    intro: [
      "Als lid van de medezeggenschapsraad van je school krijg je steeds meer kansen en mogelijkheden om mee te denken en te praten over het beleid van de school en de plannen voor de toekomst. Daardoor vraagt medezeggenschap om leden die het beleid doorgronden en er daadkrachtig op reageren.",
      "Deze training is bedoeld voor leden van de medezeggenschapsraad van scholen.",
    ],
    body: [
      "Tijdens de training gebruiken we onderwerpen die voor jouw MR actueel zijn en gaan we dieper in op de Wet medezeggenschap op scholen (WMS). We kijken naar de documenten die bij medezeggenschap horen, zoals het medezeggenschapsstatuut en het reglement, en bespreken wat voor MR jullie willen zijn: afwachtend of pro-actief met eigen initiatieven.",
      "We behandelen hoe je beleidsstukken het best leest en beoordeelt, hoe een traject verloopt bij advies- of instemmingsrecht en hoe je prioriteiten stelt. Ook kijken we naar de mogelijkheden wanneer informatie niet, niet volledig of niet op tijd wordt aangeleverd, en gaan we dieper in op de algemene en bijzondere bevoegdheden uit de WMS en op de financiën.",
      "Onze trainers zijn academisch geschoold en spreken de taal van de medezeggenschap. Samen met de Universiteit van Amsterdam ontwikkelde hrmforce onderwijs team- en competentiescans die inzicht geven in je raad als team en duidelijk maken welke competenties nog verder ontwikkeld kunnen worden. Omdat het echt maatwerk is, stellen we het traject samen op basis van jullie situatie.",
    ],
    bullets: [
      "Verdieping in de WMS en de bijbehorende documenten",
      "Van een afwachtende naar een pro-actieve, daadkrachtige MR",
      "Beleidsstukken leren lezen en beoordelen",
      "Advies- en instemmingsrecht in de praktijk",
      "Team- en competentiescan voor inzicht in de raad als team",
    ],
    cta: "Plan een kennismaking",
  },
  {
    slug: "team-training",
    image: "/media/stock/pexels-3182746.webp",
    title: "Teamtraining",
    metaTitle: "Teamtraining | Je team gericht ontwikkelen | hrmforce",
    metaDescription:
      "Maatwerk teamtraining voor (team)managers die hun team verder willen ontwikkelen. Op basis van feitelijk inzicht in teamkracht, rollen en samenwerking.",
    intro: [
      "Inzicht in de teamkracht, de teamtaken en de teamdoelen vormt de basis voor een sterk teamplan. Daar dienen de rolopvatting, de rolverdeling en de samenwerking van de teamleden op aan te sluiten. Vanuit die analyse breng je de ontwikkelpunten van het team scherp in beeld.",
      "Deze training is bedoeld voor (team)managers die hun team verder willen ontwikkelen. Het niveau van de training is HBO+.",
    ],
    body: [
      "In de training leer je de succesfactoren voor teams kennen, zoals het communiceren van heldere doelstellingen, het nemen van initiatief, het belang van flexibiliteit, wederzijds respect, open communicatie en gezamenlijke verantwoordelijkheid.",
      "Daarnaast ontwikkel je de vaardigheden om je team te doorgronden en te laten groeien, passende interventies te kiezen en tot een onderbouwd teamplan te komen. De training is interactief en biedt veel ruimte voor de inbreng van eigen casuïstiek.",
      "Ieder traject wordt aangepast aan de specifieke situatie van jouw organisatie en de deelnemers. De training kan op locatie plaatsvinden; de duur hangt af van de situatie en het maximaal aantal deelnemers bedraagt tien. Door de testmethodiek van hrmforce krijg je op basis van meetgegevens inzicht in jouw team, wat het uitgangspunt van de training vormt.",
    ],
    bullets: [
      "Heldere doelstellingen communiceren en initiatief nemen",
      "Flexibiliteit, wederzijds respect en open communicatie bevorderen",
      "Gezamenlijk verantwoordelijkheid nemen",
      "Passende interventies kiezen en een onderbouwd teamplan opstellen",
      "Maatwerk op locatie, maximaal tien deelnemers",
    ],
    cta: "Plan een kennismaking",
  },
  {
    slug: "training-het-goede-gesprek",
    image: "/media/stock/pexels-3153207.webp",
    title: "Training 'Het goede gesprek'",
    metaTitle: "Training 'Het goede gesprek' | Beter evaluatiegesprekken voeren | hrmforce",
    metaDescription:
      "In deze interactieve training leer je een evaluatiegesprek voeren dat ergens over gaat. Voor medewerkers én leidinggevenden, met veel ruimte om te oefenen.",
    intro: [
      "Al een poos lang voer je zo nu en dan een functioneringsgesprek, met aan het einde van het jaar het beoordelingsgesprek. Ter voorbereiding ontvang je vaak een checklist die ook je leidinggevende invult, waarna het gesprek vooral over de verschillen tussen de lijsten gaat. Als je dat anders wilt aanpakken, biedt deze training uitkomst.",
      "De training is bedoeld voor medewerkers én leidinggevenden. Diversiteit in de groep werkt daarbij verrijkend.",
    ],
    body: [
      "In de training leer je een evaluatiegesprek voeren dat ergens over gaat: in openheid over verwachtingen en doelstellingen praten, oprecht in elkaar geïnteresseerd zijn, feedback vragen en ontwikkelpunten benoemen.",
      "Na afloop ben je meer verantwoordelijk voor je eigen ontwikkeling en kun je hiervoor een beroep doen op je leidinggevende en collega's. Afspraken over te bereiken doelen zijn bespreekbaar gemaakt en er is oprechte aandacht voor jouw ontwikkeling en bijdrage aan de organisatie. De training is interactief en biedt veel ruimte om in de praktijk te oefenen.",
      "Ieder traject wordt aangepast aan de situatie van jouw organisatie en de deelnemers en kan op locatie plaatsvinden; het maximaal aantal deelnemers bedraagt tien. Door de inzet van 360 graden feedback krijg je inzicht in je gedrag op basis van feiten, wat het uitgangspunt van de training vormt.",
    ],
    bullets: [
      "In openheid over verwachtingen en doelstellingen praten",
      "Oprecht in elkaar geïnteresseerd zijn",
      "Feedback vragen en ontwikkelpunten benoemen",
      "Zelf verantwoordelijkheid nemen voor je ontwikkeling",
      "Onderbouwd met 360 graden feedback",
    ],
    cta: "Plan een kennismaking",
  },
  {
    slug: "selectie-assessment",
    image: "/media/stock/pexels-3760067.webp",
    title: "Selectie-assessment",
    metaTitle: "Selectie-assessment | Onderbouwde selectiebeslissingen | hrmforce",
    metaDescription: "Een selectie-assessment onderbouwt je aannamebeslissing objectief en verhoogt de kans op een productieve, passende medewerker.",
    intro: [
      "Het aannemen van de juiste persoon is mensenwerk en gaat soms mis, met hoge kosten tot gevolg. Een selectie-assessment geeft objectief inzicht in geschiktheid, potentieel en risico's.",
      "Onze assessoren zetten capaciteitentests, persoonlijkheids- en drijfverenvragenlijsten in, voeren daarna een gesprek en koppelen de uitkomsten persoonlijk terug.",
    ],
    body: [
      "Je bepaalt vooraf samen met ons het functieprofiel en de competenties die er echt toe doen. Op basis daarvan stellen we het assessment samen, zodat je alleen meet wat relevant is.",
      "Je ontvangt een helder advies over de match met de functie, met concrete aandachtspunten voor het vervolggesprek en de inwerkperiode.",
      "In de praktijk nodigen we de kandidaat online uit voor de vragenlijsten en plannen we daarna een verdiepend gesprek met een assessor. Binnen een paar werkdagen ontvang je de rapportage en het advies, zodat je zonder onnodige vertraging een onderbouwde beslissing neemt. Je houdt zelf altijd de regie over de eindbeslissing; het assessment is een objectieve extra bron naast je eigen indruk.",
      "Naast de online tests kan het assessment praktijksimulaties en rollenspellen bevatten, desgewenst met een getrainde acteur. In zo\u2019n simulatie roepen we het gedrag op dat er in de functie echt toe doet, want getoond gedrag is een betrouwbare voorspeller van toekomstig gedrag. Een assessor observeert en toetst de kerncompetenties in realistische situaties, aangevuld met een competentiegericht interview. Op de assessmentdag volgt een mondelinge nabespreking en binnen twee werkdagen ontvang je een heldere schriftelijke rapportage; conform de NIP-richtlijnen delen we die pas na akkoord van de kandidaat.",
    ],
    bullets: [
      "Hogere kans op een productieve, passende medewerker",
      "Minder mismatch en verloop in de eerste maanden",
      "Een objectieve, eerlijke en navolgbare selectiebeslissing",
      "Direct bruikbare gespreks- en inwerktips",
      "Optioneel praktijksimulaties en rollenspellen met een getrainde acteur",
    ],
    cta: "Plan een selectie-assessment",
  },
  {
    slug: "ontwikkel-assessment",
    image: "/media/stock/pexels-2422293.webp",
    title: "Ontwikkelassessment met assessor (potentieelbeoordeling)",
    metaTitle: "Ontwikkelassessment met assessor: potentieel in kaart | hrmforce",
    metaDescription: "Een ontwikkel-assessment brengt potentieel en ontwikkelrichting in kaart, als basis voor gerichte groei en loopbaanstappen.",
    intro: [
      "Waar komt iemand het best tot zijn recht en welke groei is haalbaar? Bij ontwikkeling, doorstroom en opvolging wil je die vraag onderbouwd beantwoorden, niet op gevoel.",
      "Een ontwikkel-assessment (potentieelbeoordeling) maakt talenten, drijfveren en groeimogelijkheden zichtbaar en vertaalt die naar een concrete ontwikkelrichting.",
    ],
    body: [
      "Een assessor meet persoonlijkheid, drijfveren en cognitief vermogen en bekijkt die door de bril van de competenties die er in de rol toe doen. In een persoonlijk terugkoppelgesprek bespreken we de uitkomsten en de ontwikkelrichting.",
      "Zo investeer je gericht in ontwikkeling die past bij de persoon en de organisatie, met een helder vertrekpunt voor een ontwikkelplan.",
      "Het assessment is geschikt voor medewerkers, aankomend leidinggevenden en professionals die een volgende stap overwegen. Naast de rapportage krijg je concrete ontwikkeltips en, desgewenst, een vervolgtraject met coaching, zodat de groei ook echt in gang wordt gezet en niet bij een rapport blijft.",
      "Naast de online tests kan het assessment praktijksimulaties en rollenspellen bevatten, desgewenst met een getrainde acteur. In zo\u2019n simulatie roepen we het gedrag op dat er in de functie echt toe doet, want getoond gedrag is een betrouwbare voorspeller van toekomstig gedrag. Een assessor observeert en toetst de kerncompetenties in realistische situaties, aangevuld met een competentiegericht interview. Op de assessmentdag volgt een mondelinge nabespreking en binnen twee werkdagen ontvang je een heldere schriftelijke rapportage; conform de NIP-richtlijnen delen we die pas na akkoord van de kandidaat.",
    ],
    bullets: [
      "Gerichte ontwikkeling in plaats van losse trainingen",
      "Zicht op potentieel voor doorstroom en opvolging",
      "Meer motivatie en behoud van talent",
      "Een concreet vertrekpunt voor een ontwikkelplan",
      "Optioneel praktijksimulaties en rollenspellen met een getrainde acteur",
    ],
    cta: "Plan een ontwikkel-assessment",
  },
  {
    slug: "executive-assessment",
    image: "/media/stock/pexels-3862130.webp",
    title: "Executive assessment",
    metaTitle: "Executive assessment voor leidinggevenden en directie | hrmforce",
    metaDescription: "Een diepgaand executive assessment op maat voor management- en directiefuncties, met vertrouwelijke persoonlijke terugkoppeling.",
    intro: [
      "Bij benoemingen op management- en directieniveau reikt het gevolg van een misser ver en is de foutmarge klein. Een executive assessment geeft diepgaand, onafhankelijk inzicht in leiderschap, drijfveren en strategisch vermogen.",
      "We stellen het traject op maat samen en koppelen de bevindingen persoonlijk en vertrouwelijk terug.",
    ],
    body: [
      "Het traject is bedoeld voor hoger management, bestuurs- en directiefuncties. Desgewenst starten we met een face-to-face intake voor een maatwerkprogramma, begeleid door een senior consultant.",
      "Mogelijke onderdelen zijn een interview, tests voor intelligentie en persoonlijkheid, assessment-simulaties en 360 graden feedback. Je ontvangt een terugkoppeling aan de kandidaat en een schriftelijke rapportage met concrete ontwikkeltips, plus een terugkoppeling bij de opdrachtgever, desgewenst in een driegesprek.",
      "Doorlooptijd en diepgang stemmen we af op de zwaarte van de functie. Alles gebeurt strikt vertrouwelijk: de kandidaat ontvangt altijd eerst zelf de terugkoppeling, en pas daarna delen we, in overleg, de bevindingen met de opdrachtgever. Zo combineer je een zorgvuldige, respectvolle kandidaatbeleving met een onderbouwde basis voor een zware benoeming.",
      "Wat meet het executive assessment? Persoonlijkheid en leiderschapsstijl, strategisch en analytisch denkvermogen, drijfveren en motivatie, en de competenties uit het functieprofiel, zoals visie, besluitvaardigheid, samenwerking en verandervermogen. Zo zie je hoe een kandidaat leiding geeft en waar de risico's en ontwikkelkansen liggen.",
      "Zo verloopt het. Je start met een intake over de functie en het profiel. De kandidaat vult online de tests en vragenlijsten in, gevolgd door een assessmentdag met interview en simulaties. Daarna volgen de terugkoppeling aan de kandidaat, het schriftelijke rapport en een adviesgesprek met jou als opdrachtgever.",
      "Wat kost het? Een executive assessment is maatwerk: de prijs hangt af van de onderdelen, zoals online tests, interview, simulaties en 360 graden feedback, en van het aantal kandidaten. Na de intake ontvang je een offerte op maat. Wil je alleen online tests afnemen, dan vind je de prijzen per assessment op de tarievenpagina.",
      "Voorbeeldrapport. Wil je vooraf zien hoe een rapportage eruitziet? Vraag een voorbeeldrapport aan of plan een demo, dan lopen we er samen doorheen.",
      "Naast de online tests kan het assessment praktijksimulaties en rollenspellen bevatten, desgewenst met een getrainde acteur. In zo\u2019n simulatie roepen we het gedrag op dat er in de functie echt toe doet, want getoond gedrag is een betrouwbare voorspeller van toekomstig gedrag. Een assessor observeert en toetst de kerncompetenties in realistische situaties, aangevuld met een competentiegericht interview. Op de assessmentdag volgt een mondelinge nabespreking en binnen twee werkdagen ontvang je een heldere schriftelijke rapportage; conform de NIP-richtlijnen delen we die pas na akkoord van de kandidaat.",
    ],
    bullets: [
      "Onderbouwde, onafhankelijke basis voor een zware benoeming",
      "Diep inzicht in leiderschap, drijfveren en strategisch vermogen",
      "Maatwerk en vertrouwelijk, met begeleiding door een senior consultant",
      "Concrete ontwikkeltips en terugkoppeling bij de opdrachtgever",
      "Rollenspellen en assessment-simulaties met een getrainde acteur",
      "Voor leidinggevenden, hoger management en directie",
    ],
    cta: "Bespreek een executive assessment",
  },
  {
    slug: "teamanalyse",
    image: "/media/stock/pexels-1516440.webp",
    title: "Teamanalyse / groepsassessment",
    metaTitle: "Teamanalyse | Talenten en samenwerking in je team | hrmforce",
    metaDescription: "Een teamanalyse maakt talenten, teamrollen en ontwikkelpunten van een team zichtbaar en versterkt de samenwerking.",
    intro: [
      "Sterke teams ontstaan niet vanzelf. Een teamanalyse, ook wel groepsassessment, maakt zichtbaar welke talenten en rollen aanwezig zijn en waar de samenwerking beter kan.",
      "De uitkomsten bespreken we in een teamsessie, met concrete afspraken voor betere samenwerking.",
    ],
    body: [
      "We leggen individuele profielen naast een teamanalyse en 360 feedback, zodat je zicht krijgt op rolverdeling, drijfveren en onderlinge dynamiek.",
      "Zo werk je gericht aan vertrouwen, duidelijke rollen en resultaat.",
      "Een teamanalyse werkt voor nieuwe teams die met heldere afspraken willen starten en voor bestaande teams die vastlopen of een volgende stap zetten. De begeleide teamsessie eindigt met heldere afspraken en een teamontwikkelplan waar het team zelf mee verder kan, met indien gewenst een vervolgsessie om de voortgang te bespreken.",
    ],
    bullets: [
      "Duidelijke rolverdeling en meer wederzijds begrip",
      "Sterkere samenwerking en minder frictie",
      "Een concreet teamontwikkelplan",
      "Direct toepasbaar in een begeleide teamsessie",
    ],
    cta: "Plan een teamanalyse",
  },
  {
    slug: "competentie-management",
    image: "/media/stock/pexels-3184465.webp",
    title: "Competentiemanagement",
    metaTitle: "Competentiemanagement | Visie vertalen naar competenties | hrmforce",
    metaDescription:
      "Visie en strategie vertaald naar competenties en functieprofielen, zodat er helderheid en structuur komt in alle functies. Onze adviseurs begeleiden de implementatie.",
    intro: [
      "Bij competentiemanagement vertaal je visie en strategie naar concrete doelstellingen per functie. Een zorgvuldige implementatie verdient zich terug in meer helderheid en structuur in alle functies.",
      "Elke implementatie is maatwerk. hrmforce werkt meestal in drie fases: strategie bepalen, de HR-organisatie inrichten en de ontwikkelcyclus ontwerpen en invoeren.",
    ],
    body: [
      "Bepalen van strategie. De directie vertaalt de organisatiestrategie naar een HR-strategie. Als basis gebruiken we wetenschappelijke principes van performancemanagement en competentiemanagement. Desgewenst bevragen we medewerkers over resultaatgerichtheid en over welke competenties aanwezig zijn of ontbreken. Uit de HR-strategie volgt een concrete planning.",
      "Inrichten van de HR-organisatie. De HR-afdeling bedient de organisatie beter als haar inrichting past bij de organisatiestrategie en de HR-strategie. hrmforce adviseert daarover op basis van beproefde inrichtingsconcepten en HR-benchmarks.",
      "Ontwerp en implementatie van de ontwikkelcyclus. Medewerkerontwikkeling loopt het hele jaar door en vraagt sturing van leidinggevenden. Met ontwikkelafspraken aan het begin van het jaar en doorlopende coaching vergroot je jaarlijks de inzetbaarheid van je medewerkers. Centrale vraag daarbij: beschikt de medewerker over de juiste competenties?",
      "Daarnaast maken we het gesprek over gedrag concreet met het hrmforce competentieboek, een naslagwerk met 50 competenties, en met het competentiespel, dat laat zien wat er nodig is voor een volgende ontwikkelstap. Het spel speel je alleen, met een collega of leidinggevende, of met een heel team.",
    ],
    bullets: [
      "Best practice-onderzoek binnen je organisatie, waarmee we samen het optimale competentieprofiel bepalen",
      "Inrichten van een ontwikkelcyclus, met online meetinstrumenten of een compleet developmenttraject",
      "Training van leidinggevenden in coachingsvaardigheden",
      "Functieprofielen en competenties die in alle functies dezelfde taal spreken",
      "Een naslagwerk met 50 competenties die gedrag meetbaar en bespreekbaar maken",
    ],
    cta: "Bepaal samen met een adviseur welke fase bij jouw organisatie past",
  },
  {
    slug: "talent-management",
    image: "/media/stock/pexels-1181533.webp",
    title: "Talent management",
    metaTitle: "Talent management | Talent herkennen, ontwikkelen en behouden | hrmforce",
    metaDescription:
      "Talent management regelt de in-, door- en uitstroom van talent op basis van de visie en doelen van je organisatie. hrmforce analyseert je processen en voert verbeteringen door.",
    intro: [
      "Talent management regelt de in-, door- en uitstroom van talent op basis van de visie en doelen van je organisatie. hrmforce analyseert daarvoor je processen en hulpmiddelen en voert verbeteringen door waar die het meeste opleveren.",
      "De planning van strategisch talent management bestaat bij ons uit drie fases: talent identificeren, talent ontwikkelen en talent behouden.",
    ],
    body: [
      "Pas je de 80-20 regel toe op recruitment, dan zorgt 20% van de aangeworven kandidaten voor 80% van de resultaten. Daarom richten organisaties hun werving op deze toptalenten. De huidige arbeidsmarkt maakt het daarbij nodig om talent binnen de organisatie te herkennen en te benutten, te managen, te motiveren en te behouden.",
      "Identificeren van talent. Talent wordt doorgaans als vanzelfsprekend gezien. Medewerkers zijn zich er vaak niet van bewust en weten niet hoe hun talenten bijdragen aan het succes van de organisatie. Wil je het talent in je organisatie benutten, dan weet je eerst welk talent je in huis hebt. hrmforce biedt daarvoor verschillende meetinstrumenten.",
      "Ontwikkelen van talent. Talenten komen onder andere voort uit de persoonlijkheid, intelligentie en werkstijl van een medewerker. Het herkennen van talent is geen garantie voor de ontwikkeling ervan. Met talent development ontwikkel je dat talent daadwerkelijk: we zetten daarvoor een development center, training en individuele loopbaanbegeleiding in. Onze adviseurs stellen het programma op maat samen.",
      "Behoud van talent. Na het herkennen en ontwikkelen volgt de vraag hoe je het talent in je organisatie houdt. Breng de vaardigheden van een medewerker en de uitdagingen in het werk met elkaar in verhouding: daar is iemand het meest productief en komen sterke kanten tot hun recht. Je stelt een plan op dat specifiek op jouw organisatie is gericht, om talent nu en in de toekomst te behouden.",
    ],
    bullets: [
      "Zicht op welk talent je al in huis hebt",
      "Een ontwikkelprogramma op maat: development center, training en loopbaanbegeleiding",
      "Loopbaanbeleid dat individuele en collectieve ambities verbindt",
      "Een concreet plan om talent te behouden",
      "In-, door- en uitstroom die aansluit op je organisatiedoelen",
    ],
    cta: "Zet vooraf op een rij welke functies het zwaarst wegen voor je resultaten",
  },
  // Patch 143 (9 dec 2026, akkoord Floor): nieuwe hoofdpagina's, niet in het hoofdmenu.
  {
    slug: "assessmentbureau",
    image: "/media/stock/pexels-3184360.webp",
    title: "Assessmentbureau",
    metaTitle: "Assessmentbureau: online assessments met begeleiding | hrmforce",
    metaDescription: "Een assessmentbureau met gevalideerde online assessments, NIP-psychologen en een eigen portal. Voor selectie, ontwikkeling en teams, in 29 taalversies.",
    intro: [
      "Zoek je een assessmentbureau? Dan wil je een betrouwbaar oordeel over een kandidaat of medewerker, snel en onderbouwd. hrmforce combineert gevalideerde online assessments met begeleiding door ervaren adviseurs en NIP-geregistreerde psychologen.",
      "Je kiest zelf hoeveel je uitbesteedt: van losse afname via de shop tot een volledig traject met interview, simulaties en persoonlijke terugkoppeling.",
    ],
    body: [
      "Wat doet een assessmentbureau? Een assessmentbureau meet met tests, vragenlijsten en gesprekken hoe goed iemand past bij een functie of waar ontwikkelkansen liggen. De uitkomst is een rapport met een onderbouwd advies voor selectie, ontwikkeling of loopbaan.",
      "Online of op locatie. De meeste trajecten starten online: kandidaten vullen de vragenlijsten in hun eigen taal in. Waar nodig volgen een interview, een rollenspel of een praktijksimulatie met een getrainde acteur, en een persoonlijke terugkoppeling.",
      "Zelf doen of uitbesteden. Met een eigen hrmforce-portal nodig je kandidaten zelf uit en lees je de rapporten direct. Wil je een onafhankelijk oordeel, dan neemt een adviseur van hrmforce het traject over, van functieprofiel tot eindadvies.",
      "Kwaliteit en privacy. De instrumenten zijn wetenschappelijk onderbouwd en gereviewd door NIP-geregistreerde psychologen. Gegevens blijven binnen de EU en je legt de afspraken vast in een verwerkersovereenkomst.",
    ],
    bullets: [
      "Gevalideerde assessments voor selectie, ontwikkeling en teams",
      "Begeleiding door ervaren adviseurs en NIP-psychologen",
      "Online in 29 taalversies, waar nodig met interview en simulatie",
      "Van losse afname tot een volledig uitbesteed traject",
      "Gegevens binnen de EU, met verwerkersovereenkomst",
    ],
    cta: "Bespreek je assessmentvraag",
  },
  {
    slug: "reorganisatie-assessment",
    image: "/media/stock/pexels-3183150.webp",
    title: "Reorganisatie-assessment",
    metaTitle: "Reorganisatie-assessment: objectief herplaatsen | hrmforce",
    metaDescription: "Bij een reorganisatie objectief en uitlegbaar plaatsen? Een reorganisatie-assessment brengt competenties, capaciteiten en drijfveren in kaart.",
    intro: [
      "Bij een reorganisatie worden functies opnieuw bezet. Medewerkers en ondernemingsraad willen dat dit eerlijk en uitlegbaar gebeurt. Een reorganisatie-assessment geeft een objectief beeld van wie past bij welke nieuwe rol.",
      "hrmforce stelt het traject samen op basis van de nieuwe functieprofielen en zorgt voor een zorgvuldige terugkoppeling aan iedere deelnemer.",
    ],
    body: [
      "Van nieuwe functieprofielen naar meetplan. We vertalen de nieuwe functies naar competenties en kiezen daar de passende instrumenten bij, bijvoorbeeld een persoonlijkheidsvragenlijst, een capaciteitentest en een drijfverentest.",
      "Eerlijk en uitlegbaar. Iedere medewerker doorloopt hetzelfde traject en wordt vergeleken met een passende normgroep. Zo onderbouw je plaatsingsbesluiten en kun je ze toelichten aan medewerkers en de ondernemingsraad.",
      "Zorgvuldige terugkoppeling. Medewerkers krijgen hun uitkomsten eerst zelf te zien en te horen, ook als ze niet in de gewenste functie terechtkomen. Het rapport bevat ontwikkeltips die bruikbaar blijven, binnen of buiten de organisatie.",
      "Ook voor mobiliteit en loopbaan. Dezelfde uitkomsten helpen bij interne mobiliteit, loopbaangesprekken en een eventueel vervolgtraject buiten de organisatie.",
    ],
    bullets: [
      "Objectieve basis voor plaatsingsbesluiten",
      "Gelijke behandeling van alle medewerkers",
      "Uitlegbaar richting medewerkers en ondernemingsraad",
      "Afgestemd op de nieuwe functieprofielen",
      "Ontwikkeltips voor iedere deelnemer",
    ],
    cta: "Bespreek je reorganisatie",
  },
  {
    slug: "kleurentest-voor-teams",
    image: "/media/stock/pexels-1367271.webp",
    title: "Kleurentest voor teams",
    metaTitle: "Kleurentest voor teams: samenwerking in kaart | hrmforce",
    metaDescription: "Een kleurentest voor je hele team: zie hoe collega's communiceren en samenwerken, en bespreek het in een teamsessie. Op basis van de typologie van Jung.",
    intro: [
      "Een kleurentest is een toegankelijke manier om verschillen in een team bespreekbaar te maken. Ieder teamlid krijgt een eigen kleurprofiel, en samen zie je hoe het team is samengesteld.",
      "Voor werkgevers zetten we de kleurentest in als teaminstrument: met een teamoverzicht, een begeleide sessie en concrete afspraken over samenwerken.",
    ],
    body: [
      "Zo werkt het. Teamleden vullen online een korte vragenlijst in, gebaseerd op de typologie van Jung. Ieder krijgt een persoonlijk profiel; de leidinggevende krijgt een overzicht van de verdeling in het team.",
      "Van profiel naar gesprek. De kleuren geven een gemeenschappelijke taal: wie wil eerst de feiten, wie zoekt verbinding, wie wil snel beslissen. In een teamsessie vertaal je dat naar afspraken over overleg, feedback en taakverdeling.",
      "Verder dan vier kleuren. Wil je dieper inzicht, bijvoorbeeld in teamrollen of in de vijf lagen waarop teams vastlopen, dan combineer je de kleurentest met een teamanalyse of de Lencioni teamscan.",
      "Probeer het eerst zelf. Met de gratis kleurentest op onze site ontdek je je eigen kleur. Voor een team gebruik je de zakelijke versie met teamoverzicht.",
    ],
    bullets: [
      "Toegankelijke start voor een teamgesprek",
      "Persoonlijk profiel voor ieder teamlid",
      "Teamoverzicht voor de leidinggevende",
      "Gemeenschappelijke taal voor samenwerken",
      "Uit te breiden met teamanalyse of Lencioni teamscan",
    ],
    cta: "Plan een teamsessie",
  },
];

// { nl: [...], en: [...], de: [...], ... } Gebruik adviesDetailVoor(taal).
export const adviesDetail = vertaalAlles(ADVIES_NL);

export const adviesDetailVoor = (taal) => adviesDetail[taal] ?? adviesDetail.en ?? adviesDetail.nl;

/** De slugs zijn in elke taal gelijk, zodat de URL overal hetzelfde is. */
export const ADVIES_SLUGS = ADVIES_NL.map((a) => a.slug);
