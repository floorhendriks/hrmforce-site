#!/usr/bin/env bash
# toepassen-141.sh  (hrmforce-site, 9 december 2026)
# Nieuwe pagina: Lencioni teamscan met workshop, samen met Jan-Hein Ooms (JHO Consultancy).
# Akkoord Floor en Jan-Hein in de call van 9 december.
#  1. Nieuwe pagina /assessments/lencioni-teamscan-workshop/ (alleen Nederlands).
#     Inhoud volgens het concept van 17 november: model, vier stappen, teamrapport,
#     dagdeel in vijf blokken, quote Han Gasseling (ING), drie vormen met prijzen
#     (€ 19 per deelnemer, € 1.450 plus € 19, € 2.250 plus € 35), FAQ en contact.
#     Niet in het menu. Bereikbaar via de link op de Lencioni-pagina en de nieuwsbrief.
#  2. /assessments/lencioni-teamdynamiek/: onderaan een verwijzing naar de nieuwe pagina.
#     Inhoud en prijs (€ 39 per losse afname) blijven ongewijzigd.
# Meting: data-b2b="lencioni-teamscan-hero", "-mail", "-bel" en "lencioni-naar-workshop".
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-141
BR=patch-141
cd "$REPO"
git fetch origin main --quiet
HOOGSTE=$(git log origin/main --oneline | grep -oE "\(patch [0-9]+\)" | grep -oE "[0-9]+" | sort -n | tail -1 || true)
echo "Laatste patch op main: ${HOOGSTE:-onbekend}"
if [ -n "${HOOGSTE:-}" ] && [ "$HOOGSTE" -ge 141 ]; then echo "STOP: patch 141 of hoger staat al op main. Vraag Claude om een nieuw nummer."; exit 1; fi
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

P_SLUG="src/pages/assessments/[slug].astro"
[ -f "$P_SLUG" ] || { echo "STOP: $P_SLUG niet gevonden, er is niets vastgelegd."; exit 1; }
[ -f src/pages/assessments/lencioni-teamscan-workshop.astro ] && { echo "STOP: de pagina bestaat al."; exit 1; }

