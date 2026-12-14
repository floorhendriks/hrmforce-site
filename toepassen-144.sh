#!/usr/bin/env bash
# toepassen-144.sh  (hrmforce-site, 9 december 2026)
# Akkoord Floor 9 dec: kortere SEO-titels voor de twee nieuwe kenniscentrumartikelen.
#  De site kapt lange titels af op 60 tekens ("De AI Act is uitgesteld: wat moet je nu
#  doen als je AI"). Deze patch zet per artikel en per taal (nl, en, de, fr, es, ro) een
#  eigen <title> en meta description in src/data/eigen-artikelen.js. Titel (h1), tekst en
#  datum blijven uit Sanity komen.
#  Artikelen: /kenniscentrum/ai-act-uitstel-werving-selectie/ en
#  /kenniscentrum/leiderschapspotentieel-meten/ plus de vertalingen onder /<taal>/kenniscentrum/.
#  Veiligheid: staat een pad niet in Sanity, dan stopt het script (anders zou er een lege
#  pagina worden gebouwd).
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-144
BR=patch-144
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -q "(patch 144)"; then echo "STOP: patch 144 staat al op main"; exit 1; fi
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"
python3 - <<'PYIN'
import json, pathlib, sys, urllib.parse, urllib.request

AI = "ai-act-uitstel-werving-selectie"
LP = "leiderschapspotentieel-meten"
SEO = [
  (f"/kenniscentrum/{AI}/", "AI Act uitgesteld: wat moet je nu doen bij werving? | hrmforce",
   "De AI Act-regels voor AI in werving gelden pas vanaf 2 december 2027. Wat moet je als werkgever nu al regelen? Een checklist voor HR en recruiters."),
  (f"/en/kenniscentrum/{AI}/", "AI Act delayed: what to do now in recruitment? | hrmforce",
   "The AI Act rules for AI in recruitment only apply from 2 December 2027. What should employers arrange now? A checklist for HR and recruiters."),
  (f"/de/kenniscentrum/{AI}/", "AI Act verschoben: Was tun im Recruiting? | hrmforce",
   "Die AI-Act-Regeln für KI im Recruiting gelten erst ab dem 2. Dezember 2027. Was sollten Arbeitgeber jetzt schon regeln? Eine Checkliste für HR."),
  (f"/fr/kenniscentrum/{AI}/", "AI Act reporté : que faire dans le recrutement ? | hrmforce",
   "Les règles de l'AI Act pour l'IA dans le recrutement ne s'appliquent qu'à partir du 2 décembre 2027. Que régler dès maintenant ? Une checklist RH."),
  (f"/es/kenniscentrum/{AI}/", "AI Act aplazado: ¿qué hacer ahora en la selección? | hrmforce",
   "Las normas del AI Act para la IA en la selección se aplican desde el 2 de diciembre de 2027. ¿Qué debe resolver ya? Una lista para RR. HH."),
  (f"/ro/kenniscentrum/{AI}/", "AI Act amânat: ce faceți acum în recrutare? | hrmforce",
   "Regulile AI Act pentru IA în recrutare se aplică abia din 2 decembrie 2027. Ce trebuie să pregătiți de acum? O listă de verificare pentru HR."),
  (f"/kenniscentrum/{LP}/", "Leiderschapspotentieel meten: persoonlijkheid of 360? | hrmforce",
   "Wil je weten wie een goede leidinggevende wordt? Lees wanneer je een persoonlijkheidstest kiest, wanneer een 360 feedback en wanneer je ze combineert."),
  (f"/en/kenniscentrum/{LP}/", "Measuring leadership potential: personality or 360? | hrmforce",
   "Want to know who will make a good manager? Read when to choose a personality test, when 360-degree feedback and when to use both."),
  (f"/de/kenniscentrum/{LP}/", "Führungspotenzial messen: Persönlichkeit oder 360? | hrmforce",
   "Wer wird eine gute Führungskraft? Lesen Sie, wann ein Persönlichkeitstest passt, wann ein 360-Grad-Feedback und wann beides zusammen."),
  (f"/fr/kenniscentrum/{LP}/", "Potentiel de leadership : personnalité ou 360 ? | hrmforce",
   "Qui fera un bon manager ? Découvrez quand choisir un test de personnalité, quand un feedback à 360 degrés et quand utiliser les deux."),
  (f"/es/kenniscentrum/{LP}/", "Potencial de liderazgo: ¿personalidad o 360? | hrmforce",
   "¿Quién será un buen responsable de equipo? Lea cuándo elegir un test de personalidad, cuándo un feedback de 360 grados y cuándo ambos."),
  (f"/ro/kenniscentrum/{LP}/", "Potențial de leadership: personalitate sau 360? | hrmforce",
   "Cine va fi un bun manager? Aflați când alegeți un test de personalitate, când un feedback la 360 de grade și când le folosiți pe amândouă."),
]
for pad, titel, oms in SEO:
    if len(oms) > 155: print(f"STOP: omschrijving te lang ({len(oms)}) voor {pad}"); sys.exit(1)

