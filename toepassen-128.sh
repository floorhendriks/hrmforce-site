#!/usr/bin/env bash
# Patch 128 voor hrmforce-site: bestelling vanuit het buitenland altijd 0% btw (27-11-2026).
#
#   bash toepassen-128.sh
#
#  Aanleiding: bestelling 38560b2e van Escape Erlebnis GmbH (Berlijn) kreeg 21%
#  btw, omdat er geen btw-nummer was ingevuld.
#
#  1. Shop rekent voortaan alleen voor Nederland 21% btw. Een ander EU-land is
#     altijd 0% (btw verlegd), ook zonder btw-nummer. Buiten de EU is altijd 0%.
#  2. De afrekenpagina toont in het overzicht hetzelfde bedrag als de server.
#  3. De factuur noemt het btw-nummer van de afnemer alleen als het is ingevuld.
#  4. Legt dit vast op main en pusht. Cloudflare bouwt daarna de live site.
set -euo pipefail
cd "$(dirname "$0")"
[ -f functions/_middleware.js ] || { echo "Draai dit vanuit de hoofdmap van hrmforce-site."; exit 1; }
git fetch -q origin
git checkout -q main
git pull -q --ff-only
python3 - <<'PY'
import pathlib

def vervang(pad, paren):
    p = pathlib.Path(pad); s = p.read_text(encoding="utf-8")
    for oud, nieuw in paren:
        assert s.count(oud) == 1, (pad, oud[:60], s.count(oud))
        s = s.replace(oud, nieuw)
    p.write_text(s, encoding="utf-8")

# 1. Server: buiten Nederland altijd 0% btw.
vervang("functions/_lib/vat.js", [
    ("// - EU-bedrijf met geldig btw-nummer: 0% (btw verlegd / reverse charge).\n"
     "// - EU zonder btw-nummer: 21% NL-btw (veilige default; adviseer btw-nummer).\n"
     "// - Buiten de EU: 0% (buiten scope / export).\n",
     "// - Ander EU-land: altijd 0% (btw verlegd / reverse charge), ook zonder btw-nummer.\n"
     "// - Buiten de EU: altijd 0% (buiten scope / export).\n"
     "// Besluit Floor 27-11-2026: een bestelling vanuit het buitenland is altijd 0% btw.\n"),
    ("  if (EU.indexOf(country) > -1) {\n"
     "    if (vatNumberLooksValid(vat)) return { rate: 0, mode: \"reverse\" };\n"
     "    return { rate: NL_RATE, mode: \"nl_default\" };\n"
     "  }\n"
     "  if (country === \"XX\" || country === \"\") return { rate: 0, mode: \"export\" };\n"
     "  return { rate: NL_RATE, mode: \"nl\" }; // onbekend land: veilige default\n",
     "  if (EU.indexOf(country) > -1) return { rate: 0, mode: \"reverse\" };\n"
     "  return { rate: 0, mode: \"export\" };\n"),
])

# 2. Factuur: btw-nummer alleen noemen als het is ingevuld.
vervang("functions/_lib/invoice.js", [
    ("notes.push(\"Btw verlegd naar de afnemer (art. 196 EU-btw-richtlijn). Btw-nummer afnemer: \" + (b.vat || \"-\") + \".\");",
     "notes.push(\"Btw verlegd naar de afnemer (art. 196 EU-btw-richtlijn).\" + (b.vat ? \" Btw-nummer afnemer: \" + b.vat + \".\" : \"\"));"),
])

# 3. Afrekenpagina: het overzicht rekent hetzelfde als de server.
vervang("src/components/Checkout.astro", [
    ("      else if (euCodes.indexOf(country) > -1) {\n"
     "        if (vatValidish(vat, country)) { rate = 0; mode = \"reverse\"; label = C.sumVatReverse; }\n"
     "        else { rate = 0.21; mode = \"nl_default\"; label = C.sumVat + \" (21%)\"; }\n"
     "      } else if (country === \"XX\") { rate = 0; mode = \"export\"; label = C.sumVatExport; }\n"
     "      else { rate = 0.21; mode = \"nl\"; label = C.sumVat + \" (21%)\"; }\n",
     "      else if (euCodes.indexOf(country) > -1) { rate = 0; mode = \"reverse\"; label = C.sumVatReverse; }\n"
     "      else { rate = 0; mode = \"export\"; label = C.sumVatExport; }\n"),
])

print("btw-regels aangepast")
PY
git add -A src functions
git commit -q -F - <<'MSGEOF'
Shop: bestelling vanuit het buitenland altijd 0% btw

Alleen Nederland krijgt 21% btw. Een ander EU-land is 0% (btw verlegd), ook
zonder btw-nummer. Buiten de EU is 0%.

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_0183TmwVtcShoCGyGxGGeeHp
MSGEOF
git push -q origin main
echo
echo "Klaar. Patch 128 staat op main. Cloudflare bouwt nu de live site (ruim tien minuten)."
