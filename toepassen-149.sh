#!/usr/bin/env bash
# toepassen-149.sh  (hrmforce-site, 14 december 2026, akkoord Floor in de chat)
#  1. Login-link in de topbalk verborgen op /demo/ en /werkgevers/ (alle talen).
#  2. '10.000+ deelnemers' wordt '242.000 afnames per jaar' (contact en assessmentpagina's, alle 27 talen).
#  3. Kleurentest (NL): nieuwe title en meta, blok 'In het kort' onder de test, FAQ met FAQPage-JSON-LD, datum bijgewerkt.
#  4. Kannibalisatie 'ontwikkelassessment': /advies/ontwikkel-assessment/ krijgt de hoofdterm in title en H1
#     en verwijst naar de hub /assessments/ontwikkelassessment/ (de hub verwees al terug, patch 146).
#  5. Kannibalisatie 'online assessment': hub /online-assessments/ (NL) op 'online assessments voor werkgevers';
#     het artikel wat-is-een-online-assessment krijgt bovenaan een opvallende link naar de hub.
# Gebruik: bash toepassen-149.sh --proef   (alleen wijzigen en diff tonen)
#          bash toepassen-149.sh --ja      (wijzigen, bouwen, controleren en pushen)
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-149
BR=patch-149
MODE="${1:-}"
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -q "(patch 149)"; then echo "STOP: patch 149 staat al op main"; exit 1; fi
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PYIN'
import pathlib, re, sys, json

def eenmaal(pad, oud, nieuw, label):
    p = pathlib.Path(pad); t = p.read_text(encoding="utf-8")
    if "Patch 149" in nieuw and nieuw in t:
        print(f"  al aanwezig: {label}"); return
    n = t.count(oud)
    if n != 1:
        print(f"STOP: anker '{label}' {n}x gevonden in {pad}"); sys.exit(1)
    p.write_text(t.replace(oud, nieuw), encoding="utf-8"); print(f"  aangepast: {label}")

# 1. Login-link verbergen op /demo/ en /werkgevers/
H = "src/components/Header.astro"
eenmaal(H, "const lang = getLangFromUrl(Astro.url);",
        "const lang = getLangFromUrl(Astro.url);\n// Patch 149 (akkoord Floor 14 dec): geen Login-link op /demo/ en /werkgevers/, zodat bezoekers bij de demo blijven.\nconst verbergLogin149 = /^\\/(?:[a-z]{2}(?:-[a-z]{2})?\\/)?(?:demo|werkgevers)\\/?$/.test(Astro.url.pathname);",
        "header: verbergLogin149")
eenmaal(H, '<a class="login-btn" ', '{!verbergLogin149 && <a class="login-btn" ', "header: login-link voorwaardelijk (begin)")
eenmaal(H, '{t("topbar.login")}</a>', '{t("topbar.login")}</a>}', "header: login-link voorwaardelijk (eind)")

# 2. 10.000+ deelnemers -> 242.000 afnames per jaar
pat = re.compile(r'10([.,   ])000\+ (deelnemers|participants|Teilnehmende|Teilnehmer|participantes|participanți)')
def vervang(m):
    sep, w = m.group(1), m.group(2)
    if w == "deelnemers": return "242.000 afnames per jaar"
    if w == "participants" and sep == ",": return "242,000 assessments a year"
    if w == "participants": return "242" + sep + "000 évaluations par an"
    if w in ("Teilnehmende", "Teilnehmer"): return "242.000 Assessments pro Jahr"
    if w == "participantes": return "242.000 evaluaciones al año"
    if w == "participanți": return "242.000 evaluări pe an"
tot = 0
for pad in ("src/data/contact-content.js", "src/data/assessment-detail-ui.js"):
    p = pathlib.Path(pad); t = p.read_text(encoding="utf-8")
    t2, n = pat.subn(vervang, t)
    if n: p.write_text(t2, encoding="utf-8")
    print(f"  {pad}: {n} vervangen"); tot += n
if tot == 0 and "242.000 afnames per jaar ·" not in pathlib.Path("src/data/contact-content.js").read_text(encoding="utf-8"):
    print("STOP: geen 10.000+ gevonden"); sys.exit(1)
