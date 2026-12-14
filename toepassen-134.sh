#!/usr/bin/env bash
# Patch 134 voor hrmforce-site: Privacy Statement aangevuld voor Google (02-12-2026).
#
#   bash toepassen-134.sh
#
#  Aanleiding: melding van Google Analytics van 1-12-2026. Vanaf 1-2-2027 mag
#  Google Ads de IP-adressen uit de gekoppelde Analytics-property gebruiken voor
#  meting en personalisatie. Voorwaarde: toestemming (staat al goed, Consent
#  Mode v2) en een kennisgeving met een link naar Googles uitleg.
#
#  1. Privacy Statement, in elke taal: nieuwe alinea "Cookies en meting op
#     hrmforce.com" met Google Analytics, Clarity, Google Ads, LinkedIn en de
#     link naar business.safety.google/privacy. NL, EN, DE, FR, ES en RO hebben
#     een eigen tekst, de overige talen tonen Engels.
#  2. Rechtspersoon in het statement: hrmforce B.V. in plaats van
#     "een handelsnaam van Q-Assessments B.V.".
#  3. De zin "voor het laatst aangepast op 19-05-2018" vervalt; bovenaan staat
#     de echte wijzigingsdatum.
#  4. Footer: Privacy Statement en Algemene voorwaarden zijn klikbaar.
#  5. Legt dit vast op main en pusht. Cloudflare bouwt daarna de live site.
set -euo pipefail
cd "$(dirname "$0")"
[ -f functions/_middleware.js ] || { echo "Draai dit vanuit de hoofdmap van hrmforce-site."; exit 1; }
git fetch -q origin
git checkout -q main
git pull -q --ff-only
mkdir -p src/lib
cat > "src/lib/privacy-aanvulling.js" <<'PA_EOF'
// Aanvulling op het Privacy Statement (/support/privacy-statement/ in elke taal).
// De tekst zelf staat in Sanity en in src/data/sanity-paginas.js. Deze module
// past hem bij het renderen aan, zodat de vertaalbestanden blijven kloppen.
//
//  1. Voegt de alinea "Cookies en meting op hrmforce.com" toe. Google vraagt
//     sinds de melding van 1-12-2026 (IP-adressen uit Analytics voor Google Ads,
//     per 1-2-2027) een kennisgeving met een link naar business.safety.google/privacy.
//  2. Noemt de juiste rechtspersoon: hrmforce B.V.
//  3. Haalt de zin "voor het laatst aangepast op 19-05-2018" weg; de pagina
//     toont bovenaan de echte wijzigingsdatum.
//
// nl, en, de, fr, es en ro hebben een eigen tekst, de overige talen tonen Engels.
export const PRIVACY_BIJGEWERKT = "2026-12-02";
const GOOGLE_URL = "https://business.safety.google/privacy/";