mkdir -p src/components
cat > src/components/LencioniTeamscan.astro <<'LT_EOF'
---
// Lencioni teamscan met workshop (/assessments/lencioni-teamscan-workshop/).
// Extra pagina naast /assessments/lencioni-teamdynamiek/ (de losse vragenlijst).
// Niet in het menu: bereikbaar via de link op de Lencioni-pagina en de nieuwsbrief.
// Opgezet met Jan-Hein Ooms (JHO Consultancy), akkoord in de call van 9-12-2026.
const stappen = [
  ["Teamscan", "Elk teamlid krijgt een persoonlijke uitnodiging en vult online 38 stellingen in. Dat kost 6 minuten."],
  ["Voorgesprek", "De begeleider neemt het teamrapport door met de leidinggevende en bepaalt welke lagen centraal staan."],
  ["Workshop", "In één dagdeel bespreekt het team de scores en maakt het per laag een afspraak met eigenaar en datum."],
  ["Hermeting", "Het team vult dezelfde vragenlijst opnieuw in. De vergelijking toont welke lagen zijn verschoven."],
];
const rapport = [
  ["Model en uitleg.", "Toelichting op de piramide en de vijf lagen."],
  ["Teamtotaal.", "De gemiddelde score per laag in een grafiek, op een schaal van 1 tot 5."],
  ["Scores per teamlid.", "Naast het teamgemiddelde, zodat spreiding zichtbaar wordt."],
  ["Kenmerken en interventies.", "Per laag herkenbaar gedrag en concrete interventies."],
];
const scores = [
  ["Lager dan 2,5", "Deze laag vraagt direct aandacht. Start hier in de workshop.", "lt-rood"],
  ["2,5 tot 4", "Deze laag kan gaan knellen. Bespreek hem met het team.", "lt-oranje"],
  ["4 tot 5", "Deze laag is waarschijnlijk op orde. Houd hem op peil.", "lt-groen"],
];
const blokken = [
  ["0:00", "De vijf lagen in gewone taal", "Uitleg", "30 min", "De begeleider licht de piramide toe met voorbeelden uit het eigen werk van het team. Daarna spreekt iedereen dezelfde taal."],
  ["0:30", "Ons team in cijfers", "Plenair", "45 min", "Het team leest samen het rapport. Waar zijn de scores eensgezind, en waar lopen ze tussen teamleden uiteen?"],
  ["1:15", "Twee lagen onder de loep", "Subgroepen", "60 min", "In subgroepen werkt het team de twee lagen met de laagste score uit: welk gedrag zien we terug, en wat willen we ervoor in de plaats? Daarna een korte pauze."],
  ["2:30", "Van inzicht naar afspraak", "Plenair", "45 min", "Per laag legt het team één afspraak vast, met een eigenaar en een datum."],
  ["3:15", "Afronding", "Afsluiting", "15 min", "Het team plant de hermeting en spreekt af hoe de afspraken terugkomen in het werkoverleg."],
];
const vormen = [
  { naam: "Teamscan", prijs: "€ 19", erbij: "per deelnemer", punten: ["Online vragenlijst voor het hele team", "Teamrapport met interventies"] },
  { naam: "Teamscan + workshop", prijs: "€ 1.450", erbij: "plus € 19 per deelnemer", punten: ["Teamscan en teamrapport", "Voorgesprek met de leidinggevende", "Workshop van één dagdeel"], uitgelicht: true },
  { naam: "Teamtraject", prijs: "€ 2.250", erbij: "plus € 35 per deelnemer", punten: ["Teamscan + workshop", "Herhaalmeting voor het hele team inbegrepen", "Terugkomsessie met het team"] },
];
const faq = [
  ["Hoe lang duurt het invullen?", "Zes minuten. De vragenlijst telt 38 stellingen met een schaal van zeer oneens tot zeer eens."],
  ["Zijn individuele scores zichtbaar in het rapport?", "Ja. Het rapport toont per laag het teamgemiddelde en de score van ieder teamlid. Zo wordt zichtbaar of het team het beeld deelt."],
  ["Voor welke teams is de teamscan geschikt?", "Voor bestaande teams als nulmeting voor een teamdag, en voor nieuwe teams die taal en richting zoeken voordat de eerste wrijving ontstaat."],
  ["Kan het team de meting herhalen?", "Ja. De vragenlijst is op meerdere momenten in het teamontwikkelproces in te zetten. Een hermeting toont welke lagen zijn verschoven."],
];
const lagen = ["Resultaat", "Verantwoordelijkheid", "Betrokkenheid", "Conflict", "Vertrouwen"];
const mail = "mailto:service@hrmforce.com?subject=Lencioni%20teamscan%20met%20workshop";
const faqLd = {
  "@context": "https://schema.org",
  "@type": "FAQPage",
  mainEntity: faq.map(([q, a]) => ({ "@type": "Question", name: q, acceptedAnswer: { "@type": "Answer", text: a } })),
};
---
<div class="crumb"><div class="wrap"><a href="/">Home</a> › <a href="/assessment-overzicht/">Assessments</a> › <span>Lencioni teamscan met workshop</span></div></div>

<section class="ahero"><div class="wrap">
  <div>
    <div class="eyebrow">Teamontwikkeling</div>
    <h1>Lencioni vragenlijst voor teams, met workshop</h1>
    <p class="lt-intro">Elk teamlid vult online de Lencioni-vragenlijst in. In één dagdeel zet het team de uitkomsten daarna onder begeleiding om in concrete afspraken over vertrouwen, conflict, betrokkenheid, verantwoordelijkheid en resultaat.</p>
    <div class="lt-knoppen">
      <a href="#contact" class="btn btn-primary" data-b2b="lencioni-teamscan-hero">Plan een teamscan</a>
      <a href="#programma" class="lt-knop-licht">Bekijk het programma</a>
    </div>
  </div>
</div></section>