if tot not in (0, 12):
    print(f"LET OP: {tot} vervangingen, verwacht 12")

ZIN = {
 "da": "242.000 tests om året", "nb": "242 000 tester i året", "sv": "242 000 tester per år",
 "fi": "242 000 arviointia vuodessa", "lt": "242 000 vertinimų per metus", "lv": "242 000 novērtējumu gadā",
 "et": "242 000 hindamist aastas", "pl": "242 000 ocen rocznie", "cs": "242 000 hodnocení ročně",
 "sk": "242 000 hodnotení ročne", "hu": "évente 242 000 felmérés", "sl": "242.000 ocenjevanj na leto",
 "hr": "242.000 procjena godišnje", "sr": "242.000 procena godišnje", "bg": "242 000 оценки годишно",
 "ru": "242 000 оценок в год", "uk": "242 000 оцінювань на рік", "el": "242.000 αξιολογήσεις ετησίως",
 "tr": "Yılda 242.000 değerlendirme", "pt": "242.000 avaliações por ano", "it": "242.000 valutazioni l'anno",
 "en": "242,000 assessments a year", "de": "242.000 Assessments pro Jahr", "fr": "242 000 évaluations par an",
 "es": "242.000 evaluaciones al año", "ro": "242.000 evaluări pe an",
}
def proof(lang, oud):
    i = oud.find(" · ")
    return ZIN[lang] + (oud[i:] if i >= 0 else " · " + oud)
def meta(lang, oud):
    return ZIN[lang] + " · "
def zelfde(lang, oud):
    return oud
# (oude sleutel, nieuwe sleutel, functie voor de nieuwe waarde). De oude sleutel blijft staan.
SLEUTELS = [
 ("10.000+ deelnemers · 1.200+ organisaties · 4,8/5", "242.000 afnames per jaar · 1.200+ organisaties · 4,8/5", proof),
 ("10.000+ deelnemers · ", "242.000 afnames per jaar · ", meta),
 ("Ontwikkel-assessment met assessor en potentieel | hrmforce", "Ontwikkelassessment met assessor: potentieel in kaart | hrmforce", zelfde),
 ("Ontwikkel-assessment met assessor (potentieelbeoordeling)", "Ontwikkelassessment met assessor (potentieelbeoordeling)", zelfde),
 ("Online assessments | 242.000 afnames per jaar, 4,8 op Google", "Online assessments voor werkgevers | 4,8 op Google", zelfde),
]
regel_re = re.compile(r'^(\s*)("(?:[^"\\]|\\.)*")\s*:\s*("(?:[^"\\]|\\.)*")(,?)\s*$')
telling = {}
for p in sorted(pathlib.Path("src/data/translations-content").glob("*.json")):
    lang = p.stem
    regels = p.read_text(encoding="utf-8").split("\n")
    sleutels = set()
    for r in regels:
        m = regel_re.match(r)
        if m: sleutels.add(json.loads(m.group(2)))
    uit = []; n = 0
    for r in regels:
        uit.append(r)
        m = regel_re.match(r)
        if not m: continue
        laatste = (m.group(4) == "")
        k = json.loads(m.group(2)); v = json.loads(m.group(3))
        for oud, nieuw, f in SLEUTELS:
            if k == oud and nieuw not in sleutels:
                if f is not zelfde and lang not in ZIN:
                    print(f"STOP: geen vertaling voor taal {lang}"); sys.exit(1)
                nv = f(lang, v)
                if laatste:
                    uit[-1] = uit[-1].rstrip() + ","
                uit.append(f'{m.group(1)}{json.dumps(nieuw, ensure_ascii=False)}: {json.dumps(nv, ensure_ascii=False)}' + ("" if laatste else ","))
                sleutels.add(nieuw); n += 1
    if n:
        tekst = "\n".join(uit)
        json.loads(tekst)  # moet geldige JSON blijven
        p.write_text(tekst, encoding="utf-8")
    telling[lang] = n
print("  vertaalsleutels toegevoegd: " + ", ".join(f"{k} {v}" for k, v in telling.items() if v))

