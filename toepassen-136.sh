#!/usr/bin/env bash
# Patch 136 voor hrmforce-site: shopprijzen van alle Talogy Cubiks-producten 10% omhoog (02-12-2026).
#
#   bash toepassen-136.sh
#
#  Verhoogt de prijs (excl. btw) van de tien Talogy Cubiks-producten met 10%,
#  afgerond op hele euro's: 84 wordt 92, 153 wordt 168, 242 wordt 266.
#  Past de drie plekken aan waar de prijs staat: de shopcatalogus, de
#  server-prijsbron van de checkout en de productlijst. Legt het vast op main en pusht.
set -euo pipefail
cd "$(dirname "$0")"
[ -f functions/_middleware.js ] || { echo "Draai dit vanuit de hoofdmap van hrmforce-site."; exit 1; }
git fetch -q origin
git checkout -q main
git pull -q --ff-only
python3 - <<'PY'
import json, pathlib, re

NIEUW = {84: 92, 153: 168, 242: 266}

# 1. Shopcatalogus
p = pathlib.Path("src/data/shop-catalog.json"); s = p.read_text(encoding="utf-8")
cat = json.loads(s)
doel = {i["handle"]: i for i in cat if i["vendor"] == "Talogy Cubiks"}
assert len(doel) == 10, len(doel)
for h, i in doel.items():
    assert i["price"] in NIEUW, (h, i["price"])
    oud = '"handle":"%s","title":%s' % (h, json.dumps(i["title"], ensure_ascii=False))
    stuk = re.compile(re.escape(oud) + r'(.*?"price":)%s(,"currency")' % i["price"])
    s, n = stuk.subn(lambda m: oud + m.group(1) + str(NIEUW[i["price"]]) + m.group(2), s, count=1)
    assert n == 1, h
na = json.loads(s)
assert len(na) == len(cat)
for a, b in zip(cat, na):
    if a["handle"] in doel:
        assert b["price"] == NIEUW[a["price"]], a["handle"]
        assert {k: v for k, v in a.items() if k != "price"} == {k: v for k, v in b.items() if k != "price"}
    else:
        assert a == b, a["handle"]
p.write_text(s, encoding="utf-8")

# 2. Server-prijsbron van de checkout
p = pathlib.Path("functions/_lib/catalog.js"); s = p.read_text(encoding="utf-8")
for h, i in doel.items():
    oud = '"%s":{"title":%s,"price":%s}' % (h, json.dumps(i["title"], ensure_ascii=False), i["price"])
    nieuw = '"%s":{"title":%s,"price":%s}' % (h, json.dumps(i["title"], ensure_ascii=False), NIEUW[i["price"]])
    assert s.count(oud) == 1, (h, s.count(oud))
    s = s.replace(oud, nieuw)
p.write_text(s, encoding="utf-8")

# 3. Productlijst
p = pathlib.Path("src/data/products.js"); s = p.read_text(encoding="utf-8")
regels = s.split("\n"); n = 0
for k, r in enumerate(regels):
    if 'vendor: "Talogy Cubiks"' in r:
        m = re.search(r"price: (\d+)\.0,", r)
        assert m and int(m.group(1)) in NIEUW, r
        regels[k] = r.replace(m.group(0), "price: %d.0," % NIEUW[int(m.group(1))]); n += 1
assert n == 10, n
p.write_text("\n".join(regels), encoding="utf-8")

for h, i in sorted(doel.items()):
    print("%-30s %4d -> %4d" % (h, i["price"], NIEUW[i["price"]]))
PY
git add -A src functions
git commit -q -F - <<'MSGEOF'
Shop: prijzen Talogy Cubiks-producten 10% omhoog (patch 136)

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_0183TmwUxkTs4rPcLy3S4Gx6
MSGEOF
git push -q origin main
echo
echo "Klaar. Patch 136 staat op main. Cloudflare bouwt nu de live site (ruim tien minuten)."
