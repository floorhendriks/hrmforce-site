#!/usr/bin/env bash
# Patch 135 voor hrmforce-site: footerlinks ook klikbaar in talen met een ander scheidingsteken (02-12-2026).
#
#   bash toepassen-135.sh
#
#  Patch 134 splitste "Privacy Statement - Algemene voorwaarden" op een gewoon
#  streepje. Een deel van de vertalingen (o.a. Hongaars, Pools) gebruikt een
#  ander streepje, waardoor de tekst daar niet klikbaar werd. Dit splitst op elk
#  streepje. Legt het vast op main en pusht.
set -euo pipefail
cd "$(dirname "$0")"
[ -f functions/_middleware.js ] || { echo "Draai dit vanuit de hoofdmap van hrmforce-site."; exit 1; }
git fetch -q origin
git checkout -q main
git pull -q --ff-only
python3 - <<'PY'
import pathlib
p = pathlib.Path("src/components/Footer.astro"); s = p.read_text(encoding="utf-8")
oud = 'const _juridisch = String(t("footer.rights")).split(" - ");'
nieuw = 'const _juridisch = String(t("footer.rights")).split(/\\s+[-\\u2010-\\u2015|\\u00b7\\/]\\s+/);'
assert s.count(oud) == 1, s.count(oud)
p.write_text(s.replace(oud, nieuw), encoding="utf-8")
print("footer aangepast")
PY
git add -A src
git commit -q -F - <<'MSGEOF'
Footer: juridische links klikbaar in elke taal (patch 135)

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_0183TmwVepyBADXh3k9k5SN4
MSGEOF
git push -q origin main
echo
echo "Klaar. Patch 135 staat op main. Cloudflare bouwt nu de live site (ruim tien minuten)."
