#!/usr/bin/env python3
"""herstel-demolink.py (9 december 2026)

Herstelt in de twee Engelse artikelen van 9 december de demolink onderaan:
/demo/ wordt /en/demo/. Verder verandert er niets aan de artikelen.
Dit is ook de eerste echte test van het Sanity-token (SANITY_WRITE_TOKEN).

Gebruik in de Codespace:  python3 herstel-demolink.py
Het script toont eerst wat het gaat wijzigen en vraagt om een j.
"""
import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request

API = "https://hqo56w28.api.sanity.io/v2024-01-01"
PADEN = ["/en/kenniscentrum/ai-act-uitstel-werving-selectie/", "/en/kenniscentrum/leiderschapspotentieel-meten/"]
OUD, NIEUW = 'href="/demo/"', 'href="/en/demo/"'


def vraag():
    q = '*[_type == "article" && path in $p]{_id, _rev, path, body}'
    url = f"{API}/data/query/production?query=" + urllib.parse.quote(q) + "&%24p=" + urllib.parse.quote(json.dumps(PADEN))
    with urllib.request.urlopen(url, timeout=30) as r:
        return json.load(r)["result"]


def main():
    token = os.environ.get("SANITY_WRITE_TOKEN", "").strip()
    if not token:
        print("STOP: SANITY_WRITE_TOKEN ontbreekt in deze terminal. Open een nieuwe terminal of herstart de Codespace.")
        sys.exit(1)
    docs = vraag()
    if len(docs) != 2:
        print(f"STOP: verwacht 2 artikelen, gevonden {len(docs)}.")
        sys.exit(1)
    mutaties = []
    for d in docs:
        n = d["body"].count(OUD)
        if n == 0:
            print(f"  al in orde: {d['path']}")
            continue
        if n != 1:
            print(f"STOP: {d['path']} bevat {n} keer de link /demo/, verwacht 1.")
            sys.exit(1)
        nieuw = d["body"].replace(OUD, NIEUW)
        if len(nieuw) != len(d["body"]) + 3:
            print("STOP: onverwachte lengte na vervangen.")
            sys.exit(1)
        mutaties.append({"patch": {"id": d["_id"], "ifRevisionID": d["_rev"], "set": {"body": nieuw}}})
        print(f"  te herstellen: {d['path']} (demolink /demo/ wordt /en/demo/)")
    if not mutaties:
        print("Niets te doen.")
        return
    if "--ja" not in sys.argv and input("Doorvoeren in Sanity? Typ j en Enter: ").strip().lower() != "j":
        print("Niet doorgevoerd.")
        return
    req = urllib.request.Request(f"{API}/data/mutate/production?visibility=sync", method="POST",
                                 data=json.dumps({"mutations": mutaties}).encode("utf-8"),
                                 headers={"Content-Type": "application/json", "Authorization": "Bearer " + token})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            json.load(r)
    except urllib.error.HTTPError as e:
        print(f"STOP: Sanity gaf fout {e.code}: {e.read().decode('utf-8', 'replace')[:400]}")
        sys.exit(1)
    fout = False
    for d in vraag():
        goed = d["body"].count(OUD) == 0 and d["body"].count(NIEUW) == 1
        print(("  hersteld: " if goed else "  FOUT: ") + d["path"])
        fout = fout or not goed
    if fout:
        sys.exit(1)
    print("Klaar. Het token werkt. De wijziging staat na de eerstvolgende sitebuild op hrmforce.com.")


if __name__ == "__main__":
    main()
