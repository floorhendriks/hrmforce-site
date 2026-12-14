#!/usr/bin/env bash
# toepassen-147.sh  (hrmforce-site, 14 december 2026, wekelijkse marketingupdate week 50)
# Expertreview: de 18 branchepagina's onder /sectoren/ hebben elk een FAQ-blok, maar geen
# FAQPage-opmaak (live gecontroleerd 14 dec: alleen BreadcrumbList, Organization, WebSite).
# Deze patch voegt FAQPage-JSON-LD toe aan beide sjablonen (NL en [lang]), dus in alle
# talen tegelijk, op basis van dezelfde vragen en antwoorden die al op de pagina staan.
# Geen wijziging aan title, meta description of zichtbare tekst (rustregel SEO-kader niet geraakt).
# Branchepagina's staan niet in het wijzigingslog en zitten dus niet in een rustperiode.
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-147
BR=patch-147
cd "$REPO"
git fetch origin main --quiet
if git log origin/main --oneline | grep -q "(patch 147)"; then echo "STOP: patch 147 staat al op main"; exit 1; fi
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PYIN'
import pathlib, sys

def vervang(pad, oud, nieuw, label):
    p = pathlib.Path(pad); t = p.read_text(encoding="utf-8")
    if "faqLd147" in t:
        print(f"  al aanwezig: {label}"); return
    n = t.count(oud)
    if n != 1:
        print(f"STOP: ankerpunt '{label}' in {pad} {n}x gevonden (verwacht 1)"); sys.exit(1)
    p.write_text(t.replace(oud, nieuw, 1), encoding="utf-8"); print(f"  aangepast: {label}")

LD = '''const paginaOmschrijving = kortZin(s.metaDescription || "", 155);
// Patch 147: FAQPage-opmaak op basis van de FAQ die al op de pagina staat.
const faqLd147 = (s.faq || []).length
  ? JSON.stringify({
      "@context": "https://schema.org",
      "@type": "FAQPage",
      mainEntity: s.faq.map((f) => ({
        "@type": "Question",
        name: f.q,
        acceptedAnswer: { "@type": "Answer", text: f.a },
      })),
    }).replace(/</g, "\\\\u003c")
  : "";'''

for pad in ["src/pages/sectoren/[sector].astro", "src/pages/[lang]/sectoren/[sector].astro"]:
    vervang(pad, 'const paginaOmschrijving = kortZin(s.metaDescription || "", 155);', LD, f"faq-ld const {pad}")
    p = pathlib.Path(pad); t = p.read_text(encoding="utf-8")
    oud = '<div class="crumb">'
    nieuw = '{faqLd147 && <script type="application/ld+json" is:inline set:html={faqLd147}></script>}\n<div class="crumb">'
    if 'set:html={faqLd147}' in t:
        print(f"  al aanwezig: faq-ld script {pad}")
    else:
        n = t.count(oud)
        if n != 1:
            print(f"STOP: ankerpunt crumb in {pad} {n}x gevonden (verwacht 1)"); sys.exit(1)
        p.write_text(t.replace(oud, nieuw, 1), encoding="utf-8"); print(f"  aangepast: faq-ld script {pad}")
PYIN

echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-147.log 2>&1; }; fi
echo; echo "== Build (duurt ca. 10 minuten) =="
npm run build --silent > /tmp/build-147.log 2>&1 || { echo "Build mislukt, zie /tmp/build-147.log"; tail -30 /tmp/build-147.log; exit 1; }
echo "Build ok."

python3 - <<'PYCHK'
import json, re, pathlib, sys
fout = 0; ok = 0
paden = sorted(pathlib.Path("dist").glob("sectoren/*/index.html")) + sorted(pathlib.Path("dist").glob("*/sectoren/*/index.html"))
for p in paden:
    h = p.read_text(encoding="utf-8")
    blokken = re.findall(r'<script type="application/ld\+json"[^>]*>(.*?)</script>', h, re.S)
    faq = [b for b in blokken if '"FAQPage"' in b]
    if not faq:
        continue
    try:
        j = json.loads(faq[0]); assert j["@type"] == "FAQPage" and len(j["mainEntity"]) >= 1
        ok += 1
    except Exception as e:
        fout += 1; print("  ongeldig:", p, e)
print(f"  FAQPage geldig op {ok} branchepagina's, {fout} fouten")
nl = pathlib.Path("dist/sectoren/zorg/index.html").read_text(encoding="utf-8")
en = pathlib.Path("dist/en/sectoren/zorg/index.html").read_text(encoding="utf-8")
if '"FAQPage"' not in nl or '"FAQPage"' not in en:
    print("  STOP: FAQPage ontbreekt op /sectoren/zorg/ of /en/sectoren/zorg/"); sys.exit(1)
if fout or ok < 18:
    print("  STOP: te weinig of ongeldige FAQPage-blokken"); sys.exit(1)
print("  controle ok (nl en en zorg)")
PYCHK

if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add -A src
git commit -q -m "Week 51: FAQPage-opmaak op alle branchepagina's (sectoren), alle talen (patch 147)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 15 tot 30 min) controleert Claude de live pagina's."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