# Staan alle paden in Sanity (met tekst)? Anders zou de site een lege pagina bouwen.
q = '*[_type == "article" && defined(body) && path in $p].path'
url = ("https://hqo56w28.api.sanity.io/v2024-01-01/data/query/production?query=" + urllib.parse.quote(q)
       + "&%24p=" + urllib.parse.quote(json.dumps([s[0] for s in SEO])))
with urllib.request.urlopen(url, timeout=30) as r:
    aanwezig = set(json.load(r)["result"])
mist = [s[0] for s in SEO if s[0] not in aanwezig]
if mist:
    print("STOP: deze paden staan (nog) niet in Sanity:"); [print("  " + m) for m in mist]; sys.exit(1)
print(f"  Sanity: alle {len(SEO)} paden aanwezig")

P = "src/data/eigen-artikelen.js"
p = pathlib.Path(P); t = p.read_text(encoding="utf-8")
if "Patch 144" in t:
    print("  al aanwezig:", P)
else:
    anker = "\n];\n\nconst _norm = "
    if t.count(anker) != 1: print("STOP: anker einde EIGEN_ARTIKELEN", t.count(anker), "x"); sys.exit(1)
    j = lambda s: json.dumps(s, ensure_ascii=False)
    blok = "\n  // Patch 144 (9 dec 2026, akkoord Floor): eigen <title> en meta description voor de\n  // artikelen over de AI Act en over leiderschapspotentieel, in de zes brontalen.\n  // Titel (h1), tekst en datum blijven uit Sanity komen."
    for pad, titel, oms in SEO:
        blok += "\n  {\n    path: " + j(pad) + ",\n    seoTitle: " + j(titel) + ",\n    description: " + j(oms) + ",\n  },"
    t = t.replace(anker, blok + anker)
    p.write_text(t, encoding="utf-8"); print("  aangepast:", P)
PYIN
node --input-type=module -e 'import("./src/data/eigen-artikelen.js").then((m) => { const n = m.EIGEN_ARTIKELEN.filter((a) => /ai-act-uitstel|leiderschapspotentieel/.test(a.path)).length; if (n !== 12) { console.log("STOP: verwacht 12 nieuwe ingangen, gevonden " + n); process.exit(1); } console.log("  eigen-artikelen.js leest goed in (12 nieuwe ingangen)"); })'
echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-144.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-144.log 2>&1 || { echo "Build mislukt, zie /tmp/build-144.log"; tail -30 /tmp/build-144.log; exit 1; }
echo "Build ok."
ok() { grep -qF "$2" "$1" && echo "  ok: $3" || { echo "  FOUT: $3 ($1)"; exit 1; }; }
A=ai-act-uitstel-werving-selectie; L=leiderschapspotentieel-meten
ok dist/kenniscentrum/$A/index.html '<title>AI Act uitgesteld: wat moet je nu doen bij werving? | hrmforce</title>' "title NL AI Act"
ok dist/kenniscentrum/$A/index.html 'Een checklist voor HR en recruiters.' "meta NL AI Act"
ok dist/kenniscentrum/$A/index.html 'De AI Act is uitgesteld: wat moet je nu doen als je AI gebruikt bij werving?' "h1 NL AI Act ongewijzigd"
ok dist/kenniscentrum/$L/index.html '<title>Leiderschapspotentieel meten: persoonlijkheid of 360? | hrmforce</title>' "title NL leiderschap"
ok dist/en/kenniscentrum/$A/index.html '<title>AI Act delayed: what to do now in recruitment? | hrmforce</title>' "title EN AI Act"
ok dist/en/kenniscentrum/$L/index.html '<title>Measuring leadership potential: personality or 360? | hrmforce</title>' "title EN leiderschap"
ok dist/de/kenniscentrum/$A/index.html '<title>AI Act verschoben: Was tun im Recruiting? | hrmforce</title>' "title DE AI Act"
ok dist/de/kenniscentrum/$L/index.html 'nlichkeit oder 360? | hrmforce</title>' "title DE leiderschap"
ok dist/fr/kenniscentrum/$A/index.html 'que faire dans le recrutement ? | hrmforce</title>' "title FR AI Act"
ok dist/fr/kenniscentrum/$L/index.html ' ou 360 ? | hrmforce</title>' "title FR leiderschap"
ok dist/es/kenniscentrum/$A/index.html 'hacer ahora en la selecci' "title ES AI Act"
ok dist/es/kenniscentrum/$L/index.html 'personalidad o 360? | hrmforce</title>' "title ES leiderschap"
ok dist/ro/kenniscentrum/$A/index.html 'acum în recrutare? | hrmforce</title>' "title RO AI Act"
ok dist/ro/kenniscentrum/$L/index.html 'personalitate sau 360? | hrmforce</title>' "title RO leiderschap"
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add src/data/eigen-artikelen.js
git commit -q -m "Week 50: eigen title en meta description voor de artikelen over de AI Act en leiderschapspotentieel, zes talen (patch 144)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy controleert Claude de titels in nl, en en de."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
