#!/usr/bin/env bash
# Patch 124b voor hrmforce-site: vier vertaalfouten herstellen en de zeven
# nieuwe talen (tr, fi, nb, el, cs, uk, hu) live zetten (25-11-2026).
#
#   bash toepassen-124b.sh
#
#  1. Herstelt in de DeepL-vertaling: "hrmforcecom" wordt "hrmforce.com"
#     (Noors, Tsjechisch, Oekraïens), twee verhaspelde zinnen in het Tsjechisch
#     en dubbele vetopmaak rond Big Fifty Personality in het Turks.
#  2. Schrijft de mailteksten opnieuw.
#  3. Legt dit vast op talen-tr-fi, voegt die branch samen met main en pusht.
#     Cloudflare bouwt daarna de live site.
set -euo pipefail
cd "$(dirname "$0")"
[ -f functions/_middleware.js ] || { echo "Draai dit vanuit de hoofdmap van hrmforce-site."; exit 1; }
git fetch -q origin
git checkout -q -B talen-tr-fi origin/talen-tr-fi
python3 - <<'PY'
import pathlib
d = pathlib.Path("src/data/translations-content")
fix = {
  "nb": [("hrmforcecom", "hrmforce.com")],
  "uk": [("hrmforcecom", "hrmforce.com")],
  "cs": [("hrmforcecom", "hrmforce.com"),
         ("společnos hrmforcevzdělávací", "společnost hrmforce vzdělávací"),
         ("služ hrmforcek", "služby hrmforce")],
  "tr": [('\\"<strong>Big Fifty</strong> <strong>Personality\\"</strong>', "<strong>Big Fifty Personality</strong>")],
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
grep -q hrmforcecom functions/_lib/mailteksten.js && { echo "Er staat nog hrmforcecom in de mailteksten. Gestopt, niets gepusht."; exit 1; }
git add -A src functions
git commit -q -F - <<'MSGEOF'
Vertaling nagekeken: hrmforce.com en drie zinnen hersteld

DeepL schreef hrmforce.com in het Noors, Tsjechisch en Oekraiens als
hrmforcecom, verhaspelde twee Tsjechische zinnen en zette de naam Big
Fifty Personality in het Turks in twee vetblokken met losse aanhalingstekens.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_0183TmwWCZT5qLuGrFa1qpEY
MSGEOF
git push -q origin talen-tr-fi
git checkout -q main
git pull -q --ff-only
git merge -q --no-edit talen-tr-fi
git push -q origin main
echo
echo "Klaar. Turks, Fins, Noors, Grieks, Tsjechisch, Oekraiens en Hongaars staan op main."
echo "Cloudflare bouwt nu de live site (een minuut of tien)."
