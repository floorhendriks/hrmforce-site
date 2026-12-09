// Homepage-content per taal, gebruikt door src/components/Home.astro.
// NL = leidend. DE/FR/ES/RO zijn een eerste vertaalslag, laat nakijken door een native speaker.
import { vulAan } from "./vertaal-inhoud.js";

const IMG = {
  "big-five": "/media/wp-content/uploads/2021/01/big-fifty.svg",
  "cognitieve-test": "/media/wp-content/uploads/2021/01/abilityscan-1.svg",
  "disc-test": "/media/wp-content/uploads/2025/10/Disc-test-screen.webp",
  "drijfverentest": "/media/wp-content/uploads/2021/01/drijfverentest-2.svg",
  "360-graden-feedback": "/media/wp-content/uploads/2021/02/360graden-feedback.svg",
  "studiekeuzetest": "/media/wp-content/uploads/2023/02/studiekeuze-test-hrmforce.webp",
};
const REV = {
  esther: { href: "https://www.google.com/maps/contrib/115910511765005052442/reviews", avatar: "https://lh3.googleusercontent.com/a/ACg8ocIhKQ63iBmiXYhMAhfrrkFkQaxjlYW2KO2B8gdpuQjOtNvXFQ=s128-c0x00000000-cc-rp-mo" },
  eric: { href: "https://www.google.com/maps/contrib/103157241363380674799/reviews", avatar: "https://lh3.googleusercontent.com/a-/ALV-UjWrAxJ0maIGi5Z1EyHdGPMCO-qcqcM2t-pCd8Hj_hpyD6boNqDM=s128-c0x00000000-cc-rp-mo-ba2" },
  juliette: { href: "https://www.google.com/maps/contrib/103151884185464760911/reviews", avatar: "https://lh3.googleusercontent.com/a-/ALV-UjWzNKARK4Sotv0Pu1cRYYw1lEBsdx1-ocrtfJ08Vu1qLn15rQ_w=s128-c0x00000000-cc-rp-mo" },
};
const feat = (slug, title, goal) => ({ slug, image: IMG[slug], title, goal });

