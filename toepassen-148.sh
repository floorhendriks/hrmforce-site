#!/usr/bin/env bash
# toepassen-148.sh  (hrmforce-site, 14 december 2026, akkoord Floor in de chat)
#  1. Henry-teaser op mobiel (max. 768 px) pas na 50% scrollen of na 25 seconden.
#     Reden: op /werkgevers/ mobiel lag de teaser over de hoofdknop (Clarity: kruisje meest aangetikt).
#     Desktop blijft ongewijzigd (8 s).
#  2. Google-score '4,9' wordt '4,8' in alle talen (Google toont 4,8 uit 17 reviews).
# Gebruik: bash toepassen-148.sh --proef   (alleen wijzigen en diff tonen, niets bouwen of pushen)
#          bash toepassen-148.sh --ja      (wijzigen, bouwen, controleren en pushen)
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-148
BR=patch-148
MODE="${1:-}"
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -q "(patch 148)"; then echo "STOP: patch 148 staat al op main"; exit 1; fi
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PYIN'
import pathlib, re, sys

# 1. Henry-teaser mobiel
H = pathlib.Path("public/henry-widget.js"); t = H.read_text(encoding="utf-8")
oud = "  function boot() { setTimeout(start, SHOW_AFTER); }"
nieuw = '''  function boot() {
    // Patch 148 (akkoord Floor 14 dec): op mobiel de teaser pas na 50% scrollen of 25 seconden,
    // zodat hij de hoofdknop niet afdekt. Desktop blijft na SHOW_AFTER.
    var mob148 = window.matchMedia && window.matchMedia("(max-width: 768px)").matches;
    if (!mob148) { setTimeout(start, SHOW_AFTER); return; }
    var klaar148 = false;
    var sc148 = function () {
      var h = document.documentElement;
      if ((window.scrollY + window.innerHeight) >= 0.5 * h.scrollHeight) go148();
    };
    var go148 = function () {
      if (klaar148) return;
      klaar148 = true;
      window.removeEventListener("scroll", sc148);
      start();
    };
    setTimeout(go148, 25000);
    window.addEventListener("scroll", sc148, { passive: true });
  }'''
if "Patch 148" in t:
    print("  al aanwezig: henry-teaser mobiel")
else:
    n = t.count(oud)
    if n != 1:
        print(f"STOP: anker boot() {n}x gevonden"); sys.exit(1)
    H.write_text(t.replace(oud, nieuw), encoding="utf-8"); print("  aangepast: henry-teaser mobiel")

# 2. Google-score 4,9 -> 4,8
bestanden = [p for p in pathlib.Path("src").rglob("*") if p.is_file() and p.suffix in (".js", ".astro", ".ts", ".json", ".mjs") and "oefenbank" not in p.parts]
pat_google = re.compile(r'(?<![\d.,])4([.,])9(?=(?:/5)?[^"\n]{0,25}Google)')
pat_keys = re.compile(r'((?:score|ratingValue)"?\s*:\s*"?)4([.,])9')
pat_big = re.compile(r'((?:big|b)\s*:\s*")4([.,])9(/5")')
pat_stat = re.compile(r'(b\s*:\s*")4([.,])9(",\s*label:\s*"[^"]*Google)')
pat_extra = re.compile(r'(?<![\d.,-])4([.,])9(?=/5|\s*(?:stars|sterren|Sterne|étoiles|estrellas|stele|stelle|estrelas|gwiazdk|hvězd|csillag|αστέρ|звезд|yıldız|zvezd|zvjezd|tähte|tähteä|stjern|stjärn|žvaigžd|zvaigzn))')
totaal = 0
for p in bestanden:
    t = p.read_text(encoding="utf-8")
    t2, a = pat_google.subn(r'4\g<1>8', t)
    t2, b = pat_keys.subn(r'\g<1>4\g<2>8', t2)
    t2, c = pat_big.subn(r'\g<1>4\g<2>8\g<3>', t2)
    t2, d = pat_extra.subn(r'4\g<1>8', t2)
    c += d
    t2, e = pat_stat.subn(r'\g<1>4\g<2>8\g<3>', t2)
    c += e
    if p.name == "homepage-content.js":
        t2, g = re.subn(r'(\bb\s*:\s*")4([.,])9(")', r'\g<1>4\g<2>8\g<3>', t2)
        c += g
    if "translations-content" in p.parts:
        regels = t2.split("\n"); f = 0
        for i, r in enumerate(regels):
            if ("4,8" in r or "4.8" in r) and re.search(r'(?<![\d.,-])4[.,]9', r):
                regels[i] = re.sub(r'(?<![\d.,-])4([.,])9', r'4\g<1>8', r); f += 1
        t2 = "\n".join(regels); c += f
    if a + b + c:
        p.write_text(t2, encoding="utf-8"); totaal += a + b + c
        print(f"  {p}: {a + b + c} vervangen")
print(f"  totaal Google-score vervangen: {totaal}")
if totaal == 0:
    print("STOP: geen 4,9 gevonden"); sys.exit(1)
# controle: nog 4,9 in de buurt van Google/score/rating?
rest = 0
for p in bestanden:
    for i, regel in enumerate(p.read_text(encoding="utf-8").splitlines(), 1):
        for m in re.finditer(r'4[.,]9', regel):
            omg = regel[max(0, m.start() - 60): m.end() + 60]
            if re.search(r'Google|google|rating|score|/5|stars|sterren|reviews', omg):
                rest += 1; print(f"  LET OP rest {p}:{i}: ...{omg}...")
print(f"  resterende verdachte 4,9: {rest}")
PYIN

echo; echo "== Diff =="; git --no-pager diff --stat
node -e "new Function(require('fs').readFileSync('public/henry-widget.js','utf8'))" && echo "  henry-widget.js syntax ok" || { echo "  henry-widget.js syntaxfout"; exit 1; }
if [ "$MODE" = "--proef" ]; then
  git --no-pager diff -U0 -- src | grep -E '^[-+][^-+]' | cut -c1-160 | head -80 || true
  echo "Proef klaar; worktree blijft staan in $WT."; exit 0
fi
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren..."; npm ci --no-audit --no-fund >/tmp/npm-148.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-148.log 2>&1 || { echo "Build mislukt, zie /tmp/build-148.log"; tail -30 /tmp/build-148.log; exit 1; }
echo "Build ok."
grep -q 'Patch 148' dist/henry-widget.js && echo "  henry: teaser mobiel ok" || { echo "  henry: wijziging ontbreekt"; exit 1; }
grep -q '4,8' dist/index.html && echo "  homepage: 4,8 aanwezig" || { echo "  homepage: 4,8 ontbreekt"; exit 1; }
N=$(grep -rlE '4[,.]9(/5)?[^<"]{0,25}Google' dist --include=*.html | wc -l || true)
echo "  pagina's met nog '4,9 ... Google': $N"
[ "$N" = "0" ] || { grep -rhoE '.{0,40}4[,.]9(/5)?[^<"]{0,25}Google' dist --include=*.html | sort | uniq -c | head -10; echo "STOP"; exit 1; }
if [ "$MODE" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A src public
git commit -q -m "Week 51: Henry-teaser op mobiel na 50% scrollen of 25 s; Google-score 4,8 in alle talen (patch 148)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 15 tot 30 min) controleert Claude de live pagina's."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
