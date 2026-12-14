#!/usr/bin/env bash
# toepassen-119.sh  (hrmforce-site, 23 november 2026)
# Acties uit het marketingdashboard van week 47:
#  1. Exit-intent pop-up (lead magnet) alleen nog op de kennisbank (/kenniscentrum/),
#     niet meer op home en andere pagina's.
#  2. Meting: demo_zakelijk alleen bij een echte demo- of contactaanvraag. Overige
#     zakelijke aanvragen (functieprofiel, toegang e.d.) krijgen het nieuwe event
#     lead_zakelijk. Voorheen telde elke niet-assessmentaanvraag als demo_zakelijk.
#  3. Henry op /gratis-kleurentest pas na de uitslag (signaal uit de test) of na 3 minuten,
#     niet meer bij de eerste klik of scroll.
#  4. Demo- en contactformulier: wie "particulier" kiest ziet direct een knop naar de
#     shop en wordt na het versturen automatisch naar de shop geleid.
#  5. Spamfilter: aanvragen met een wegwerp-mailadres (zoals micropaste.com) worden
#     stil genegeerd (geen mail naar service@).
#  6. /online-assessments/: knop "Voor werkgevers" in de hero, met ankertekst
#     'online assessment', naar /werkgevers/ (interne link voor SEO).
set -euo pipefail
REPO=/workspaces/hrmforce-site
WT=/tmp/hrm-wt-119
BR=patch-119
FILES="src/layouts/Base.astro src/components/AanvraagSoort.astro functions/api/aanvraag.js src/components/OnlineAssessments.astro"
cd "$REPO"
git fetch origin main --quiet
rm -rf "$WT"; git worktree prune
git worktree add -B "$BR" "$WT" origin/main --quiet
cd "$WT"

python3 - <<'PY'
import pathlib, sys
fail = []
def patch(path, pairs, marker):
    p = pathlib.Path(path); t = p.read_text(encoding="utf-8")
    if marker in t:
        print("  al aanwezig:", path); return
    for oud, nieuw in pairs:
        n = t.count(oud)
        if n != 1:
            fail.append(f"{path}: {oud[:60]!r} {n}x"); return
        t = t.replace(oud, nieuw)
    p.write_text(t, encoding="utf-8"); print("  aangepast:", path)

# 1, 2 en 3: Base.astro
patch("src/layouts/Base.astro", [
 ('if (/(^|\\/)(demo|gratis-kleurentest)\\/?$/.test(location.pathname)) return;',
  '// Patch 119: alleen nog op de kennisbank (besluit Floor, 16 nov).\n    if (!/^(\\/[a-z]{2})?\\/kenniscentrum\\//.test(location.pathname)) return;'),
 ('if (soortAanvraag === "demo") ev("demo_zakelijk", { form: naam, subject: subj });',
  '// Patch 119: demo_zakelijk alleen bij een echte demo- of contactaanvraag.\n    if (isDemo) ev("demo_zakelijk", { form: naam, subject: subj });\n    else ev("lead_zakelijk", { form: naam, subject: subj, soort: soortAanvraag });'),
 ('["pointerdown","keydown","scroll","touchstart"].forEach(',
  'if(/^\\/(?:[a-z]{2}\\/)?gratis-kleurentest(?:\\/|$)/.test(location.pathname)){/* patch 119: Henry pas na de uitslag */addEventListener("message",function(e){try{var x=e.data;var s=typeof x==="string"?x:JSON.stringify(x||"");if(/uitslag|result|klaar|finished|complete/i.test(s))l();}catch(er){}});document.addEventListener("hrm:kleurentest-uitslag",l);setTimeout(l,180000);return;}["pointerdown","keydown","scroll","touchstart"].forEach('),
], "lead_zakelijk")