export const homepageContent = {
  nl: {
    meta: { title: "Online assessments en talentmanagement software | hrmforce", description: "De talentmanagement software van hrmforce helpt HR-managers wereldwijd meer rendement halen uit medewerkers. Wetenschappelijk gevalideerde online assessments." },
    sticky: { text: "ontdek vrijblijvend welke aanpak past bij jouw HR-vraag.", ghost: "Bekijk assessments", primary: "Plan een gratis demo" },
    hero: { eyebrow: "Talentmanagement software", h1pre: "Neem betere beslissingen over ", h1em: "mensen", h1post: "", sub: "Onderbouwd, snel en objectief. Wetenschappelijk gevalideerde assessments voor selectie, ontwikkeling en teams.", ctaPrimary: "Plan een gratis demo", ctaGhost: "Bekijk alle assessments", micro: "Binnen 24 uur reactie", chooseLabel: "Waar ben je naar op zoek?", chooseSelect: "Ik wil selecteren", chooseDevelop: "Ik wil ontwikkelen", badges: ["Gevalideerd", "NIP-psychologen", "AVG-proof (EU)"], trustlink: "Zo borgen we validiteit en AVG" },
    glass: { head: "Competentieprofiel", live: "live data", stats: [{ b: "242.000", label: "tests afgelopen jaar" }, { b: "1.200+", label: "organisaties" }, { b: "4,9", label: "beoordeling" }], bars: [{ label: "Persoonlijkheid", w: "86%" }, { label: "Drijfveren", w: "72%" }, { label: "Cognitief", w: "64%" }, { label: "Potentieel", w: "91%" }], foot: "↑ Ontwikkeltrend · match met functie <b>88%</b>" },
    metrics: [{ big: "242.000", label: "tests afgelopen jaar" }, { big: "1.200+", label: "organisaties" }, { big: "4,9/5", label: "klantbeoordeling" }, { big: "20+ jaar", label: "ervaring" }],
    proof: { trustedBy: "Vertrouwd door 1.200+ organisaties", sectorLine: "Van overheid en banken tot zorg, onderwijs en industrie, 1.200+ organisaties kiezen hrmforce." },
    spotlight: { caption: "Tevreden klant · Google-review" },
    reviews: [
      { name: "Esther M.", ...REV.esther, text: "Enorm klantvriendelijk en meedenkend. hrmforce heeft mij geholpen talenten en ontwikkelpunten van mijn medewerkers in kaart te brengen, wat heeft gezorgd voor een enorme boost voor het bedrijf." },
      { name: "Eric H.", ...REV.eric, text: "Goede dienstverlener met uitstekende tools voor talentontwikkeling. Zo help je organisaties vooruit." },
      { name: "Juliëtte K.", ...REV.juliette, text: "Leuke gratis kleurentest gedaan! Prettige en professionele dienstverlening." },
    ],
    why: { eyebrow: "", title: "Beoordeel en ontwikkel talent op één plek", lead: "36+ gevalideerde assessments, matchprofielen en gesprekscyclus in één omgeving. Geen losse tools meer." },
    valueProps: [
      { icon: "shield", h: "36+ gevalideerde assessments", p: "Gebouwd op de Big Five en klassieke testtheorie, gereviewd door NIP-geregistreerde psychologen. 242.000 afnames per jaar." },
      { icon: "bolt", h: "Binnen een uur live", p: "Portal in je eigen huisstijl, kandidaten in één klik uitgenodigd, rapport direct na afronding in je inbox." },
      { icon: "globe", h: "29 taalversies, één platform", p: "Kandidaten testen in hun eigen taal. Selectie, ontwikkeling en gesprekscyclus in dezelfde omgeving." },
      { icon: "lock", h: "100% EU-verwerking", p: "Data blijft binnen de EU, versleutelde verbindingen, verwerkersovereenkomst en bewaartermijn per assessment instelbaar." },
    ],
    compare: { eyebrow: "", title: "Van onderbuikgevoel naar onderbouwd met data", lead: "Stop met gokken op cv en gevoel. Beslis op basis van gevalideerde data.", oldTitle: "De oude manier", newTag: "Met hrmforce", newTitle: "De onderbouwde manier", old: ["Beslissen op cv en onderbuikgevoel", "Dure mismatch bij een verkeerde hire", "Ontwikkeling zonder richting", "Losse tools, geen overzicht"], new: ["Objectieve scores tegen een normgroep", "Match-score per kandidaat op je eigen topprofiel", "Ontwikkelrapport met concrete acties per competentie", "36+ assessments in 29 taalversies op één platform"] },
    outcome: { statBold: "Tot 40% meer rendement", statRest: "van een bovengemiddeld presterende medewerker.", sub: "Een medewerker die op zijn plek zit levert meetbaar meer op, maakt minder fouten en blijft langer. Met gevalideerde assessments vergroot je de kans dat je juist die mensen aanneemt en behoudt.", note: "Gebaseerd op onderzoek naar prestatieverschillen tussen medewerkers in dezelfde functie." },
    casesTeaser: { eyebrow: "Klantcases", title: "Zo pakt het uit in de praktijk", lead: "Zo zetten organisaties in uiteenlopende sectoren hrmforce in voor selectie, ontwikkeling en teams.", linkLabel: "Bekijk alle klantcases", highlights: [
      { sector: "Zorg", result: "Kortere doorlooptijd in selectie" },
      { sector: "Onderwijs", result: "Gerichtere ontwikkelgesprekken" },
      { sector: "Industrie", result: "Snellere, consistentere hires" },
    ] },
    featured: { eyebrow: "Populaire assessments", title: "Kies uit wetenschappelijk gevalideerde vragenlijsten", lead: "Voor selectie, ontwikkeling en teams. Elk instrument met een helder doel en een direct bruikbaar rapport.", cardCta: "Bekijk assessment", allBtn: "Bekijk alle assessments", items: [
      feat("big-five", "Persoonlijkheidstest: Big Five", "Persoonlijkheid vertaald naar werkgerelateerde competenties."),
      feat("cognitieve-test", "Cognitieve capaciteitentest", "Meet werk- en denkniveau en leervermogen objectief."),
      feat("disc-test", "DISC Test", "Inzicht in gedrag, communicatie en samenwerking."),
      feat("drijfverentest", "Drijfverentest", "Ontdek wat iemand motiveert en energie geeft."),
      feat("360-graden-feedback", "360 graden feedback", "Feedback van collega's, leidinggevenden en klanten."),
      feat("studiekeuzetest", "Studiekeuzetest", "Passende opleidingen op basis van interesses."),
    ] },
    how: { eyebrow: "Zo werkt het", title: "hrmforce in 3 stappen", lead: "In drie stappen opgezet, wetenschappelijk onderbouwd en direct bruikbaar in je gesprek of besluit.", steps: [
      { h: "Kies wat past", p: "Selecteer een wetenschappelijk gevalideerde vragenlijst voor selectie, ontwikkeling of teams. Twijfel je? Onze specialisten adviseren vrijblijvend." },
      { h: "Nodig kandidaten uit", p: "Verstuur in één klik een persoonlijke uitnodigingslink. Kandidaten vullen de vragenlijst online in, in hun eigen taal en tempo." },
      { h: "Krijg direct inzicht", p: "Het rapport komt automatisch in je inbox. Bewezen modellen, heldere uitleg en direct bruikbaar in je gesprek of besluit." },
    ] },
    faqSection: { eyebrow: "Veelgestelde vragen", title: "Direct antwoord op de vragen voor je kiest", lead: "Wat HR-managers, directies en consultants willen weten voordat ze met onze assessments en HR-tooling starten." },
    faqs: [
      { q: "Welke assessments passen bij selectie en welke bij ontwikkeling?", a: `Het doel waarvoor je het instrument inzet, bepaalt de keuze. Bij <strong>selectie</strong> zoek je signalen die voorspellen hoe iemand zich straks gedraagt in de functie. Gestructureerde capaciteitentesten en persoonlijkheidsvragenlijsten zoals de <a href="/assessments/big-five/">Big Five</a> horen daarbij.<br /><br />Bij <strong>ontwikkeling</strong> draait het om zelfinzicht, gesprek en groei. Daar passen instrumenten als <a href="/assessments/disc-test/">DISC</a> en <a href="/assessments/360-graden-feedback/">360 graden feedback</a> beter.<br /><br />In het <a href="/assessment-overzicht/">assessment-overzicht</a> zie je per instrument voor welk doel het is ontwikkeld.` },
      { q: "Hoe wetenschappelijk onderbouwd zijn de vragenlijsten van hrmforce?", a: `De vragenlijsten zijn gebouwd op bewezen modellen: de Big Five voor persoonlijkheid, werkgerelateerde drijfverenmodellen en klassieke testtheorie voor cognitief vermogen.<br /><br />Onze instrumenten zijn wetenschappelijk gevalideerd en we werken samen met NIP-geregistreerde psychologen die de inhoud van de rapporten reviewen. Wil je de onderbouwing van een specifieke vragenlijst inzien, vraag deze dan op via een <a href="/contact/">demo-gesprek</a>.` },
      { q: "Hoe snel kunnen we live met de assessments?", a: `Voor losse afnames via de <a href="/shop/">shop</a> ben je direct online. Je rekent af, ontvangt de uitnodigingslink en stuurt die door naar de kandidaat.<br /><br />Voor een licentie of implementatie binnen onze <a href="/hrm-oplossingen/">HR-tooling</a> rekenen we doorgaans twee tot drie weken voor inrichting, uitrol en gebruikersinstructie.` },
      { q: "Kunnen we de assessments koppelen aan onze HR-software?", a: `Ja. Ons <a href="/hrm-oplossingen/">platform</a> werkt samen met de meest gebruikte ATS-, HR- en payroll-systemen via API of SSO, denk aan AFAS, Visma, Nmbrs of SuccessFactors. Tijdens de intake bepalen we welke koppelingen waarde toevoegen.` },
      { q: "Hoe gaan jullie om met persoonsgegevens en de AVG?", a: `Persoonsgegevens worden verwerkt binnen de Europese Unie, met versleutelde verbindingen, rolgebaseerd beheer en instelbare bewaartermijnen. Voor elk traject leggen we een verwerkersovereenkomst vast. Kandidaten zien vooraf wat er met hun gegevens gebeurt en hoe lang deze worden bewaard.` },
      { q: "In welke talen zijn de assessments beschikbaar?", a: `Kandidaten vullen de vragenlijsten in in hun eigen taal, de meeste assessments zijn in maar liefst 29 taalversies beschikbaar. Per assessment verschilt welke talen actief zijn; op de pagina van het instrument zie je het actuele overzicht.` },
    ],
    ctaBand: { eyebrow: "Gratis assessment check", title: "Doe de gratis assessment check voor jouw organisatie", text: "In 30 minuten kijken we samen naar je HR-vraag en welke assessments of tooling waarde toevoegen.", primary: "Vraag de gratis check aan", ghost: "Bekijk de assessments", trust: ["Binnen 24 uur reactie", "Vrijblijvend, geen verkoopdruk", "1.200+ organisaties gingen je voor"] },
  },

  en: {
    meta: { title: "Talent management software | Assessments | hrmforce", description: "hrmforce talent management software helps HR managers worldwide get more out of their people. Scientifically validated online assessments." },
    sticky: { text: "discover which approach fits your HR question, no strings attached.", ghost: "View assessments", primary: "Book a free demo" },
    hero: { eyebrow: "Talent management software", h1pre: "Make better decisions about ", h1em: "people", h1post: "", sub: "Grounded, fast and objective. Scientifically validated assessments for selection, development and teams.", ctaPrimary: "Book a free demo", ctaGhost: "View all assessments", micro: "Reply within 24 hours", chooseLabel: "What are you looking for?", chooseSelect: "I want to select", chooseDevelop: "I want to develop", badges: ["Validated", "NIP psychologists", "GDPR-proof (EU)"], trustlink: "How we safeguard quality & GDPR" },
    glass: { head: "Competency profile", live: "live data", stats: [{ b: "242,000", label: "tests last year" }, { b: "1,200+", label: "organisations" }, { b: "4.9", label: "rating" }], bars: [{ label: "Personality", w: "86%" }, { label: "Drives", w: "72%" }, { label: "Cognitive", w: "64%" }, { label: "Potential", w: "91%" }], foot: "↑ Development trend · job match <b>88%</b>" },
    metrics: [{ big: "242,000", label: "tests last year" }, { big: "1,200+", label: "organisations" }, { big: "4.9/5", label: "customer rating" }, { big: "20+ yrs", label: "experience" }],
    proof: { trustedBy: "Trusted by 1,200+ organisations", sectorLine: "From government and banks to healthcare, education and industry, 1,200+ organisations choose hrmforce." },
    spotlight: { caption: "Satisfied customer · Google review" },
    reviews: [
      { name: "Esther M.", ...REV.esther, text: "Extremely customer-friendly and proactive. hrmforce helped us map the talents and development areas of our staff, which gave the business a huge boost." },
      { name: "Eric H.", ...REV.eric, text: "A great provider with excellent tools for talent development. That's how you move organisations forward." },
      { name: "Juliëtte K.", ...REV.juliette, text: "Did a fun free colour test! Pleasant and professional service." },
    ],
    why: { eyebrow: "", title: "Assess and develop talent in one place", lead: "36+ validated assessments, match profiles and the appraisal cycle in one environment. No more scattered tools." },
    valueProps: [
      { icon: "shield", h: "Scientifically validated", p: "Built on proven models (Big Five, classic test theory) and reviewed by NIP-registered psychologists." },
      { icon: "bolt", h: "Live within an hour", p: "A portal in your branding, candidates invited in one click, report automatically in your inbox." },
      { icon: "globe", h: "29 language versions, one platform", p: "Candidates test in their own language. One environment for the entire HR cycle." },
      { icon: "lock", h: "GDPR-proof & secure", p: "Processing within the EU, encrypted connections and configurable retention per assessment." },
    ],
    compare: { eyebrow: "", title: "From gut feeling to grounded in data", lead: "Stop guessing on CV and instinct. Decide based on validated data.", oldTitle: "The old way", newTag: "With hrmforce", newTitle: "The grounded way", old: ["Deciding on CV and gut feeling", "Costly mismatch on a wrong hire", "Development without direction", "Scattered tools, no overview"], new: ["Objective scores against a norm group", "A match score per candidate on your own top profile", "A development report with concrete actions per competency", "36+ assessments in 29 language versions on one platform"] },
    outcome: { statBold: "Up to 40% more return", statRest: "from an above-average performing employee.", sub: "An employee who fits the role delivers measurably more, makes fewer mistakes and stays longer. Validated assessments increase the odds that you hire and keep exactly those people.", note: "Based on research into performance differences between employees in the same role." },
    casesTeaser: { eyebrow: "Client cases", title: "How it plays out in practice", lead: "How organisations across a range of sectors use hrmforce for selection, development and teams.", linkLabel: "View all client cases", highlights: [
      { sector: "Healthcare", result: "Shorter time-to-hire" },
      { sector: "Education", result: "More focused development talks" },
      { sector: "Manufacturing", result: "Faster, more consistent hires" },
    ] },
    featured: { eyebrow: "Popular assessments", title: "Choose from scientifically validated questionnaires", lead: "For selection, development and teams. Each instrument with a clear purpose and a directly usable report.", cardCta: "View assessment", allBtn: "View all assessments", items: [
      feat("big-five", "Personality test: Big Five", "Personality translated into work-related competencies."),
      feat("cognitieve-test", "Cognitive ability test", "Objectively measures reasoning level and learning ability."),
      feat("disc-test", "DISC Test", "Insight into behaviour, communication and collaboration."),
      feat("drijfverentest", "Drives test", "Discover what motivates and energises someone."),
      feat("360-graden-feedback", "360-degree feedback", "Feedback from colleagues, managers and clients."),
      feat("studiekeuzetest", "Study choice test", "Suitable studies based on interests."),
    ] },
    how: { eyebrow: "How it works", title: "hrmforce in 3 steps", lead: "Simple, proven and directly usable in your conversation or decision.", steps: [
      { h: "Choose what fits", p: "Select a scientifically validated questionnaire for selection, development or teams. Unsure? Our specialists advise free of charge." },
      { h: "Invite candidates", p: "Send a personal invitation link in one click. Candidates complete the questionnaire online, in their own language and pace." },
      { h: "Get instant insight", p: "The report lands in your inbox automatically. Proven models, clear explanation and directly usable." },
    ] },
    faqSection: { eyebrow: "Frequently asked questions", title: "Direct answers before you choose", lead: "What HR managers, directors and consultants want to know before starting with our assessments and HR tooling." },
    faqs: [
      { q: "Which assessments fit selection and which fit development?", a: `The purpose determines the choice. For <strong>selection</strong> you look for signals that predict future behaviour, ability tests and personality questionnaires such as the <a href="/en/assessments/big-five/">Big Five</a>. For <strong>development</strong> it is about self-insight and dialogue; tools like <a href="/en/assessments/disc-test/">DISC</a> and 360-degree feedback fit better. See the <a href="/en/online-assessments/">assessment overview</a> for each instrument's purpose.` },
      { q: "How scientifically grounded are the questionnaires?", a: `Built on proven models: the Big Five for personality, work-related drives models and classic test theory for cognitive ability. Our instruments are validated and NIP-registered psychologists review the reports. Request the underpinning of a specific questionnaire via a <a href="/en/contact/">demo call</a>.` },
      { q: "How quickly can we go live?", a: `For individual purchases via the <a href="/shop/">shop</a> you are online immediately. For a licence or implementation within our <a href="/en/hrm-oplossingen/">HR tooling</a> we typically allow two to three weeks for setup and rollout.` },
      { q: "Can we integrate the assessments with our HR software?", a: `Yes. Our platform integrates with the most-used ATS, HR and payroll systems via API or SSO, such as AFAS, Visma, Nmbrs or SuccessFactors. During the intake we determine which integrations add value.` },
      { q: "How do you handle personal data and GDPR?", a: `Personal data is processed within the European Union, with encrypted connections, role-based access and configurable retention periods. We sign a data processing agreement for every track.` },
      { q: "In which languages are the assessments available?", a: `Candidates complete the questionnaires in their own language, most assessments are available in as many as 29 language versions. Which languages are active differs per assessment.` },
    ],
    ctaBand: { eyebrow: "Free assessment check", title: "Get the free assessment check for your organisation", text: "In 30 minutes we look at your HR question together and at which assessments or tooling add value.", primary: "Request the free check", ghost: "View the assessments", trust: ["Reply within 24 hours", "No obligation, no sales pressure", "1,200+ organisations went before you"] },
  },

  de: {
    meta: { title: "Talentmanagement-Software | Assessments | hrmforce", description: "Die Talentmanagement-Software von hrmforce hilft HR-Managern, mehr aus ihren Mitarbeitern herauszuholen. Wissenschaftlich validierte Online-Assessments." },
    sticky: { text: "finden Sie unverbindlich heraus, welcher Ansatz zu Ihrer HR-Frage passt.", ghost: "Assessments ansehen", primary: "Kostenlose Demo" },
    hero: { eyebrow: "Talentmanagement-Software", h1pre: "Bessere Entscheidungen über ", h1em: "Menschen", h1post: "", sub: "Fundiert, schnell und objektiv. Wissenschaftlich validierte Assessments für Auswahl, Entwicklung und Teams.", ctaPrimary: "Kostenlose Demo anfragen", ctaGhost: "Alle Assessments ansehen", micro: "Antwort binnen 24 Stunden", chooseLabel: "Wonach suchen Sie?", chooseSelect: "Ich möchte auswählen", chooseDevelop: "Ich möchte entwickeln", badges: ["Validiert", "NIP-Psychologen", "DSGVO-konform (EU)"], trustlink: "So sichern wir Qualität & DSGVO" },
    glass: { head: "Kompetenzprofil", live: "Live-Daten", stats: [{ b: "242.000", label: "Tests letztes Jahr" }, { b: "1.200+", label: "Organisationen" }, { b: "4,9", label: "Bewertung" }], bars: [{ label: "Persönlichkeit", w: "86%" }, { label: "Antriebe", w: "72%" }, { label: "Kognitiv", w: "64%" }, { label: "Potenzial", w: "91%" }], foot: "↑ Entwicklungstrend · Passung <b>88%</b>" },
    metrics: [{ big: "242.000", label: "Tests letztes Jahr" }, { big: "1.200+", label: "Organisationen" }, { big: "4,9/5", label: "Kundenbewertung" }, { big: "20+ Jahre", label: "Erfahrung" }],
    proof: { trustedBy: "Vertraut von 1.200+ Organisationen", sectorLine: "Von Behörden und Banken bis zu Gesundheit, Bildung und Industrie, 1.200+ Organisationen wählen hrmforce." },
    spotlight: { caption: "Zufriedener Kunde · Google-Bewertung" },
    reviews: [
      { name: "Esther M.", ...REV.esther, text: "Äußerst kundenfreundlich und mitdenkend. hrmforce hat uns geholfen, Talente und Entwicklungsfelder unserer Mitarbeiter sichtbar zu machen, ein enormer Schub für das Unternehmen." },
      { name: "Eric H.", ...REV.eric, text: "Ein guter Dienstleister mit hervorragenden Tools für die Talententwicklung. So bringt man Organisationen voran." },
      { name: "Juliëtte K.", ...REV.juliette, text: "Habe einen netten kostenlosen Farbtest gemacht! Angenehmer und professioneller Service." },
    ],
    why: { eyebrow: "", title: "Talente beurteilen und entwickeln an einem Ort", lead: "36+ validierte Assessments, Match-Profile und Gesprächszyklus in einer Umgebung. Keine verstreuten Tools mehr." },
    valueProps: [
      { icon: "shield", h: "Wissenschaftlich validiert", p: "Aufgebaut auf bewährten Modellen (Big Five, klassische Testtheorie) und geprüft von NIP-registrierten Psychologen." },
      { icon: "bolt", h: "In einer Stunde startklar", p: "Portal in Ihrem Branding, Kandidaten mit einem Klick eingeladen, Bericht automatisch in Ihrem Postfach." },
      { icon: "globe", h: "29 Sprachversionen, eine Plattform", p: "Kandidaten testen in ihrer eigenen Sprache. Eine Umgebung für den gesamten HR-Zyklus." },
      { icon: "lock", h: "DSGVO-konform & sicher", p: "Verarbeitung innerhalb der EU, verschlüsselte Verbindungen und einstellbare Aufbewahrungsfristen." },
    ],
    compare: { eyebrow: "", title: "Vom Bauchgefühl zu datenbasierten Entscheidungen", lead: "Schluss mit Raten nach Lebenslauf und Gefühl. Entscheiden Sie auf Basis validierter Daten.", oldTitle: "Der alte Weg", newTag: "Mit hrmforce", newTitle: "Der fundierte Weg", old: ["Entscheiden nach Lebenslauf und Bauchgefühl", "Teure Fehlbesetzung", "Entwicklung ohne Richtung", "Verstreute Tools, kein Überblick"], new: ["Objektive Werte im Vergleich zur Normgruppe", "Match-Score je Kandidat auf Ihr eigenes Topprofil", "Entwicklungsbericht mit konkreten Maßnahmen je Kompetenz", "36+ Assessments in 29 Sprachversionen auf einer Plattform"] },
    outcome: { statBold: "Bis zu 40% mehr Ertrag", statRest: "durch einen überdurchschnittlich leistenden Mitarbeiter.", sub: "Wer auf der richtigen Position sitzt, leistet messbar mehr, macht weniger Fehler und bleibt länger. Validierte Assessments erhöhen die Chance, genau diese Menschen einzustellen und zu halten.", note: "Basierend auf Forschung zu Leistungsunterschieden zwischen Mitarbeitenden in derselben Funktion." },
    casesTeaser: { eyebrow: "Kundenbeispiele", title: "So sieht es in der Praxis aus", lead: "Wie Organisationen unterschiedlicher Branchen hrmforce für Auswahl, Entwicklung und Teams nutzen.", linkLabel: "Alle Kundenbeispiele ansehen", highlights: [
      { sector: "Gesundheitswesen", result: "Kürzere Durchlaufzeit in der Auswahl" },
      { sector: "Bildung", result: "Gezieltere Entwicklungsgespräche" },
      { sector: "Industrie", result: "Schnellere, konsistentere Einstellungen" },
    ] },
    featured: { eyebrow: "Beliebte Assessments", title: "Wählen Sie aus wissenschaftlich validierten Fragebögen", lead: "Für Auswahl, Entwicklung und Teams. Jedes Instrument mit klarem Zweck und direkt nutzbarem Bericht.", cardCta: "Assessment ansehen", allBtn: "Alle Assessments ansehen", items: [
      feat("big-five", "Persönlichkeitstest: Big Five", "Persönlichkeit übersetzt in arbeitsbezogene Kompetenzen."),
      feat("cognitieve-test", "Kognitiver Fähigkeitstest", "Misst objektiv Denkniveau und Lernvermögen."),
      feat("disc-test", "DISC-Test", "Einblick in Verhalten, Kommunikation und Zusammenarbeit."),
      feat("drijfverentest", "Antriebe-Test", "Entdecken Sie, was jemanden motiviert und antreibt."),
      feat("360-graden-feedback", "360-Grad-Feedback", "Feedback von Kollegen, Führungskräften und Kunden."),
      feat("studiekeuzetest", "Studienwahltest", "Passende Ausbildungen auf Basis von Interessen."),
    ] },
    how: { eyebrow: "So funktioniert es", title: "hrmforce in 3 Schritten", lead: "Einfach, bewährt und direkt nutzbar in Ihrem Gespräch oder Ihrer Entscheidung.", steps: [
      { h: "Wählen Sie das Passende", p: "Wählen Sie einen validierten Fragebogen für Auswahl, Entwicklung oder Teams. Unsicher? Unsere Spezialisten beraten unverbindlich." },
      { h: "Kandidaten einladen", p: "Versenden Sie mit einem Klick einen persönlichen Einladungslink. Kandidaten füllen den Fragebogen online aus." },
      { h: "Sofort Einblick erhalten", p: "Der Bericht landet automatisch in Ihrem Postfach. Bewährte Modelle, klare Erklärung, direkt nutzbar." },
    ] },
    faqSection: { eyebrow: "Häufig gestellte Fragen", title: "Direkte Antworten, bevor Sie wählen", lead: "Was HR-Manager, Geschäftsführer und Berater wissen möchten, bevor sie mit unseren Assessments starten." },
    faqs: [
      { q: "Welche Assessments passen zu Auswahl und welche zu Entwicklung?", a: `Der Zweck bestimmt die Wahl. Bei der <strong>Auswahl</strong> suchen Sie Signale, die künftiges Verhalten vorhersagen, Fähigkeitstests und Persönlichkeitsfragebögen wie die Big Five. Bei der <strong>Entwicklung</strong> geht es um Selbsteinsicht und Dialog; hier passen DISC und 360-Grad-Feedback besser.` },
      { q: "Wie wissenschaftlich fundiert sind die Fragebögen?", a: `Aufgebaut auf bewährten Modellen: Big Five für Persönlichkeit und klassische Testtheorie für kognitive Fähigkeiten. Unsere Instrumente sind validiert und NIP-registrierte Psychologen prüfen die Berichte.` },
      { q: "Wie schnell können wir starten?", a: `Für Einzelkäufe über den <a href="/shop/">Shop</a> sind Sie sofort online. Für eine Lizenz oder Implementierung rechnen wir in der Regel zwei bis drei Wochen für Einrichtung und Rollout.` },
      { q: "Können wir die Assessments an unsere HR-Software anbinden?", a: `Ja. Unsere Plattform arbeitet mit den gängigsten ATS-, HR- und Lohnsystemen über API oder SSO zusammen. Im Intake bestimmen wir, welche Anbindungen Mehrwert bieten.` },
      { q: "Wie gehen Sie mit personenbezogenen Daten und der DSGVO um?", a: `Personenbezogene Daten werden innerhalb der EU verarbeitet, mit verschlüsselten Verbindungen, rollenbasiertem Zugriff und einstellbaren Aufbewahrungsfristen. Für jedes Projekt schließen wir einen Auftragsverarbeitungsvertrag.` },
      { q: "In welchen Sprachen sind die Assessments verfügbar?", a: `Kandidaten füllen die Fragebögen in ihrer eigenen Sprache aus, die meisten Assessments sind in bis zu 29 Sprachversionen verfügbar.` },
    ],
    ctaBand: { eyebrow: "Kostenloser Assessment-Check", title: "Machen Sie den kostenlosen Assessment-Check für Ihre Organisation", text: "In 30 Minuten schauen wir gemeinsam auf Ihre HR-Frage und darauf, welche Assessments oder Tools Wert schaffen.", primary: "Kostenlosen Check anfragen", ghost: "Assessments ansehen", trust: ["Antwort innerhalb von 24 Stunden", "Unverbindlich, kein Verkaufsdruck", "1.200+ Organisationen sind vorangegangen"] },
  },

  fr: {
    meta: { title: "Logiciel de gestion des talents | Évaluations | hrmforce", description: "Le logiciel de gestion des talents de hrmforce aide les responsables RH à tirer le meilleur de leurs collaborateurs. Évaluations en ligne scientifiquement validées." },
    sticky: { text: "découvrez sans engagement l'approche adaptée à votre besoin RH.", ghost: "Voir les évaluations", primary: "Démo gratuite" },
    hero: { eyebrow: "Logiciel de gestion des talents", h1pre: "Prenez de meilleures décisions sur les ", h1em: "personnes", h1post: "", sub: "Fondé, rapide et objectif. Des évaluations scientifiquement validées pour la sélection, le développement et les équipes.", ctaPrimary: "Demander une démo gratuite", ctaGhost: "Voir toutes les évaluations", micro: "Réponse sous 24 heures", chooseLabel: "Que recherchez-vous ?", chooseSelect: "Je veux sélectionner", chooseDevelop: "Je veux développer", badges: ["Validé", "Psychologues NIP", "Conforme RGPD (UE)"], trustlink: "Comment nous garantissons qualité & RGPD" },
    glass: { head: "Profil de compétences", live: "données en direct", stats: [{ b: "242 000", label: "tests l\u2019an dernier" }, { b: "1 200+", label: "organisations" }, { b: "4,9", label: "note" }], bars: [{ label: "Personnalité", w: "86%" }, { label: "Motivations", w: "72%" }, { label: "Cognitif", w: "64%" }, { label: "Potentiel", w: "91%" }], foot: "↑ Tendance de développement · adéquation <b>88%</b>" },
    metrics: [{ big: "242 000", label: "tests l\u2019an dernier" }, { big: "1 200+", label: "organisations" }, { big: "4,9/5", label: "note clients" }, { big: "20+ ans", label: "d'expérience" }],
    proof: { trustedBy: "La confiance de 1 200+ organisations", sectorLine: "Du secteur public et bancaire à la santé, l'éducation et l'industrie, 1 200+ organisations choisissent hrmforce." },
    spotlight: { caption: "Client satisfait · avis Google" },
    reviews: [
      { name: "Esther M.", ...REV.esther, text: "Extrêmement à l'écoute et force de proposition. hrmforce nous a aidés à cartographier les talents et axes de développement de nos collaborateurs, un vrai coup d'accélérateur." },
      { name: "Eric H.", ...REV.eric, text: "Un excellent prestataire avec d'excellents outils de développement des talents. C'est ainsi qu'on fait avancer les organisations." },
      { name: "Juliëtte K.", ...REV.juliette, text: "J'ai fait un test de couleurs gratuit sympa ! Service agréable et professionnel." },
    ],
    why: { eyebrow: "", title: "Évaluez et développez les talents au même endroit", lead: "36+ évaluations validées, profils de correspondance et cycle d'entretiens dans un seul environnement. Fini les outils dispersés." },
    valueProps: [
      { icon: "shield", h: "Scientifiquement validé", p: "Basé sur des modèles éprouvés (Big Five, théorie classique des tests) et revu par des psychologues agréés NIP." },
      { icon: "bolt", h: "Opérationnel en une heure", p: "Un portail à vos couleurs, des candidats invités en un clic, le rapport automatiquement dans votre boîte mail." },
      { icon: "globe", h: "29 versions linguistiques, une plateforme", p: "Les candidats passent les tests dans leur langue. Un seul environnement pour tout le cycle RH." },
      { icon: "lock", h: "Conforme RGPD & sécurisé", p: "Traitement au sein de l'UE, connexions chiffrées et durées de conservation configurables." },
    ],
    compare: { eyebrow: "", title: "De l'intuition à la décision fondée sur les données", lead: "Ne décidez plus au CV et au feeling. Décidez sur la base de données validées.", oldTitle: "L'ancienne méthode", newTag: "Avec hrmforce", newTitle: "La méthode fondée", old: ["Décider au CV et à l'intuition", "Erreur de recrutement coûteuse", "Développement sans direction", "Outils dispersés, aucune vue d'ensemble"], new: ["Des scores objectifs comparés à un groupe de référence", "Un score de correspondance par candidat sur votre propre profil de réussite", "Un rapport de développement avec des actions concrètes par compétence", "36+ évaluations en 29 versions linguistiques sur une seule plateforme"] },
    outcome: { statBold: "Jusqu'à 40% de rendement en plus", statRest: "grâce à un collaborateur performant au-dessus de la moyenne.", sub: "Une personne bien à sa place produit mesurablement plus, commet moins d'erreurs et reste plus longtemps. Des évaluations validées augmentent vos chances de recruter et de garder précisément ces personnes.", note: "D'après les recherches sur les écarts de performance entre collaborateurs occupant le même poste." },
    casesTeaser: { eyebrow: "Cas clients", title: "Ce que cela donne en pratique", lead: "Comment des organisations de secteurs variés utilisent hrmforce pour la sélection, le développement et les équipes.", linkLabel: "Voir tous les cas clients", highlights: [
      { sector: "Santé", result: "Délai de recrutement plus court" },
      { sector: "Éducation", result: "Entretiens de développement plus ciblés" },
      { sector: "Industrie", result: "Des embauches plus rapides et homogènes" },
    ] },
    featured: { eyebrow: "Évaluations populaires", title: "Choisissez parmi des questionnaires validés scientifiquement", lead: "Pour la sélection, le développement et les équipes. Chaque instrument avec un objectif clair et un rapport directement exploitable.", cardCta: "Voir l'évaluation", allBtn: "Voir toutes les évaluations", items: [
      feat("big-five", "Test de personnalité : Big Five", "La personnalité traduite en compétences professionnelles."),
      feat("cognitieve-test", "Test d'aptitudes cognitives", "Mesure objectivement le niveau de raisonnement et d'apprentissage."),
      feat("disc-test", "Test DISC", "Comprendre le comportement, la communication et la collaboration."),
      feat("drijfverentest", "Test des motivations", "Découvrez ce qui motive et donne de l'énergie."),
      feat("360-graden-feedback", "Feedback 360 degrés", "Retours des collègues, managers et clients."),
      feat("studiekeuzetest", "Test d'orientation", "Des formations adaptées selon les intérêts."),
    ] },
    how: { eyebrow: "Comment ça marche", title: "hrmforce en 3 étapes", lead: "Simple, éprouvé et directement exploitable dans votre échange ou votre décision.", steps: [
      { h: "Choisissez ce qui convient", p: "Sélectionnez un questionnaire validé pour la sélection, le développement ou les équipes. Un doute ? Nos spécialistes vous conseillent sans engagement." },
      { h: "Invitez les candidats", p: "Envoyez un lien d'invitation personnel en un clic. Les candidats répondent en ligne, dans leur langue et à leur rythme." },
      { h: "Obtenez un insight immédiat", p: "Le rapport arrive automatiquement dans votre boîte mail. Des modèles éprouvés, une explication claire, directement exploitable." },
    ] },
    faqSection: { eyebrow: "Questions fréquentes", title: "Des réponses directes avant de choisir", lead: "Ce que les responsables RH, dirigeants et consultants veulent savoir avant de démarrer." },
    faqs: [
      { q: "Quelles évaluations pour la sélection et lesquelles pour le développement ?", a: `L'objectif détermine le choix. Pour la <strong>sélection</strong>, vous cherchez des signaux prédictifs du comportement futur, tests d'aptitudes et questionnaires de personnalité comme le Big Five. Pour le <strong>développement</strong>, il s'agit d'introspection et de dialogue ; le DISC et le feedback 360° conviennent mieux.` },
      { q: "Quelle est la base scientifique des questionnaires ?", a: `Basés sur des modèles éprouvés : le Big Five pour la personnalité et la théorie classique des tests pour les aptitudes cognitives. Nos instruments sont validés et des psychologues agréés NIP revoient les rapports.` },
      { q: "En combien de temps pouvons-nous démarrer ?", a: `Pour les achats à l'unité via la <a href="/shop/">boutique</a>, vous êtes en ligne immédiatement. Pour une licence ou une implémentation, comptez généralement deux à trois semaines.` },
      { q: "Peut-on intégrer les évaluations à notre logiciel RH ?", a: `Oui. Notre plateforme s'intègre aux principaux systèmes ATS, RH et paie via API ou SSO. Lors de l'intake, nous déterminons les intégrations à valeur ajoutée.` },
      { q: "Comment gérez-vous les données personnelles et le RGPD ?", a: `Les données personnelles sont traitées au sein de l'Union européenne, avec des connexions chiffrées, un accès basé sur les rôles et des durées de conservation configurables. Un accord de traitement est signé pour chaque projet.` },
      { q: "Dans quelles langues les évaluations sont-elles disponibles ?", a: `Les candidats répondent dans leur propre langue, la plupart des évaluations sont disponibles dans pas moins de 29 versions linguistiques.` },
    ],
    ctaBand: { eyebrow: "Check évaluation gratuit", title: "Faites le check évaluation gratuit pour votre organisation", text: "En 30 minutes, nous examinons ensemble votre enjeu RH et les évaluations ou outils qui apportent de la valeur.", primary: "Demander le check gratuit", ghost: "Voir les évaluations", trust: ["Réponse sous 24 heures", "Sans engagement, sans pression commerciale", "1 200+ organisations vous ont précédé"] },
  },

  es: {
    meta: { title: "Software de gestión del talento | Evaluaciones | hrmforce", description: "El software de gestión del talento de hrmforce ayuda a los responsables de RR. HH. a sacar más partido a sus empleados. Evaluaciones online validadas científicamente." },
    sticky: { text: "descubra sin compromiso qué enfoque encaja con su reto de RR. HH.", ghost: "Ver evaluaciones", primary: "Solicitar una demo" },
    hero: { eyebrow: "Software de gestión del talento", h1pre: "Tome mejores decisiones sobre las ", h1em: "personas", h1post: "", sub: "Fundamentado, rápido y objetivo. Evaluaciones validadas científicamente para selección, desarrollo y equipos.", ctaPrimary: "Solicitar una demo gratuita", ctaGhost: "Ver todas las evaluaciones", micro: "Respuesta en 24 horas", chooseLabel: "¿Qué está buscando?", chooseSelect: "Quiero seleccionar", chooseDevelop: "Quiero desarrollar", badges: ["Validado", "Psicólogos NIP", "Cumple el RGPD (UE)"], trustlink: "Cómo garantizamos calidad y RGPD" },
    glass: { head: "Perfil de competencias", live: "datos en directo", stats: [{ b: "242.000", label: "tests el año pasado" }, { b: "1.200+", label: "organizaciones" }, { b: "4,9", label: "valoración" }], bars: [{ label: "Personalidad", w: "86%" }, { label: "Motivaciones", w: "72%" }, { label: "Cognitivo", w: "64%" }, { label: "Potencial", w: "91%" }], foot: "↑ Tendencia de desarrollo · ajuste <b>88%</b>" },
    metrics: [{ big: "242.000", label: "tests el año pasado" }, { big: "1.200+", label: "organizaciones" }, { big: "4,9/5", label: "valoración de clientes" }, { big: "20+ años", label: "de experiencia" }],
    proof: { trustedBy: "La confianza de 1.200+ organizaciones", sectorLine: "Desde la administración y la banca hasta la sanidad, la educación y la industria, 1.200+ organizaciones eligen hrmforce." },
    spotlight: { caption: "Cliente satisfecho · reseña de Google" },
    reviews: [
      { name: "Esther M.", ...REV.esther, text: "Muy cercanos y proactivos. hrmforce nos ayudó a mapear los talentos y áreas de desarrollo de nuestra plantilla, lo que dio un enorme impulso a la empresa." },
      { name: "Eric H.", ...REV.eric, text: "Un buen proveedor con excelentes herramientas para el desarrollo del talento. Así se hace avanzar a las organizaciones." },
      { name: "Juliëtte K.", ...REV.juliette, text: "¡Hice un test de colores gratuito muy ameno! Servicio agradable y profesional." },
    ],
    why: { eyebrow: "", title: "Evalúe y desarrolle el talento en un solo lugar", lead: "36+ evaluaciones validadas, perfiles de coincidencia y ciclo de entrevistas en un mismo entorno. Sin herramientas dispersas." },
    valueProps: [
      { icon: "shield", h: "Validado científicamente", p: "Basado en modelos probados (Big Five, teoría clásica de tests) y revisado por psicólogos colegiados NIP." },
      { icon: "bolt", h: "Operativo en una hora", p: "Un portal con su marca, candidatos invitados con un clic, el informe automáticamente en su bandeja de entrada." },
      { icon: "globe", h: "29 versiones de idioma, una plataforma", p: "Los candidatos realizan los tests en su propio idioma. Un único entorno para todo el ciclo de RR. HH." },
      { icon: "lock", h: "Cumple el RGPD y seguro", p: "Procesamiento dentro de la UE, conexiones cifradas y plazos de conservación configurables." },
    ],
    compare: { eyebrow: "", title: "De la intuición a decisiones basadas en datos", lead: "Deje de decidir por el CV y la intuición. Decida con datos validados.", oldTitle: "La forma antigua", newTag: "Con hrmforce", newTitle: "La forma fundamentada", old: ["Decidir por el CV y la intuición", "Un error de contratación costoso", "Desarrollo sin rumbo", "Herramientas dispersas, sin visión global"], new: ["Puntuaciones objetivas frente a un grupo normativo", "Puntuación de coincidencia por candidato con su propio perfil de éxito", "Informe de desarrollo con acciones concretas por competencia", "36+ evaluaciones en 29 versiones de idioma en una sola plataforma"] },
    outcome: { statBold: "Hasta un 40% más de rendimiento", statRest: "de un empleado con desempeño por encima de la media.", sub: "Quien está en el puesto adecuado aporta de forma medible más, comete menos errores y se queda más tiempo. Las evaluaciones validadas aumentan la probabilidad de contratar y retener justo a esas personas.", note: "Basado en la investigación sobre diferencias de desempeño entre empleados en el mismo puesto." },
    casesTeaser: { eyebrow: "Casos de clientes", title: "Así se traduce en la práctica", lead: "Cómo organizaciones de sectores diversos usan hrmforce para selección, desarrollo y equipos.", linkLabel: "Ver todos los casos de clientes", highlights: [
      { sector: "Sanidad", result: "Menor plazo de contratación" },
      { sector: "Educación", result: "Conversaciones de desarrollo más enfocadas" },
      { sector: "Industria", result: "Contrataciones más rápidas y consistentes" },
    ] },
    featured: { eyebrow: "Evaluaciones populares", title: "Elija entre cuestionarios validados científicamente", lead: "Para selección, desarrollo y equipos. Cada instrumento con un objetivo claro y un informe directamente utilizable.", cardCta: "Ver evaluación", allBtn: "Ver todas las evaluaciones", items: [
      feat("big-five", "Test de personalidad: Big Five", "La personalidad traducida a competencias profesionales."),
      feat("cognitieve-test", "Test de aptitudes cognitivas", "Mide objetivamente el nivel de razonamiento y aprendizaje."),
      feat("disc-test", "Test DISC", "Comprensión del comportamiento, la comunicación y la colaboración."),
      feat("drijfverentest", "Test de motivaciones", "Descubra qué motiva y da energía a cada persona."),
      feat("360-graden-feedback", "Feedback 360 grados", "Feedback de compañeros, responsables y clientes."),
      feat("studiekeuzetest", "Test de orientación", "Formaciones adecuadas según los intereses."),
    ] },
    how: { eyebrow: "Cómo funciona", title: "hrmforce en 3 pasos", lead: "Sencillo, probado y directamente utilizable en su conversación o decisión.", steps: [
      { h: "Elija lo que encaja", p: "Seleccione un cuestionario validado para selección, desarrollo o equipos. ¿Dudas? Nuestros especialistas le asesoran sin compromiso." },
      { h: "Invite a los candidatos", p: "Envíe un enlace de invitación personal con un clic. Los candidatos responden online, en su idioma y a su ritmo." },
      { h: "Obtenga insight al instante", p: "El informe llega automáticamente a su bandeja de entrada. Modelos probados, explicación clara y directamente utilizable." },
    ] },
    faqSection: { eyebrow: "Preguntas frecuentes", title: "Respuestas directas antes de elegir", lead: "Lo que responsables de RR. HH., directivos y consultores quieren saber antes de empezar." },
    faqs: [
      { q: "¿Qué evaluaciones encajan con selección y cuáles con desarrollo?", a: `El objetivo determina la elección. Para la <strong>selección</strong> busca señales que predigan el comportamiento futuro, tests de aptitudes y cuestionarios de personalidad como el Big Five. Para el <strong>desarrollo</strong> se trata de autoconocimiento y diálogo; el DISC y el feedback 360° encajan mejor.` },
      { q: "¿Qué base científica tienen los cuestionarios?", a: `Basados en modelos probados: el Big Five para la personalidad y la teoría clásica de tests para la capacidad cognitiva. Nuestros instrumentos están validados y psicólogos colegiados NIP revisan los informes.` },
      { q: "¿En cuánto tiempo podemos empezar?", a: `Para compras individuales a través de la <a href="/shop/">tienda</a> está online de inmediato. Para una licencia o implementación, calcule normalmente de dos a tres semanas.` },
      { q: "¿Se pueden integrar las evaluaciones con nuestro software de RR. HH.?", a: `Sí. Nuestra plataforma se integra con los principales sistemas ATS, de RR. HH. y de nóminas mediante API o SSO. En la reunión inicial definimos qué integraciones aportan valor.` },
      { q: "¿Cómo gestionan los datos personales y el RGPD?", a: `Los datos personales se procesan dentro de la Unión Europea, con conexiones cifradas, acceso por roles y plazos de conservación configurables. Firmamos un acuerdo de tratamiento de datos en cada proyecto.` },
      { q: "¿En qué idiomas están disponibles las evaluaciones?", a: `Los candidatos responden en su propio idioma, la mayoría de las evaluaciones están disponibles en hasta 29 versiones de idioma.` },
    ],
    ctaBand: { eyebrow: "Check de evaluación gratuito", title: "Haga el check de evaluación gratuito para su organización", text: "En 30 minutos analizamos juntos su reto de RR. HH. y qué evaluaciones o herramientas aportan valor.", primary: "Solicitar el check gratuito", ghost: "Ver las evaluaciones", trust: ["Respuesta en 24 horas", "Sin compromiso, sin presión comercial", "1.200+ organizaciones le precedieron"] },
  },

  ro: {
    meta: { title: "Software de management al talentelor | Evaluări | hrmforce", description: "Software-ul de management al talentelor de la hrmforce ajută managerii de HR să obțină mai mult de la angajați. Evaluări online validate științific." },
    sticky: { text: "descoperiți fără obligații ce abordare se potrivește nevoii dvs. de HR.", ghost: "Vezi evaluările", primary: "Demo gratuit" },
    hero: { eyebrow: "Software de management al talentelor", h1pre: "Luați decizii mai bune despre ", h1em: "oameni", h1post: "", sub: "Fundamentat, rapid și obiectiv. Evaluări validate științific pentru selecție, dezvoltare și echipe.", ctaPrimary: "Solicită o demonstrație gratuită", ctaGhost: "Vezi toate evaluările", micro: "Răspuns în 24 de ore", chooseLabel: "Ce căutați?", chooseSelect: "Vreau să selectez", chooseDevelop: "Vreau să dezvolt", badges: ["Validat", "Psihologi NIP", "Conform GDPR (UE)"], trustlink: "Cum asigurăm calitatea și GDPR" },
    glass: { head: "Profil de competențe", live: "date live", stats: [{ b: "242.000", label: "teste anul trecut" }, { b: "1.200+", label: "organizații" }, { b: "4,9", label: "evaluare" }], bars: [{ label: "Personalitate", w: "86%" }, { label: "Motivații", w: "72%" }, { label: "Cognitiv", w: "64%" }, { label: "Potențial", w: "91%" }], foot: "↑ Tendință de dezvoltare · potrivire <b>88%</b>" },
    metrics: [{ big: "242.000", label: "teste anul trecut" }, { big: "1.200+", label: "organizații" }, { big: "4,9/5", label: "evaluare clienți" }, { big: "20+ ani", label: "experiență" }],
    proof: { trustedBy: "De încredere pentru 1.200+ organizații", sectorLine: "De la administrație și bănci la sănătate, educație și industrie, 1.200+ organizații aleg hrmforce." },
    spotlight: { caption: "Client mulțumit · recenzie Google" },
    reviews: [
      { name: "Esther M.", ...REV.esther, text: "Extrem de orientați spre client și implicați. hrmforce ne-a ajutat să identificăm talentele și zonele de dezvoltare ale angajaților, un impuls enorm pentru companie." },
      { name: "Eric H.", ...REV.eric, text: "Un furnizor bun, cu instrumente excelente pentru dezvoltarea talentelor. Așa faci organizațiile să avanseze." },
      { name: "Juliëtte K.", ...REV.juliette, text: "Am făcut un test de culori gratuit foarte plăcut! Servicii prietenoase și profesioniste." },
    ],
    why: { eyebrow: "", title: "Evaluează și dezvoltă talentele într-un singur loc", lead: "36+ evaluări validate, profiluri de potrivire și ciclul de discuții într-un singur mediu. Fără instrumente disparate." },
    valueProps: [
      { icon: "shield", h: "Validat științific", p: "Construit pe modele dovedite (Big Five, teoria clasică a testelor) și verificat de psihologi înregistrați NIP." },
      { icon: "bolt", h: "Gata într-o oră", p: "Un portal cu identitatea dvs., candidați invitați dintr-un clic, raportul automat în inbox." },
      { icon: "globe", h: "29 versiuni lingvistice, o singură platformă", p: "Candidații susțin testele în limba lor. Un singur mediu pentru întregul ciclu de HR." },
      { icon: "lock", h: "Conform GDPR și sigur", p: "Procesare în UE, conexiuni criptate și perioade de păstrare configurabile." },
    ],
    compare: { eyebrow: "", title: "De la intuiție la decizii bazate pe date", lead: "Nu mai decideți după CV și intuiție. Decideți pe baza datelor validate.", oldTitle: "Metoda veche", newTag: "Cu hrmforce", newTitle: "Metoda fundamentată", old: ["Decizii după CV și intuiție", "O angajare greșită costisitoare", "Dezvoltare fără direcție", "Instrumente disparate, fără imagine de ansamblu"], new: ["Scoruri obiective comparate cu un grup normativ", "Scor de potrivire per candidat pe propriul profil de top", "Raport de dezvoltare cu acțiuni concrete per competență", "36+ evaluări în 29 versiuni lingvistice pe o singură platformă"] },
    outcome: { statBold: "Până la 40% randament în plus", statRest: "de la un angajat cu performanță peste medie.", sub: "Un angajat potrivit pe post livrează măsurabil mai mult, greșește mai puțin și rămâne mai mult timp. Evaluările validate cresc șansa să angajezi și să păstrezi exact acei oameni.", note: "Pe baza cercetărilor privind diferențele de performanță între angajați aflați pe același post." },
    casesTeaser: { eyebrow: "Studii de caz", title: "Cum arată în practică", lead: "Cum folosesc organizații din sectoare diverse hrmforce pentru selecție, dezvoltare și echipe.", linkLabel: "Vedeți toate studiile de caz", highlights: [
      { sector: "Sănătate", result: "Durată mai scurtă a selecției" },
      { sector: "Educație", result: "Discuții de dezvoltare mai bine țintite" },
      { sector: "Industrie", result: "Angajări mai rapide și mai constante" },
    ] },
    featured: { eyebrow: "Evaluări populare", title: "Alegeți dintre chestionare validate științific", lead: "Pentru selecție, dezvoltare și echipe. Fiecare instrument cu un scop clar și un raport direct utilizabil.", cardCta: "Vezi evaluarea", allBtn: "Vezi toate evaluările", items: [
      feat("big-five", "Test de personalitate: Big Five", "Personalitatea tradusă în competențe profesionale."),
      feat("cognitieve-test", "Test de aptitudini cognitive", "Măsoară obiectiv nivelul de raționament și de învățare."),
      feat("disc-test", "Test DISC", "Înțelegerea comportamentului, comunicării și colaborării."),
      feat("drijfverentest", "Test de motivații", "Descoperiți ce motivează și dă energie fiecărei persoane."),
      feat("360-graden-feedback", "Feedback 360 de grade", "Feedback de la colegi, manageri și clienți."),
      feat("studiekeuzetest", "Test de orientare", "Programe de studiu potrivite pe baza intereselor."),
    ] },
    how: { eyebrow: "Cum funcționează", title: "hrmforce în 3 pași", lead: "Simplu, dovedit și direct utilizabil în discuția sau decizia dvs.", steps: [
      { h: "Alegeți ce se potrivește", p: "Selectați un chestionar validat pentru selecție, dezvoltare sau echipe. Nesigur? Specialiștii noștri vă consiliază fără obligații." },
      { h: "Invitați candidații", p: "Trimiteți un link de invitație personal dintr-un clic. Candidații completează online, în limba și ritmul lor." },
      { h: "Obțineți perspective imediat", p: "Raportul ajunge automat în inbox. Modele dovedite, explicație clară, direct utilizabil." },
    ] },
    faqSection: { eyebrow: "Întrebări frecvente", title: "Răspunsuri directe înainte de a alege", lead: "Ce vor să știe managerii de HR, directorii și consultanții înainte de a începe." },
    faqs: [
      { q: "Ce evaluări se potrivesc selecției și care dezvoltării?", a: `Scopul determină alegerea. Pentru <strong>selecție</strong> căutați semnale care prezic comportamentul viitor, teste de aptitudini și chestionare de personalitate precum Big Five. Pentru <strong>dezvoltare</strong> contează autocunoașterea și dialogul; DISC și feedback-ul 360° se potrivesc mai bine.` },
      { q: "Cât de fundamentate științific sunt chestionarele?", a: `Construite pe modele dovedite: Big Five pentru personalitate și teoria clasică a testelor pentru capacitatea cognitivă. Instrumentele noastre sunt validate, iar psihologi înregistrați NIP verifică rapoartele.` },
      { q: "Cât de repede putem începe?", a: `Pentru achiziții individuale prin <a href="/shop/">magazin</a> sunteți online imediat. Pentru o licență sau o implementare, estimați de regulă două-trei săptămâni.` },
      { q: "Putem integra evaluările cu software-ul nostru de HR?", a: `Da. Platforma noastră se integrează cu cele mai utilizate sisteme ATS, HR și de salarizare prin API sau SSO. La întâlnirea inițială stabilim ce integrări adaugă valoare.` },
      { q: "Cum gestionați datele personale și GDPR?", a: `Datele personale sunt procesate în Uniunea Europeană, cu conexiuni criptate, acces pe bază de roluri și perioade de păstrare configurabile. Semnăm un acord de prelucrare a datelor pentru fiecare proiect.` },
      { q: "În ce limbi sunt disponibile evaluările?", a: `Candidații completează chestionarele în limba lor, majoritatea evaluărilor sunt disponibile în până la 29 versiuni lingvistice.` },
    ],
    ctaBand: { eyebrow: "Check gratuit de evaluare", title: "Fă checkul gratuit de evaluare pentru organizația ta", text: "În 30 de minute analizăm împreună întrebarea ta de HR și ce evaluări sau instrumente aduc valoare.", primary: "Solicită checkul gratuit", ghost: "Vezi evaluările", trust: ["Răspuns în 24 de ore", "Fără obligații, fără presiune comercială", "1.200+ organizații v-au precedat"] },
  },
};

// Talen zonder eigen tekst in dit bestand worden aangevuld uit
// src/data/translations-content/<taal>.json. Zie vertaal-inhoud.js.
// Patch 140 (9 dec 2026, akkoord Floor): cijferbalk met 4 cijfers, onderbouwde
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

Object.assign(homepageContent, vulAan(homepageContent));