# 3. Kleurentest (NL)
P = "src/pages/[...path].astro"
FAQ = [
 ("Wat is een kleurentest?", "Een kleurentest deelt gedrag in vier kleuren in: rood (daadkrachtig en direct), geel (enthousiast en sociaal), groen (zorgzaam en geduldig) en blauw (nauwkeurig en analytisch). Het model is gebaseerd op het werk van psycholoog Carl Jung."),
 ("Hoe lang duurt de kleurentest?", "Een paar minuten. Je ziet je uitslag direct na het invullen, met uitleg over jouw kleur."),
 ("Is de kleurentest echt gratis?", "Ja. De kleurentest van hrmforce is gratis en je zit nergens aan vast."),
 ("Hoe betrouwbaar is een kleurentest?", "Een kleurentest geeft een eerste, globaal beeld van je voorkeursgedrag. Voor selectie of een ontwikkeltraject is een gevalideerde persoonlijkheidsvragenlijst met normgroepen beter, zoals de Big Five of DISC."),
 ("Kan ik de kleurentest met mijn team gebruiken?", "Ja, als start van een gesprek over samenwerken. Wil je verder dan vier kleuren, bekijk dan de <a href=\"/advies/kleurentest-voor-teams/\">kleurentest voor teams</a> of <a href=\"/demo/?utm_source=hrmforce&utm_medium=kleurentest&utm_campaign=faq\">plan een demo</a> van een gevalideerd teamassessment."),
]
faq_js = json.dumps(FAQ, ensure_ascii=False)
consts = ('// Patch 149 (akkoord Floor 14 dec): kleurentest vernieuwd: title, meta, blok In het kort en FAQ met FAQPage-opmaak (alleen NL).\n'
          f'const KT149_FAQ = {faq_js};\n'
          'const kt149 = toonGratisTests && lang === "nl";\n'
          'const kt149Ld = kt149 ? JSON.stringify({ "@context": "https://schema.org", "@type": "FAQPage", mainEntity: KT149_FAQ.map(([q, a]) => ({ "@type": "Question", name: q, acceptedAnswer: { "@type": "Answer", text: a.replace(/<[^>]+>/g, "") } })) }) : "";\n'
          'const SEO_130 = { "/gratis-kleurentest/": {\n'
          '  title: "Kleurentest: gratis online, met uitleg per kleur | hrmforce",\n'
          '  description: "Doe de gratis kleurentest en ontdek of je rood, geel, groen of blauw bent. Je ziet direct je uitslag, met uitleg per kleur en wat dat betekent voor samenwerken." },\n'
          '  "/kenniscentrum/wat-is-een-online-assessment/": {')
eenmaal(P, 'const SEO_130 = { "/kenniscentrum/wat-is-een-online-assessment/": {', consts, "kleurentest: title, meta en FAQ-data")
eenmaal(P, '"/gratis-kleurentest/": "2026-12-01"', '"/gratis-kleurentest/": "2026-12-14"', "kleurentest: datum bijgewerkt")
eenmaal(P, '<script type="application/ld+json" is:inline set:html={JSON.stringify(_articleLd)}></script>',
        '<script type="application/ld+json" is:inline set:html={JSON.stringify(_articleLd)}></script>\n  {kt149Ld && <script type="application/ld+json" is:inline set:html={kt149Ld}></script>}',
        "kleurentest: FAQPage-JSON-LD")
eenmaal(P, '{testBlok && lang === "nl" && <div class="kc-b2b-137">',
        '{kt149 && <p class="kt149-kort"><strong>In het kort:</strong> de kleurentest laat in een paar minuten zien welke van de vier kleuren het best bij jouw gedrag past: rood, geel, groen of blauw. Je ziet direct je uitslag, met uitleg per kleur.</p>}\n{testBlok && lang === "nl" && <div class="kc-b2b-137">',
        "kleurentest: blok In het kort")
eenmaal(P, '{bodyBottom && <div class="kc-body" set:html={bodyBottom}></div>}',
        '{bodyBottom && <div class="kc-body" set:html={bodyBottom}></div>}\n      {kt149 && (<section class="kt149-faq"><h2>Veelgestelde vragen over de kleurentest</h2>{KT149_FAQ.map(([q, a]) => (<details><summary>{q}</summary><p set:html={a}></p></details>))}</section>)}',
        "kleurentest: zichtbare FAQ")
