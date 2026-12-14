#!/usr/bin/env bash
# Patch 127b voor hrmforce-site: laatste herstellingen en alles live (25-11-2026).
#
#   bash toepassen-127b.sh
#
#  1. Herstelt drie plekken in de vertaling: in het Italiaans en Fins zat
#     hrmforce vast aan het volgende werkwoord, in het Portugees stond
#     "e-{mail}" in plaats van het e-mailadres.
#  2. Legt dit vast op talen-paginas (waar 126 en 127 al op staan), voegt die
#     branch samen met main en pusht. Cloudflare bouwt daarna de live site.
set -euo pipefail
cd "$(dirname "$0")"
[ -f functions/_middleware.js ] || { echo "Draai dit vanuit de hoofdmap van hrmforce-site."; exit 1; }
git fetch -q origin
git checkout -q -B talen-paginas origin/talen-paginas
python3 - <<'PY'
import pathlib
d = pathlib.Path("src/data/translations-content")
fix = {
  "it": [("hrmforcefornisce", "hrmforce fornisce")],
  "fi": [("hrmforcetoimittaa", "hrmforce toimittaa")],
  "pt": [("através do endereço de e-{mail} ou do número de telefone {tel}", "através de {mail} ou do telefone {tel}")],
}
for t, paren in fix.items():
    p = d / f"{t}.json"; s = p.read_text(encoding="utf-8")
    for oud, nieuw in paren:
        assert oud in s, (t, oud)
        s = s.replace(oud, nieuw)
    p.write_text(s, encoding="utf-8")
print("vertaling hersteld")
PY
node scripts/genereer-mailteksten.mjs
git add -A src functions
git commit -q -F - <<'MSGEOF'
Vertaling pagina's nagekeken: Italiaans, Fins en Portugees hersteld

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_0183TmwWCZT5qLuGrFa1qpEY
MSGEOF
git push -q origin talen-paginas
git checkout -q main
git pull -q --ff-only
git merge -q --no-edit talen-paginas
git push -q origin main
echo
echo "Klaar. Patch 126 en 127 staan op main. Cloudflare bouwt nu de live site (ruim tien minuten)."