# 4: AanvraagSoort.astro
patch("src/components/AanvraagSoort.astro", [
 ('import { SOORT_UI } from "../data/aanvraag-tekst.js";',
  'import { SOORT_UI } from "../data/aanvraag-tekst.js";\nimport { navHref } from "../i18n/utils.js";\nimport validPaths from "../data/valid-paths.js";'),
 ('const u = SOORT_UI[lang] || SOORT_UI.nl;',
  '''const u = SOORT_UI[lang] || SOORT_UI.nl;
// Patch 119: particulieren direct naar de shop.
const SHOP_T = {
  nl: { t: "Bestel je als particulier? Dan kun je direct terecht in onze shop, zonder op een mail te wachten.", k: "Direct naar de shop" },
  en: { t: "Ordering as an individual? You can go straight to our shop, no need to wait for an email.", k: "Go to the shop" },
  de: { t: "Bestellen Sie als Privatperson? Dann geht es direkt zu unserem Shop, ohne auf eine E-Mail zu warten.", k: "Direkt zum Shop" },
  fr: { t: "Vous commandez en tant que particulier ? Rendez-vous directement dans notre boutique.", k: "Aller à la boutique" },
  es: { t: "¿Pide como particular? Puede ir directamente a nuestra tienda.", k: "Ir a la tienda" },
};
const st = SHOP_T[lang] || SHOP_T.en;
const shopHref = navHref("/shop/", lang, validPaths);'''),
 ('</fieldset>',
  '''</fieldset>
<div class="as-shop" hidden data-shop={shopHref}>
<p>{st.t}</p>
<a class="btn btn-primary" href={shopHref}>{st.k} &rarr;</a>
</div>
<script is:inline>
(function () {
  if (window.__hrmAsShop) return; window.__hrmAsShop = true;
  function panel(f) { return f && f.querySelector ? f.querySelector(".as-shop") : null; }
  function isPart(f) { var r = f && f.querySelector && f.querySelector("input[name=soort]:checked"); return !!(r && r.value === "particulier"); }
  document.addEventListener("change", function (e) {
    var el = e.target; if (!el || el.name !== "soort") return;
    var f = el.closest("form") || el.closest(".as-veld").parentElement; var p = panel(f);
    if (p) p.hidden = !isPart(f);
  });
  document.addEventListener("hrm:aanvraag-gelukt", function (e) {
    var f = (e && e.detail && e.detail.form) || null; if (!isPart(f)) return;
    var p = panel(f); var url = p ? p.getAttribute("data-shop") : "/shop/";
    setTimeout(function () { location.href = url; }, 2500);
  });
})();
</script>'''),
 ('.as-veld .as-optie:has(input:checked)',
  '.as-shop { background: #eef3fa; border: 1px solid var(--line-strong); border-radius: var(--radius-sm); padding: 12px 14px; margin: 0 0 14px; }\n.as-shop p { margin: 0 0 10px; font-size: 14.5px; color: var(--navy); }\n.as-veld .as-optie:has(input:checked)'),
], "as-shop")

# 5: aanvraag.js
patch("functions/api/aanvraag.js", [
 ('const mailOk = (s) => /^[^\\s@]+@[^\\s@]+\\.[^\\s@]{2,}$/.test(s);',
  '''const mailOk = (s) => /^[^\\s@]+@[^\\s@]+\\.[^\\s@]{2,}$/.test(s);
// Patch 119: wegwerpadressen. Zulke aanvragen krijgen een normaal antwoord,
// maar er gaat geen mail uit (spam zoals 18 nov via micropaste.com).
const WEGWERP = new Set(["micropaste.com", "mailinator.com", "guerrillamail.com", "guerrillamail.net",
  "sharklasers.com", "10minutemail.com", "10minutemail.net", "yopmail.com", "yopmail.fr", "temp-mail.org",
  "tempmail.com", "tempmail.dev", "tempmailo.com", "trashmail.com", "trashmail.de", "dispostable.com",
  "maildrop.cc", "getnada.com", "nada.email", "mohmal.com", "emailondeck.com", "throwawaymail.com",
  "fakeinbox.com", "mintemail.com", "spamgourmet.com", "mailnesia.com", "moakt.com", "tmpmail.org",
  "tmpmail.net", "burnermail.io", "inboxkitten.com", "1secmail.com", "1secmail.org", "1secmail.net"]);
const wegwerp = (s) => WEGWERP.has(String(s).split("@").pop().toLowerCase());'''),
 ('if (!mailOk(email)) return json({ error: "invalid_email" }, 400);',
  'if (!mailOk(email)) return json({ error: "invalid_email" }, 400);\n  if (wegwerp(email)) { console.log("aanvraag_wegwerp_genegeerd"); return json({ ok: true, soort }); }'),
], "WEGWERP")