<section class="lt-sectie lt-cijfers-wrap"><div class="wrap lt-cijfers">
  <div><strong>38</strong><span>stellingen op een vijfpuntsschaal</span></div>
  <div><strong>6 min</strong><span>invultijd per teamlid</span></div>
  <div><strong>5 lagen</strong><span>in één teamrapport</span></div>
  <div><strong>1 dagdeel</strong><span>workshop met het hele team</span></div>
</div></section>

<section class="lt-sectie"><div class="wrap lt-twee">
  <div>
    <div class="lt-label">Het model</div>
    <h2>Vijf lagen die op elkaar voortbouwen</h2>
    <p>Patrick Lencioni beschreef in The Five Dysfunctions of a Team (2002) vijf frustraties waarop teams vastlopen. Elke laag bouwt voort op de vorige. Heeft een team moeite met vertrouwen, dan volgt angst voor conflicten, en zo verder omhoog.</p>
    <p>De vragenlijst meet per laag hoe het team ervoor staat. De scores maken bespreekbaar wat teamleden anders voor zich houden, zonder dat iemand het gesprek hoeft te openen.</p>
  </div>
  <figure class="lt-piramide" aria-label="Piramide van Lencioni met vijf lagen">
    {lagen.map((l, i) => <div class="lt-laag" style={`--i:${i}`}>{l}</div>)}
    <figcaption>Zonder vertrouwen komt geen van de lagen erboven van de grond.</figcaption>
  </figure>
</div></section>

<section class="lt-sectie lt-licht"><div class="wrap">
  <h2>Van vragenlijst naar afspraken in vier stappen</h2>
  <p class="lt-sub">De meting is het vertrekpunt. Het werk doet het team daarna zelf, met een begeleider die het gesprek structureert.</p>
  <ol class="lt-stappen">
    {stappen.map(([k, t], i) => <li><span class="lt-nr">{i + 1}</span><h3>{k}</h3><p>{t}</p></li>)}
  </ol>
</div></section>

<section class="lt-sectie"><div class="wrap lt-twee">
  <div>
    <h2>Wat staat er in het teamrapport</h2>
    <p>Het teamrapport telt acht pagina's en volgt steeds dezelfde opbouw:</p>
    <ul class="lt-lijst">
      {rapport.map(([k, t]) => <li><strong>{k}</strong> {t}</li>)}
    </ul>
  </div>
  <div>
    <h2>Zo lees je de scores</h2>
    <div class="lt-scores">
      {scores.map(([s, t, c]) => <div class={`lt-score ${c}`}><strong>{s}</strong><span>{t}</span></div>)}
    </div>
  </div>
</div></section>

<section class="lt-sectie lt-licht" id="programma"><div class="wrap">
  <h2>Het dagdeel in vijf blokken</h2>
  <p class="lt-sub">Drieënhalf uur waarin het team zelf aan het werk is, van uitleg tot afspraken. De workshop vindt plaats op locatie bij de klant of op een centrale locatie in Nederland.</p>
  <div class="lt-blokken">
    {blokken.map(([tijd, kop, vorm, duur, tekst]) => (
      <div class="lt-blok">
        <span class="lt-tijd">{tijd}</span>
        <div><h3>{kop}</h3><p>{tekst}</p></div>
        <span class="lt-vorm">{vorm}<br />{duur}</span>
      </div>
    ))}
  </div>
</div></section>

<section class="lt-sectie"><div class="wrap">
  <blockquote class="lt-quote">
    <p>"De uitkomsten van de Lencioni-vragenlijst (nulmeting) die ik voorafgaand aan deze teamdag had laten invullen was voor mij het vertrekpunt om met elkaar in dialoog te gaan over de belangrijkste onderdelen omtrent teamdynamiek: vertrouwen, conflict, betrokkenheid, verantwoordelijkheid en resultaat."</p>
    <footer>Han Gasseling, ING</footer>
  </blockquote>
</div></section>

