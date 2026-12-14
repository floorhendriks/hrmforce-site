#!/usr/bin/env bash
# toepassen-112.sh  (hrmforce-site, 9 november 2026)
# Restpunten uit het marketingdashboard van week 45 (na patch 110 en 111).
#
# Wat dit script doet:
#  1. /voorbereiding/ (Voorbereiding.astro): de tussenkoppen "Oefenen wordt aangeraden",
#     "De cognitieve capaciteitentest" en "De persoonlijkheidsvragenlijst" worden een link
#     naar /oefen-assessment-maken/ (werden in Clarity aangeklikt terwijl ze niet klikbaar waren).
#     Alleen in het Nederlands; de tekst in de data blijft ongewijzigd.
#  2. /en/assessments/typology/: title en meta zakelijker. Het script zoekt de losse
#     tekstdelen in de hele repo (zonder node_modules/dist). Niet gevonden: overgeslagen
#     (niet fataal), en het script toont waar "colour type" wel staat.
#
# Werkwijze (zoals 109 en 110): eigen git worktree op origin/main, niets in
# /workspaces/hrmforce-site aanraken. Het script stopt bij elke afwijking.
# Gebruik:  bash toepassen-112.sh          (toont de diff en vraagt om bevestiging, antwoord j)
#           bash toepassen-112.sh --ja     (zonder vraag pushen)
set -euo pipefail

REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-112
BR=patch-112

cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PY'
import re, sys, pathlib, subprocess
fail = []
def patch(path, pattern, repl, label, flags=re.S):
    p = pathlib.Path(path); t = p.read_text(encoding="utf-8")
    if label in t:
        print(f"  al aanwezig: {path} [{label}]"); return
    n = len(re.findall(pattern, t, flags))
    if n != 1:
        fail.append(f"{path}: patroon voor [{label}] {n} keer gevonden (verwacht 1)"); return
    t2 = re.sub(pattern, lambda m: repl.replace('\\1', m.group(1)) if m.groups() else repl, t, count=1, flags=flags)
    p.write_text(t2, encoding="utf-8"); print(f"  aangepast: {path} [{label}]")

def add_style(path, marker, css):
    p = pathlib.Path(path); t = p.read_text(encoding="utf-8")
    if marker in t: return
    p.write_text(t + f"\n<style>\n/* {marker} */\n{css}\n</style>\n", encoding="utf-8")

# 1. Voorbereiding: tussenkoppen klikbaar naar het oefen-assessment (nl)
V = "src/components/Voorbereiding.astro"
patch(V,
  r'(const demoHref = demoPath\(lang\);)',
  r'''\1
// B2B-112: tussenkoppen over online assessments klikbaar naar het oefen-assessment (alleen nl)
const B2B112_KOPPEN = ["Oefenen wordt aangeraden", "De cognitieve capaciteitentest", "De persoonlijkheidsvragenlijst"];
const b2b112Body = lang === "nl"
  ? B2B112_KOPPEN.reduce((h, k) => h.replace(new RegExp("(<h3[^>]*>)\\s*" + k + "\\s*(</h3>)"), "$1<a href=\"/oefen-assessment-maken/\" class=\"prep-kop-link\">" + k + "</a>$2"), t.body || "")
  : t.body;''',
  "B2B-112: tussenkoppen")
patch(V,
  r'set:html=\{sanitizeBodyLinks\(t\.body, lang, validPaths\)\}',
  r'set:html={sanitizeBodyLinks(b2b112Body, lang, validPaths)}',
  "sanitizeBodyLinks(b2b112Body")
add_style(V, "B2B-112 voorbereiding koppen",
  ":global(.prep-kop-link){color:inherit;text-decoration:none;border-bottom:2px solid currentColor}\n"
  ":global(.prep-kop-link:hover){opacity:.8}")

# 2. EN typology: losse tekstdelen zoeken in de hele repo (niet fataal)
DELEN = [
  ("Discover your colour type in minutes", "Jung colour types for selection and teams"),
  ("discover your behavioural style in about 10 minutes using four colour types", "map behavioural styles with four colour types in about 10 minutes, for selection, team development and coaching"),
]
skip = {"node_modules", "dist", ".git", ".astro"}
bestanden = [p for p in pathlib.Path(".").rglob("*") if p.is_file() and not (set(p.parts) & skip)
             and p.suffix in (".js",".mjs",".ts",".json",".astro",".md",".mdx",".yaml",".yml",".html")]
for oud, nieuw in DELEN:
    hits = [(p, p.read_text(encoding="utf-8", errors="ignore").count(oud)) for p in bestanden]
    hits = [(p, n) for p, n in hits if n]
    if len(hits) == 1 and hits[0][1] == 1:
        p = hits[0][0]; p.write_text(p.read_text(encoding="utf-8").replace(oud, nieuw), encoding="utf-8")
        print(f"  aangepast: {p} [typology: {oud[:30]}...]")
    elif any(nieuw in p.read_text(encoding="utf-8", errors="ignore") for p in bestanden):
        print(f"  al aanwezig: typology [{nieuw[:30]}...]")
    else:
        print(f"  overgeslagen: typology [{oud[:30]}...] in {len(hits)} bestanden ({sum(n for _,n in hits)} keer)")
        r = subprocess.run(["grep","-rIl","--exclude-dir=node_modules","--exclude-dir=dist","--exclude-dir=.git","-i","colour type","."],capture_output=True,text=True)
        print("    'colour type' staat in: " + (", ".join(r.stdout.split()[:8]) or "geen bestanden"))

if fail:
    print("\nSTOP, niet alles paste:"); [print("  " + f) for f in fail]; sys.exit(1)
PY

echo; echo "== Diff =="; git --no-pager diff --stat; git --no-pager diff | head -120

echo; echo "== Build =="
if [ ! -d node_modules ]; then ln -s "$REPO/node_modules" node_modules 2>/dev/null || npm ci --silent; fi
npm run build --silent > /tmp/build-112.log 2>&1 || { echo "Build mislukt, zie /tmp/build-112.log"; tail -30 /tmp/build-112.log; exit 1; }
echo "Build ok."

echo; echo "== Controle in dist =="
n=$(grep -o 'class="prep-kop-link"' dist/voorbereiding/index.html | wc -l)
[ "$n" -ge 1 ] && echo "  $n tussenkoppen klikbaar op /voorbereiding/" || { echo "  tussenkoppen NIET klikbaar op /voorbereiding/"; exit 1; }
grep -q 'b2b-hero-strip' dist/voorbereiding/index.html && echo "  demobalk (110) staat er nog" || { echo "  demobalk (110) verdwenen"; exit 1; }
grep -q "Jung colour types for selection" dist/en/assessments/typology/index.html 2>/dev/null && echo "  EN typology title aangepast" || echo "  EN typology title ongewijzigd (zie hierboven)"

if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A
git commit -q -m "Voorbereiding: tussenkoppen klikbaar naar oefen-assessment, EN typology title (patch 112)"
git push origin "$BR:main"
echo; echo "Gepusht naar main. Controleer na de deploy:"
echo "  1. hrmforce.com/voorbereiding/: de koppen 'Oefenen wordt aangeraden', 'De cognitieve capaciteitentest' en 'De persoonlijkheidsvragenlijst' zijn klikbaar."
echo "  2. hrmforce.com/en/assessments/typology/: title in het browsertabblad."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
