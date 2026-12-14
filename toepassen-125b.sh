#!/usr/bin/env bash
# Patch 125b voor hrmforce-site: vertaling van de negen talen nagekeken,
# kleine herstellingen, en alles live zetten (25-11-2026).
#
#   bash toepassen-125b.sh
#
#  1. Kroatisch en Servisch: "hrmforce" aan het volgende woord vastgeplakt
#     hersteld, en de teksten die DeepL oversloeg met de hand vertaald
#     (Kroatisch 3, Servisch 4).
#  2. Servisch: een Russische letter in "Neutralno" en een ontbrekende
#     plaatshouder {job} in een SEO-omschrijving hersteld. De omzetting naar
#     Latijns schrift kent voortaan ook de Russische й.
#  3. Legt dit vast op talen-negen, voegt die branch samen met main en pusht.
#     Cloudflare bouwt daarna de live site.
set -euo pipefail
cd "$(dirname "$0")"
[ -f functions/_middleware.js ] || { echo "Draai dit vanuit de hoofdmap van hrmforce-site."; exit 1; }
git fetch -q origin
git checkout -q -B talen-negen origin/talen-negen
python3 - <<'PY'
import json, pathlib
d = pathlib.Path("src/data/translations-content")
def bewerk(pad, vervang=(), nieuw=None):
    p = pathlib.Path(pad); s = p.read_text(encoding="utf-8")
    for oud, nw in vervang:
        assert oud in s, (pad, oud)
        s = s.replace(oud, nw)
    if nieuw:
        data = json.loads(s)
        for k, v in nieuw.items():
            data.setdefault(k, v)
        s = json.dumps(data, ensure_ascii=False, indent=1) + "\n"
    p.write_text(s, encoding="utf-8")
bewerk(d / "hr.json",
  [("15PFtest tvrtke hrmforcepodupruža", "Test 15PF tvrtke hrmforce pruža")],
  {"{thema} in de sector {sector}, {omvang}": "{thema} u sektoru {sector}, {omvang}",
   "Brochures, voorbeeldrapporten, handleidingen en veelgestelde vragen bij de instrumenten die hrmforce afneemt bij SHL, GITP en Talogy Cubiks. {aantal} documenten, direct te openen, zonder formulier.":
   "Brošure, ogledna izvješća, priručnici i česta pitanja za instrumente koje hrmforce koristi od SHL-a, GITP-a i Talogy Cubiksa. Broj dokumenata: {aantal}, odmah dostupni, bez obrasca.",
   "De Reflector Big Five Personality is het meest uitgebreide instrument en geeft een genuanceerd en volledig beeld van iemands persoonlijkheid in dagelijkse werksituaties. Dat komt onder andere aan de orde bij de keuze voor persoonlijke ontwikkelingsactiviteiten, loopbaankeuzes en beoordeling van potentieel voor doorgroei.":
   "Reflector Big Five Personality najopsežniji je instrument i daje nijansiranu i potpunu sliku nečije osobnosti u svakodnevnim radnim situacijama. To je važno, među ostalim, pri odabiru aktivnosti osobnog razvoja, odlukama o karijeri i procjeni potencijala za napredovanje."})