<section class="lt-sectie lt-licht"><div class="wrap">
  <h2>Drie vormen: scan, workshop of traject</h2>
  <p class="lt-sub">Start met alleen de meting, of laat het team onder begeleiding met de uitkomsten aan de slag gaan.</p>
  <div class="lt-vormen">
    {vormen.map((v) => (
      <div class={`lt-vormkaart${v.uitgelicht ? " lt-uitgelicht" : ""}`}>
        <h3>{v.naam}</h3>
        <p class="lt-prijs"><strong>{v.prijs}</strong> <span>{v.erbij}</span></p>
        <ul>{v.punten.map((p) => <li>{p}</li>)}</ul>
      </div>
    ))}
  </div>
  <p class="lt-noot">Prijzen exclusief btw. Verdieping op de laag vertrouwen: de <a href="/assessments/big-five/">Big Fifty</a> met TeamFlow teamrollen en <a href="/assessments/360-graden-feedback/">360 graden feedback</a>. Alleen de vragenlijst zonder workshop? Bekijk de <a href="/assessments/lencioni-teamdynamiek/">Lencioni vragenlijst Teamdynamiek</a>.</p>
</div></section>

<section class="lt-sectie"><div class="wrap lt-faq">
  <h2>Veelgestelde vragen over de Lencioni vragenlijst</h2>
  {faq.map(([q, a]) => <details><summary>{q}</summary><p>{a}</p></details>)}
</div></section>

<section class="lt-sectie lt-cta" id="contact"><div class="wrap lt-cta-in">
  <div>
    <h2>Teamscan inplannen?</h2>
    <p>Onze adviseurs denken mee over de vorm die bij het team past. Bereikbaar van maandag tot en met vrijdag, 08:00 tot 18:00 uur.</p>
  </div>
  <div class="lt-knoppen">
    <a href={mail} class="btn btn-primary" data-b2b="lencioni-teamscan-mail">Mail service@hrmforce.com</a>
    <a href="tel:+31888832188" class="lt-knop-licht" data-b2b="lencioni-teamscan-bel">Bel 088 88 321 88</a>
  </div>
</div></section>

<script type="application/ld+json" set:html={JSON.stringify(faqLd)} />