const TEKST = {
  nl: {
    kop: "Cookies en meting op hrmforce.com",
    intro: "Op hrmforce.com plaatsen wij zonder uw toestemming alleen functionele cookies. Statistiek- en marketingcookies worden pas actief nadat u daarvoor kiest in de cookiemelding. Uw keuze past u op elk moment aan via {prefs} onderaan iedere pagina.",
    prefs: "Cookievoorkeuren",
    stat: ["Statistieken", "Google Analytics en Microsoft Clarity meten hoe bezoekers de site gebruiken."],
    mkt: ["Marketing", "Google Ads en LinkedIn meten of een advertentie tot een aanvraag leidt."],
    ip: "Geeft u toestemming voor marketing, dan kan Google ook uw IP-adres gebruiken voor advertentiemeting en gepersonaliseerde advertenties.",
    link: "Lees hoe Google gegevens verwerkt van sites die Google-diensten gebruiken",
  },
  en: {
    kop: "Cookies and measurement on hrmforce.com",
    intro: "On hrmforce.com we only place functional cookies without your consent. Statistics and marketing cookies become active after you choose them in the cookie notice. You can change your choice at any time via {prefs} at the bottom of every page.",
    prefs: "Cookie preferences",
    stat: ["Statistics", "Google Analytics and Microsoft Clarity measure how visitors use the site."],
    mkt: ["Marketing", "Google Ads and LinkedIn measure whether an advertisement leads to a request."],
    ip: "If you consent to marketing, Google may also use your IP address for ad measurement and personalised advertising.",
    link: "Read how Google uses data from sites that use Google services",
  },
  de: {
    kop: "Cookies und Messung auf hrmforce.com",
    intro: "Auf hrmforce.com setzen wir ohne Ihre Einwilligung nur funktionale Cookies. Statistik- und Marketing-Cookies werden erst aktiv, nachdem Sie diese im Cookie-Hinweis ausgewählt haben. Ihre Auswahl ändern Sie jederzeit über {prefs} am Ende jeder Seite.",
    prefs: "Cookie-Einstellungen",
    stat: ["Statistik", "Google Analytics und Microsoft Clarity messen, wie Besucher die Website nutzen."],
    mkt: ["Marketing", "Google Ads und LinkedIn messen, ob eine Anzeige zu einer Anfrage führt."],
    ip: "Wenn Sie in Marketing einwilligen, kann Google auch Ihre IP-Adresse für Anzeigenmessung und personalisierte Werbung verwenden.",
    link: "Lesen Sie, wie Google Daten von Websites verarbeitet, die Google-Dienste nutzen",
  },
  fr: {
    kop: "Cookies et mesure sur hrmforce.com",
    intro: "Sur hrmforce.com, nous ne plaçons sans votre consentement que des cookies fonctionnels. Les cookies statistiques et marketing ne deviennent actifs qu'après votre choix dans le bandeau cookies. Vous modifiez votre choix à tout moment via {prefs} en bas de chaque page.",
    prefs: "Préférences de cookies",
    stat: ["Statistiques", "Google Analytics et Microsoft Clarity mesurent la façon dont les visiteurs utilisent le site."],
    mkt: ["Marketing", "Google Ads et LinkedIn mesurent si une annonce aboutit à une demande."],
    ip: "Si vous consentez au marketing, Google peut aussi utiliser votre adresse IP pour la mesure publicitaire et la publicité personnalisée.",
    link: "Découvrez comment Google traite les données des sites qui utilisent ses services",
  },
  es: {
    kop: "Cookies y medición en hrmforce.com",
    intro: "En hrmforce.com solo colocamos cookies funcionales sin su consentimiento. Las cookies estadísticas y de marketing se activan después de que usted las elija en el aviso de cookies. Puede cambiar su elección en cualquier momento mediante {prefs} al pie de cada página.",
    prefs: "Preferencias de cookies",
    stat: ["Estadísticas", "Google Analytics y Microsoft Clarity miden cómo utilizan el sitio los visitantes."],
    mkt: ["Marketing", "Google Ads y LinkedIn miden si un anuncio da lugar a una solicitud."],
    ip: "Si usted consiente el marketing, Google también puede utilizar su dirección IP para la medición de anuncios y la publicidad personalizada.",
    link: "Lea cómo Google trata los datos de los sitios que utilizan servicios de Google",
  },
  ro: {
    kop: "Cookie-uri și măsurare pe hrmforce.com",
    intro: "Pe hrmforce.com plasăm fără consimțământul dumneavoastră doar cookie-uri funcționale. Cookie-urile de statistică și de marketing devin active după ce le alegeți în notificarea privind cookie-urile. Vă puteți modifica alegerea în orice moment prin {prefs}, în partea de jos a fiecărei pagini.",
    prefs: "Preferințe cookie-uri",
    stat: ["Statistici", "Google Analytics și Microsoft Clarity măsoară modul în care vizitatorii folosesc site-ul."],
    mkt: ["Marketing", "Google Ads și LinkedIn măsoară dacă o reclamă duce la o solicitare."],
    ip: "Dacă vă dați consimțământul pentru marketing, Google poate folosi și adresa dumneavoastră IP pentru măsurarea reclamelor și pentru publicitate personalizată.",
    link: "Citiți cum prelucrează Google datele de pe site-urile care folosesc servicii Google",
  },
};

function blok(lang) {
  const t = TEKST[lang] || TEKST.en;
  const prefs = `<a href="#" onclick="window.openCookiePrefs && window.openCookiePrefs(); return false;">${t.prefs}</a>`;
  return (
    `<h3 id="cookies-hrmforce-com"><strong>${t.kop}</strong></h3>\n` +
    `<p>${t.intro.replace("{prefs}", prefs)}</p>\n` +
    `<ul>\n<li><strong>${t.stat[0]}:</strong> ${t.stat[1]}</li>\n<li><strong>${t.mkt[0]}:</strong> ${t.mkt[1]}</li>\n</ul>\n` +
    `<p>${t.ip} <a href="${GOOGLE_URL}" target="_blank" rel="noopener">${t.link}</a>.</p>\n`
  );
}

/** Is dit pad het Privacy Statement, in welke taal dan ook? */
export function isPrivacyStatement(pad = "") {
  return /(^|\/)support\/privacy-statement\/?$/.test(String(pad));
}