eenmaal(P, '.kc-b2b-137 { display: flex;',
        '.kt149-kort { margin: 0 0 22px; padding: 14px 18px; border-left: 4px solid var(--navy); background: var(--bg-soft, #f5f7fa); border-radius: var(--radius); }\n.kt149-faq { margin: 36px 0 8px; }\n.kt149-faq details { border-bottom: 1px solid var(--line); padding: 12px 0; }\n.kt149-faq summary { cursor: pointer; font-weight: 600; color: var(--navy); }\n.kt149-faq details p { margin: 10px 0 0; }\n.kc-b2b-137 { display: flex;',
        "kleurentest: opmaak")

# 5b. Artikel online assessment: opvallende link naar de hub
eenmaal(P, 'const cut = body.indexOf("</h2>");',
        '// Patch 149: kannibalisatie "online assessment": het artikel verwijst bovenaan opvallend naar de hub.\n'
        'if (lang === "nl" && /^\\/kenniscentrum\\/wat-is-een-online-assessment\\/?$/.test("/" + (article.path || "").replace(/^\\/+/, ""))) {\n'
        '  body = body.replace(/<\\/p>/i, \'</p><p class="kl149" style="border:1px solid var(--line);border-radius:var(--radius);padding:14px 18px;font-weight:600"><strong>Voor werkgevers:</strong> <a href="/online-assessments/">bekijk onze online assessments voor selectie en ontwikkeling &rarr;</a></p>\');\n'
        '}\n'
        'const cut = body.indexOf("</h2>");',
        "artikel online assessment: link naar hub")

# 4. Ontwikkelassessment
A = "src/data/advies-detail.js"
eenmaal(A, 'metaTitle: "Ontwikkel-assessment met assessor en potentieel | hrmforce",',
        'metaTitle: "Ontwikkelassessment met assessor: potentieel in kaart | hrmforce",', "advies: metaTitle ontwikkelassessment")
eenmaal(A, 'title: "Ontwikkel-assessment met assessor (potentieelbeoordeling)",',
        'title: "Ontwikkelassessment met assessor (potentieelbeoordeling)",', "advies: H1 ontwikkelassessment")
K = "src/components/Kruislink142.astro"
eenmaal(K, '"/assessments/ontwikkelassessment/": "/advies/ontwikkel-assessment/",',
        '"/assessments/ontwikkelassessment/": "/advies/ontwikkel-assessment/",\n  // Patch 149: en het adviestraject terug naar de online hub.\n  "/advies/ontwikkel-assessment/": "/assessments/ontwikkelassessment/",',
        "kruislink: advies naar hub")
KC = pathlib.Path("src/data/kruislinks-content.js"); t = KC.read_text(encoding="utf-8")
KL = {
 "nl": ("Liever eerst online vragenlijsten, zonder assessor? Bekijk het online ontwikkelassessment met persoonlijkheid, drijfveren en 360 graden feedback.", "Bekijk het online ontwikkelassessment"),
 "en": ("Prefer online questionnaires first, without an assessor? See the online development assessment with personality, motivators and 360 feedback.", "See the online development assessment"),
 "de": ("Lieber zuerst Online-Fragebögen, ohne Assessor? Zum Online-Entwicklungs-Assessment mit Persönlichkeit, Motiven und 360-Grad-Feedback.", "Zum Online-Entwicklungs-Assessment"),
 "fr": ("Vous préférez d'abord des questionnaires en ligne, sans assesseur ? Découvrez l'assessment de développement en ligne : personnalité, motivations et feedback 360.", "Voir l'assessment de développement en ligne"),
 "es": ("¿Prefiere empezar con cuestionarios online, sin evaluador? Vea el assessment de desarrollo online con personalidad, motivaciones y feedback 360.", "Ver el assessment de desarrollo online"),
 "ro": ("Preferați mai întâi chestionare online, fără evaluator? Vedeți assessment-ul de dezvoltare online, cu personalitate, motivații și feedback 360.", "Vedeți assessment-ul de dezvoltare online"),
}
if '"/advies/ontwikkel-assessment/": { tekst' in t:
    print("  al aanwezig: kruislinkteksten")