bewerk(d / "sr.json",
  [("15PFtest kompanije hrmforcepruža", "Test 15PF kompanije hrmforce pruža"),
   ("hrmforcesertifikacija korisnika", "Sertifikacija za korisnike hrmforce"),
   ("Neйtralno", "Neutralno")],
  {"Onafhankelijke beoordeling van de OPQ32 door de British Psychological Society":
   "Nezavisna ocena OPQ32 od strane British Psychological Society",
   "Welke leiderschapsrollen passen goed en welke passen minder goed bij iemand? Hoeveel energie kost het om een bepaalde rol te ontwikkelen? En welke persoonlijkheidskenmerken liggen ten grondslag aan iemands leiderschapsprofiel? Bij dergelijke vragen kan de Reflector Big Five Leadership helpen. Reflector Big Five Leadership laat zien hoeveel aanleg iemand heeft om werkgedrag dat past bij een specifieke leiderschapsrol, te ontwikkelen en langdurig vast te houden. Hiermee geeft het instrument mede inzicht in hoeverre…":
   "Koje uloge vođe nekome dobro odgovaraju, a koje manje? Koliko energije je potrebno da se razvije određena uloga? I koje osobine ličnosti stoje u osnovi nečijeg profila vođe? Kod takvih pitanja Reflector Big Five Leadership može da pomogne. Reflector Big Five Leadership pokazuje koliko neko ima predispozicija da razvije i dugoročno zadrži radno ponašanje koje odgovara određenoj ulozi vođe. Time instrument daje i uvid u to u kojoj meri…",
   "De Reflector Big Five Personality is het meest uitgebreide instrument en geeft een genuanceerd en volledig beeld van iemands persoonlijkheid in dagelijkse werksituaties. Dat komt onder andere aan de orde bij de keuze voor persoonlijke ontwikkelingsactiviteiten, loopbaankeuzes en beoordeling van potentieel voor doorgroei.":
   "Reflector Big Five Personality je najobuhvatniji instrument i daje nijansiranu i potpunu sliku nečije ličnosti u svakodnevnim radnim situacijama. To je važno, između ostalog, pri izboru aktivnosti ličnog razvoja, odlukama o karijeri i proceni potencijala za napredovanje.",
   "Beide meten werkgerelateerde persoonlijkheid. De OPQ32 werkt met 32 fijnmazige schalen, een Big Five-lijst met vijf hoofdfactoren en onderliggende facetten. Welke past, hangt af van hoeveel detail je in het gesprek wilt.":
   "Oba mere ličnost u vezi sa poslom. OPQ32 radi sa 32 detaljne skale, a Big Five upitnik sa pet glavnih faktora i pratećim aspektima. Koji odgovara zavisi od toga koliko detalja želite u razgovoru."})
bewerk("src/i18n/sr.json",
  [('"Izračunajte usklađenost kandidata sa profilom za poslovanje na internetu: {n} veština, usklađenost sa težinom, praznine i isključenja."',
    '"Izračunajte online usklađenost kandidata sa profilom {job}: {n} veština, ponderisana usklađenost, praznine i isključenja."')])
u = pathlib.Path("src/i18n/sr.json")
u.write_text(u.read_text(encoding="utf-8").replace("Neйtralno", "Neutralno").replace("Ne\\u0439tralno", "Neutralno"), encoding="utf-8")
p = pathlib.Path("scripts/hsf-srlat.mjs"); t = p.read_text(encoding="utf-8")
oud = '  ф: "f", х: "h", ц: "c", ч: "č", џ: "dž", ш: "š",\n'
assert oud in t
p.write_text(t.replace(oud, oud + '  // Russische letter die DeepL soms in Servisch zet.\n  Й: "J", й: "j",\n'), encoding="utf-8")
print("vertaling hersteld")
PY
python3 -c "import re,sys; t=open('src/data/translations-content/sr.json',encoding='utf-8').read()+open('src/i18n/sr.json',encoding='utf-8').read(); sys.exit(1 if re.search('[\\u0400-\\u04ff]',t) else 0)" || { echo "Nog Cyrillisch in het Servisch. Gestopt, niets gepusht."; exit 1; }
node scripts/genereer-mailteksten.mjs
git add -A src functions scripts
git commit -q -F - <<'MSGEOF'
Vertaling negen talen nagekeken: Kroatisch en Servisch hersteld

DeepL plakte hrmforce in het Kroatisch en Servisch aan het volgende woord,
sloeg zeven teksten over omdat de merknaam wegviel, zette een Russische
letter in het Servische Neutralno en liet de plaatshouder {job} weg. De
omzetting naar Latijns schrift kent nu ook de Russische letter.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_0183TmwWCZT5qLuGrFa1qpEY
MSGEOF
git push -q origin talen-negen
git checkout -q main
git pull -q --ff-only
git merge -q --no-edit talen-negen
git push -q origin main
echo
echo "Klaar. Alle 24 talen staan op main. Cloudflare bouwt nu de live site (een minuut of tien)."