# 6: OnlineAssessments.astro
patch("src/components/OnlineAssessments.astro", [
 ('const overzichtHref = localizePath("/assessment-overzicht/", lang);',
  '''const overzichtHref = localizePath("/assessment-overzicht/", lang);
// Patch 119: interne link naar de B2B-pagina, ankertekst met 'online assessment'.
const werkgeversHref = navHref("/werkgevers/", lang, validPaths);
const WG = { nl: "Voor werkgevers: online assessment bij selectie en ontwikkeling", en: "For employers: online assessment for selection and development", de: "Für Arbeitgeber: Online-Assessment für Auswahl und Entwicklung" };
const werkgeversLabel = WG[lang] || WG.en;'''),
 ('<div class="btns"><a class="btn btn-primary" href={overzichtHref}>{c.hero.cta}</a></div>',
  '<div class="btns"><a class="btn btn-primary" href={overzichtHref}>{c.hero.cta}</a> <a class="btn btn-light" href={werkgeversHref}>{werkgeversLabel}</a></div>'),
], "werkgeversHref")

if fail:
    print("\nSTOP, niet alles paste:"); [print("  " + f) for f in fail]; sys.exit(1)
PY

echo; echo "== Diff =="; git --no-pager diff --stat
if [ ! -d node_modules ]; then { [ -x "$REPO/node_modules/.bin/astro" ] && ln -s "$REPO/node_modules" node_modules; } || { echo "Dependencies installeren (npm ci, ca. 1-2 minuten)..."; npm ci --no-audit --no-fund >/tmp/npm-119.log 2>&1; }; fi
node --check functions/api/aanvraag.js && echo "  aanvraag.js syntax ok"
echo; echo "== Build =="
npm run build --silent > /tmp/build-119.log 2>&1 || { echo "Build mislukt, zie /tmp/build-119.log"; tail -30 /tmp/build-119.log; exit 1; }
echo "Build ok."
grep -q 'lead_zakelijk' dist/index.html && echo "  meting demo_zakelijk ok" || { echo "  meting ontbreekt"; exit 1; }
grep -q 'kenniscentrum' dist/index.html && echo "  exit-intent ok" || { echo "  exit-intent niet aangepast"; exit 1; }
grep -q 'hrm:kleurentest-uitslag' dist/index.html && echo "  Henry-lader ok" || { echo "  Henry-lader niet aangepast"; exit 1; }
grep -q 'as-shop' dist/demo/index.html && echo "  demo: shopknop ok" || { echo "  demo: shopknop ontbreekt"; exit 1; }
grep -q '/werkgevers/' dist/online-assessments/index.html && echo "  online-assessments: link ok" || { echo "  link ontbreekt"; exit 1; }
if [ "${1:-}" != "--ja" ]; then
  read -r -p "Doorvoeren naar main en live zetten? Typ j en Enter: " a
  [ "$a" = "j" ] || { echo "Niet doorgevoerd. Worktree blijft staan in $WT."; exit 0; }
fi
git add $FILES
git commit -q -m "Week 47: pop-up alleen kennisbank, demo_zakelijk zuiver, Henry na uitslag kleurentest, particulier naar shop, spamfilter, link werkgevers (patch 119)"
git push origin "$BR:main"
echo; echo "Gepusht. Na de deploy (ca. 5 tot 10 min) testen met ?test=1 op /demo/ (particulier kiezen)."
cd "$REPO"; git worktree remove "$WT" --force; git branch -D "$BR" --quiet || true