else:
    for lang, (tekst, knop) in KL.items():
        anker = f"\n  {lang}: {{\n"
        if t.count(anker) != 1:
            print(f"STOP: taalblok {lang} {t.count(anker)}x in kruislinks-content.js"); sys.exit(1)
        t = t.replace(anker, anker + f'    "/advies/ontwikkel-assessment/": {{ tekst: {json.dumps(tekst, ensure_ascii=False)}, knop: {json.dumps(knop, ensure_ascii=False)} }},\n')
    KC.write_text(t, encoding="utf-8"); print("  aangepast: kruislinkteksten (6 talen)")

# 5a. Hub online assessments (NL)
eenmaal("src/data/online-assessments-content.js", 'title: "Online assessments | 242.000 afnames per jaar, 4,8 op Google"',
        'title: "Online assessments voor werkgevers | 4,8 op Google"', "hub online assessments: title NL")
PYIN

echo; echo "== Diff =="; git --no-pager diff --stat
if [ "$MODE" = "--proef" ]; then
  git --no-pager diff -U0 -- src | grep -E '^[-+][^-+]' | grep -v 'translations-content' | cut -c1-160 | head -70 || true
  echo "Proef klaar; worktree blijft staan in $WT."; exit 0
fi
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren..."; npm ci --no-audit --no-fund >/tmp/npm-149.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-149.log 2>&1 || { echo "Build mislukt, zie /tmp/build-149.log"; tail -30 /tmp/build-149.log; exit 1; }
echo "Build ok."
FOUT=0
chk() { if eval "$2"; then echo "  ok: $1"; else echo "  FOUT: $1"; FOUT=1; fi; }
chk "login weg op /demo/" "! grep -q 'class=\"login-btn' dist/demo/index.html"
chk "login weg op /werkgevers/" "! grep -q 'class=\"login-btn' dist/werkgevers/index.html"
chk "login nog op homepage" "grep -q 'login-btn' dist/index.html"
chk "contact NL 242.000" "grep -q '242.000 afnames per jaar' dist/contact/index.html"
chk "contact PL vertaald" "grep -q '242 000 ocen rocznie' dist/pl/contact/index.html"
chk "kleurentest title" "grep -q 'Kleurentest: gratis online, met uitleg per kleur' dist/gratis-kleurentest/index.html"
chk "kleurentest FAQPage" "grep -q 'FAQPage' dist/gratis-kleurentest/index.html"
chk "kleurentest In het kort" "grep -q 'kt149-kort' dist/gratis-kleurentest/index.html"
chk "advies title" "grep -q 'Ontwikkelassessment met assessor: potentieel in kaart' dist/advies/ontwikkel-assessment/index.html"
chk "advies link naar hub" "grep -q 'href=\"/assessments/ontwikkelassessment/\"' dist/advies/ontwikkel-assessment/index.html"
chk "advies DE niet in het Nederlands" "! grep -q 'Ontwikkelassessment met assessor' dist/de/advies/ontwikkel-assessment/index.html"
chk "hub title NL" "grep -q 'Online assessments voor werkgevers' dist/online-assessments/index.html"
chk "artikel link naar hub" "grep -q 'kl149' dist/kenniscentrum/wat-is-een-online-assessment/index.html"
N=$(grep -rl '10.000+ deelnemers' dist --include=*.html | wc -l || true); echo "  pagina's met nog '10.000+ deelnemers': $N"
[ "$FOUT" = "0" ] || { echo "STOP: controle mislukt, niets gepusht. Worktree blijft staan in $WT."; exit 1; }
if [ "$MODE" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A src
git commit -q -m "Week 51: login verborgen op demo en werkgevers; 242.000 afnames per jaar; kleurentest vernieuwd met FAQ; kannibalisatie ontwikkelassessment en online assessments (patch 149)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 15 tot 30 min) controleert Claude de live pagina's."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