<style>
  .lt-intro { color: rgba(255,255,255,.85); font-size: 17px; max-width: 640px; }
  .lt-knoppen { display: flex; flex-wrap: wrap; gap: 12px; margin-top: 20px; }
  .lt-knop-licht { display: inline-flex; align-items: center; padding: 12px 20px; border-radius: var(--radius); border: 1px solid rgba(255,255,255,.6); color: #fff; text-decoration: none; font-weight: 600; }
  .lt-cta .lt-knop-licht { border-color: var(--line); color: var(--navy); }
  .lt-sectie { padding: clamp(40px, 5vw, 64px) 0; }
  .lt-licht { background: #F4F7FB; }
  .lt-sub { max-width: 680px; margin-bottom: 24px; }
  .lt-label { font-family: var(--font-mono); font-size: 13px; color: var(--muted); text-transform: uppercase; letter-spacing: .06em; margin-bottom: 6px; }
  .lt-cijfers-wrap { padding: 28px 0; border-bottom: 1px solid var(--line); }
  .lt-cijfers { display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px; }
  .lt-cijfers strong { display: block; font-size: clamp(1.6rem, 1.2rem + 1.5vw, 2.2rem); color: var(--navy); }
  .lt-cijfers span { font-size: 14px; color: var(--muted); }
  .lt-twee { display: grid; grid-template-columns: 1fr 1fr; gap: clamp(24px, 4vw, 56px); align-items: start; }
  .lt-piramide { margin: 0; display: flex; flex-direction: column; align-items: center; gap: 6px; }
  .lt-laag { width: calc(40% + var(--i) * 15%); text-align: center; padding: 12px 8px; color: #fff; font-weight: 600; border-radius: 6px; background: color-mix(in srgb, #037ACB calc(55% + var(--i) * 11%), #1B3A6B); }
  .lt-piramide figcaption { font-size: 14px; color: var(--muted); margin-top: 10px; text-align: center; }
  .lt-stappen { list-style: none; padding: 0; margin: 0; display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px; }
  .lt-stappen li { background: #fff; border: 1px solid var(--line); border-radius: var(--radius); padding: 20px; }
  .lt-nr { display: inline-flex; width: 32px; height: 32px; align-items: center; justify-content: center; border-radius: 50%; background: #037ACB; color: #fff; font-weight: 700; margin-bottom: 10px; }
  .lt-stappen h3 { font-size: 1.1rem; margin-bottom: 6px; }
  .lt-lijst { padding-left: 18px; }
  .lt-lijst li { margin-bottom: 8px; }
  .lt-scores { display: grid; gap: 10px; }
  .lt-score { display: grid; grid-template-columns: 120px 1fr; gap: 12px; padding: 14px 16px; border-radius: var(--radius); border-left: 5px solid; background: #fff; border-top: 1px solid var(--line); border-right: 1px solid var(--line); border-bottom: 1px solid var(--line); }
  .lt-rood { border-left-color: #C0392B; } .lt-oranje { border-left-color: #E08E0B; } .lt-groen { border-left-color: #2E8B57; }
  .lt-blokken { display: grid; gap: 10px; }
  .lt-blok { display: grid; grid-template-columns: 64px 1fr 110px; gap: 16px; background: #fff; border: 1px solid var(--line); border-radius: var(--radius); padding: 16px 20px; align-items: start; }
  .lt-tijd { font-family: var(--font-mono); color: #037ACB; font-weight: 700; }
  .lt-blok h3 { font-size: 1.05rem; margin-bottom: 4px; }
  .lt-blok p { margin: 0; }
  .lt-vorm { font-size: 13px; color: var(--muted); text-align: right; }
  .lt-quote { margin: 0 auto; max-width: 820px; border-left: 4px solid #037ACB; padding: 8px 0 8px 24px; }
  .lt-quote p { font-size: 18px; line-height: 1.6; font-style: italic; }
  .lt-quote footer { margin-top: 10px; font-weight: 600; color: var(--navy); }
  .lt-vormen { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; }
  .lt-vormkaart { background: #fff; border: 1px solid var(--line); border-radius: var(--radius); padding: 24px; }
  .lt-uitgelicht { border: 2px solid #037ACB; }
  .lt-prijs strong { font-size: 1.8rem; color: var(--navy); }
  .lt-prijs span { font-size: 14px; color: var(--muted); }
  .lt-vormkaart ul { padding-left: 18px; margin: 12px 0 0; }
  .lt-noot { font-size: 14px; color: var(--muted); margin-top: 16px; }
  .lt-noot a, .lt-faq a { color: var(--blue); }
  .lt-faq { max-width: 820px; }
  .lt-faq details { border-top: 1px solid var(--line); padding: 14px 0; }
  .lt-faq summary { cursor: pointer; font-weight: 600; color: var(--navy); }
  .lt-faq details p { margin: 8px 0 0; }
  .lt-cta { border-top: 1px solid var(--line); }
  .lt-cta-in { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 20px; }
  .lt-cta-in p { max-width: 560px; }
  @media (max-width: 900px) {
    .lt-cijfers { grid-template-columns: repeat(2, 1fr); }
    .lt-twee, .lt-vormen { grid-template-columns: 1fr; }
    .lt-stappen { grid-template-columns: 1fr 1fr; }
  }
  @media (max-width: 560px) {
    .lt-stappen { grid-template-columns: 1fr; }
    .lt-blok { grid-template-columns: 52px 1fr; }
    .lt-vorm { grid-column: 2; text-align: left; }
    .lt-score { grid-template-columns: 1fr; gap: 4px; }
  }
</style>
LT_EOF

cat > src/pages/assessments/lencioni-teamscan-workshop.astro <<'LT_EOF'
---
// Lencioni teamscan met workshop. Extra pagina naast /assessments/lencioni-teamdynamiek/.
// Niet in het menu (patch 141).
import Base from "../../layouts/Base.astro";
import LencioniTeamscan from "../../components/LencioniTeamscan.astro";
const title = "Lencioni teamscan met workshop | hrmforce";
const description = "Lencioni vragenlijst voor teams met een workshop van één dagdeel. Het team zet de scores op vertrouwen, conflict, betrokkenheid, verantwoordelijkheid en resultaat om in afspraken. Vanaf € 19 per deelnemer.";
---
<Base title={title} description={description} titelExact={true}>
  <LencioniTeamscan />
</Base>
LT_EOF

python3 - <<'PYIN'
import pathlib, sys
p = pathlib.Path("src/pages/assessments/[slug].astro"); t = p.read_text(encoding="utf-8")
blok = '''{Astro.params.slug === "lencioni-teamdynamiek" && (
  <section class="lt-verwijzing-141"><div class="wrap"><div class="lt-v-in">
    <span>Liever met een workshop voor het hele team? Bekijk de teamscan met workshop: van vragenlijst naar afspraken in één dagdeel.</span>
    <a href="/assessments/lencioni-teamscan-workshop/" class="btn btn-primary" data-b2b="lencioni-naar-workshop">Bekijk de teamscan met workshop &rarr;</a>
  </div></div></section>
)}
<style>
  .lt-verwijzing-141 { padding: 8px 0 40px; }
  .lt-v-in { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px 16px; border: 1px solid var(--line); border-radius: var(--radius); padding: 16px 20px; font-weight: 600; color: var(--navy); }
</style>
</Base>'''
if "lt-verwijzing-141" in t:
    print("  al aanwezig: verwijzing op de Lencioni-pagina"); sys.exit(0)
n = t.count("</Base>")
if n != 1:
    print(f"STOP: '</Base>' {n}x gevonden in [slug].astro (verwacht 1). Er is niets vastgelegd."); sys.exit(1)
p.write_text(t.replace("</Base>", blok), encoding="utf-8"); print("  aangepast: verwijzing op de Lencioni-pagina")
PYIN

echo; echo "== Diff =="; git --no-pager diff --stat; git status --short
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-141.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-141.log 2>&1 || { echo "Build mislukt, zie /tmp/build-141.log"; tail -30 /tmp/build-141.log; exit 1; }
echo "Build ok."
N=dist/assessments/lencioni-teamscan-workshop/index.html
O=dist/assessments/lencioni-teamdynamiek/index.html
[ -f "$N" ] || { echo "  nieuwe pagina ontbreekt in de build"; exit 1; }
grep -q "Lencioni vragenlijst voor teams, met workshop" "$N" && echo "  nieuwe pagina: titel ok" || { echo "  nieuwe pagina: titel ontbreekt"; exit 1; }
grep -q "1.450" "$N" && grep -q "Han Gasseling" "$N" && echo "  nieuwe pagina: prijzen en quote ok" || { echo "  nieuwe pagina: prijzen of quote ontbreken"; exit 1; }
grep -q "lencioni-naar-workshop" "$O" && echo "  Lencioni-pagina: verwijzing ok" || { echo "  Lencioni-pagina: verwijzing ontbreekt"; exit 1; }
if grep -rl "lencioni-naar-workshop" dist/assessments --include=index.html | grep -v "lencioni-teamdynamiek" | grep -q .; then echo "  LET OP: verwijzing staat ook op andere assessmentpagina's"; exit 1; fi
grep -q "€ 39\|39,-" "$O" && echo "  Lencioni-pagina: prijs € 39 ongewijzigd" || echo "  let op: prijs € 39 niet teruggevonden, kijk even op de pagina"
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A src
git commit -q -F - <<'MSGEOF'
Lencioni teamscan met workshop: nieuwe pagina en verwijzing (patch 141)

Nieuwe pagina /assessments/lencioni-teamscan-workshop/ met model, vier
stappen, teamrapport, dagdeel in vijf blokken, quote Han Gasseling en drie
vormen met prijzen. Niet in het menu. De Lencioni-pagina verwijst ernaar.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_0183TmwYkSQJiQYjHRbpghU3
MSGEOF
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 15 min) controleert Claude de live pagina."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