export function privacyAanvullen(html = "", lang = "nl") {
  let body = String(html)
    // "(een handelsnaam van Q-Assessments B.V.)" wordt " B.V.", in elke taal.
    .replace(/\s*\([^()]*Q-Assessments B\.V\.[^()]*\)/g, " B.V.")
    .replace(/<em>[^<]*2018[^<]*<\/em>\s*/g, "");
  // De alinea komt in het hoofdstuk Cookies (de laatste h2), voor de eerste
  // subkop daarvan. Ontbreekt die opbouw, dan aan het eind van de tekst.
  const h2 = body.lastIndexOf("<h2");
  const h3 = h2 > -1 ? body.indexOf("<h3", h2) : -1;
  return h3 > -1 ? body.slice(0, h3) + blok(lang) + body.slice(h3) : body + "\n" + blok(lang);
}
PA_EOF
python3 - <<'PY'
import pathlib

def vervang(pad, paren):
    p = pathlib.Path(pad); s = p.read_text(encoding="utf-8")
    for oud, nieuw in paren:
        assert s.count(oud) == 1, (pad, oud[:60], s.count(oud))
        s = s.replace(oud, nieuw)
    p.write_text(s, encoding="utf-8")

# 1. Privacy Statement: aanvulling bij het renderen, in elke taal.
vervang("src/pages/[...path].astro", [
    ('import { merknaam, merknaamInHtml } from "../lib/merknaam.js";\n',
     'import { merknaam, merknaamInHtml } from "../lib/merknaam.js";\n'
     'import { isPrivacyStatement, privacyAanvullen, PRIVACY_BIJGEWERKT } from "../lib/privacy-aanvulling.js";\n'),
    ('const _kand133 = [article.date, _artikel._updatedAt, BIJGEWERKT_133[Astro.url.pathname.replace(/\\/?$/, "/")]]',
     '// Patch 134: het Privacy Statement is in de code aangevuld, in elke taal.\n'
     'const _isPrivacy = isPrivacyStatement((article.path || "").replace(/^\\/+|\\/+$/g, ""));\n'
     'const _kand133 = [article.date, _artikel._updatedAt, BIJGEWERKT_133[Astro.url.pathname.replace(/\\/?$/, "/")], _isPrivacy ? PRIVACY_BIJGEWERKT : ""]'),
    ('body = herstelLinks(body, lang);\n',
     'body = herstelLinks(body, lang);\n'
     '// Patch 134: websitecookies, Google-link en rechtspersoon; zie src/lib/privacy-aanvulling.js.\n'
     'if (_isPrivacy) body = privacyAanvullen(body, lang);\n'),
])

# 2. Footer: Privacy Statement en Algemene voorwaarden klikbaar.
vervang("src/components/Footer.astro", [
    ('const L = (p) => navHref(p, lang, validPaths);\n',
     'const L = (p) => navHref(p, lang, validPaths);\n'
     '// "Privacy Statement - Algemene voorwaarden": twee labels, elk met een eigen link.\n'
     'const _juridisch = String(t("footer.rights")).split(" - ");\n'),
    ('        &nbsp;&middot;&nbsp;{t("footer.rights")}\n',
     '        &nbsp;&middot;&nbsp;{_juridisch.length === 2\n'
     '          ? <><a class="fjur" href={L("/support/privacy-statement/")}>{_juridisch[0]}</a> - <a class="fjur" href={L("/support/algemene-voorwaarden/")}>{_juridisch[1]}</a></>\n'
     '          : t("footer.rights")}\n'),
    ('<style>\n  .cookie-prefs-btn {',
     '<style>\n  .fjur { color: inherit; text-decoration: none; }\n  .fjur:hover { text-decoration: underline; }\n  .cookie-prefs-btn {'),
])

print("privacy statement en footer aangepast")
PY
git add -A src
git commit -q -F - <<'MSGEOF'
Privacy Statement: websitecookies, Google-link en hrmforce B.V. (patch 134)

Nieuwe alinea over Google Analytics, Clarity, Google Ads en LinkedIn met de
link naar Googles uitleg over gegevensverwerking, in elke taal. Rechtspersoon
is hrmforce B.V. Footerlinks naar Privacy Statement en Algemene voorwaarden.

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_0183TmwVepyBADXh3k9k5SN4
MSGEOF
git push -q origin main
echo
echo "Klaar. Patch 134 staat op main. Cloudflare bouwt nu de live site (ruim tien minuten)."
