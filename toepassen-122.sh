#!/usr/bin/env bash
# Patch 122 voor hrmforce-site: retourbeleid (14 dagen, gratis retour) in alle talen.
#
#   bash toepassen-122.sh
#
# - Nieuwe pagina /retourbeleid/ en /<taal>/retourbeleid/ voor alle talen.
#   NL, EN, DE, FR, ES en RO hebben een eigen tekst, de overige talen tonen Engels.
# - Productgegevens (schema.org) op de assessmentpagina's: van "geen retour"
#   naar 14 dagen, gratis retour per post, met link naar de nieuwe pagina.
# - De algemene voorwaarden blijven ongewijzigd.
set -euo pipefail
cd "$(dirname "$0")"
[ -f functions/_middleware.js ] || { echo "Draai dit vanuit de hoofdmap van hrmforce-site."; exit 1; }
git pull -q --ff-only
mkdir -p src/data src/components "src/pages/[lang]"
cat > "src/data/retourbeleid-content.js" <<'RB_EOF'
// Retourbeleid voor webshopbestellingen (/retourbeleid/ en /<taal>/retourbeleid/).
// Merchant Center verwijst naar deze pagina: 14 dagen, gratis retour.
// Plaatshouders: {mail}, {tel}, {av}. Een taal zonder eigen tekst valt terug op het Engels.
export const RETOUR_MAIL = "service@hrmforce.com";

export const retourContent = {
  nl: {
    meta: {
      title: "Retourbeleid | hrmforce",
      description: "Op bestellingen in de hrmforce webshop heb je 14 dagen bedenktijd en retourneren is gratis. Lees hoe je een product retourneert of een online test annuleert.",
    },
    crumb: "Retourbeleid",
    hero: { eyebrow: "Support", title: "Retourbeleid", intro: "Op bestellingen in de webshop heb je 14 dagen bedenktijd. Retourneren is gratis." },
    secties: [
      { titel: "14 dagen bedenktijd", tekst: "Je kunt een bestelling in de webshop binnen 14 dagen zonder opgave van reden ontbinden. De termijn start bij een fysiek product op de dag van ontvangst en bij een online product op de dag van aankoop." },
      { titel: "Fysieke producten", tekst: "Het Competentieboek, het hrmforce Competentiespel en de Teamflow-mat stuur je binnen 14 dagen na ontvangst ongebruikt en in de originele verpakking terug. Na je melding ontvang je een gratis retourlabel." },
      { titel: "Online tests, rapportages en trainingen", tekst: "Een online test, rapportage of training annuleer je binnen 14 dagen na aankoop kosteloos, zolang de vragenlijst nog niet is uitgezet of de training nog niet is gestart. Daarna vervalt de bedenktijd, omdat de digitale levering dan met je toestemming is begonnen." },
      { titel: "Retour melden", tekst: "Meld een retour of annulering via {mail} of {tel}. Vermeld je ordernummer en het product." },
      { titel: "Terugbetaling", tekst: "Je betaalt geen retourkosten. Het aankoopbedrag staat binnen 14 dagen na je annulering of na ontvangst van het geretourneerde product weer op je rekening, via de betaalmethode waarmee je hebt betaald." },
      { titel: "Andere opdrachten", tekst: "Deze bedenktijd geldt voor bestellingen in de webshop. Voor opdrachten op offerte, zoals assessments, trainingen en consultancy, gelden de annuleringsvoorwaarden in de {av}." },
    ],
    av: "algemene voorwaarden",
  },
  en: {
    meta: {
      title: "Return policy | hrmforce",
      description: "Orders from the hrmforce web shop come with a 14-day cooling-off period and free returns. Read how to return a product or cancel an online test.",
    },
    crumb: "Return policy",
    hero: { eyebrow: "Support", title: "Return policy", intro: "Orders from the web shop come with a 14-day cooling-off period. Returns are free." },
    secties: [
      { titel: "14-day cooling-off period", tekst: "You can cancel a web shop order within 14 days without giving a reason. For a physical product the period starts on the day you receive it, for an online product on the day of purchase." },
      { titel: "Physical products", tekst: "Return the Competency Book, the hrmforce Competency Game or the Teamflow mat unused and in its original packaging within 14 days of receipt. After you report the return, you receive a free return label." },
      { titel: "Online tests, reports and training", tekst: "You can cancel an online test, report or training free of charge within 14 days of purchase, as long as the questionnaire has not been sent out and the training has not started. After that the cooling-off period ends, because the digital delivery has then started with your consent." },
      { titel: "Reporting a return", tekst: "Report a return or cancellation to {mail} or call {tel}. Include your order number and the product." },
      { titel: "Refund", tekst: "You pay no return costs. We refund the purchase price within 14 days of your cancellation or of receiving the returned product, using the payment method you paid with." },
      { titel: "Other assignments", tekst: "This cooling-off period applies to web shop orders. Assignments based on a quotation, such as assessments, training and consultancy, follow the cancellation terms in our {av}." },
    ],
    av: "general terms and conditions",
  },
  de: {
    meta: {
      title: "Rückgaberecht | hrmforce",
      description: "Für Bestellungen im hrmforce Webshop gilt ein Widerrufsrecht von 14 Tagen, die Rücksendung ist kostenlos. So senden Sie ein Produkt zurück oder stornieren einen Online-Test.",
    },
    crumb: "Rückgaberecht",
    hero: { eyebrow: "Support", title: "Rückgaberecht", intro: "Für Bestellungen im Webshop gilt ein Widerrufsrecht von 14 Tagen. Die Rücksendung ist kostenlos." },
    secties: [
      { titel: "14 Tage Widerrufsrecht", tekst: "Sie können eine Bestellung im Webshop innerhalb von 14 Tagen ohne Angabe von Gründen widerrufen. Die Frist beginnt bei einem physischen Produkt am Tag des Erhalts, bei einem Online-Produkt am Tag des Kaufs." },
      { titel: "Physische Produkte", tekst: "Senden Sie das Kompetenzbuch, das hrmforce Kompetenzspiel oder die Teamflow-Matte innerhalb von 14 Tagen nach Erhalt unbenutzt und in der Originalverpackung zurück. Nach Ihrer Meldung erhalten Sie ein kostenloses Rücksendeetikett." },
      { titel: "Online-Tests, Berichte und Trainings", tekst: "Einen Online-Test, einen Bericht oder ein Training stornieren Sie innerhalb von 14 Tagen nach dem Kauf kostenlos, solange der Fragebogen noch nicht versendet und das Training noch nicht begonnen hat. Danach erlischt das Widerrufsrecht, weil die digitale Lieferung mit Ihrer Zustimmung begonnen hat." },
      { titel: "Rücksendung melden", tekst: "Melden Sie eine Rücksendung oder Stornierung an {mail} oder telefonisch unter {tel}. Geben Sie Ihre Bestellnummer und das Produkt an." },
      { titel: "Erstattung", tekst: "Sie zahlen keine Rücksendekosten. Wir erstatten den Kaufpreis innerhalb von 14 Tagen nach Ihrer Stornierung oder nach Erhalt des zurückgesandten Produkts über die Zahlungsmethode, mit der Sie bezahlt haben." },
      { titel: "Andere Aufträge", tekst: "Dieses Widerrufsrecht gilt für Bestellungen im Webshop. Für Aufträge auf Angebotsbasis, etwa Assessments, Trainings und Beratung, gelten die Stornobedingungen in unseren {av}." },
    ],
    av: "Allgemeinen Geschäftsbedingungen",
  },
  fr: {
    meta: {
      title: "Politique de retour | hrmforce",
      description: "Les commandes passées sur la boutique en ligne hrmforce bénéficient d'un délai de rétractation de 14 jours et de retours gratuits. Découvrez comment retourner un produit ou annuler un test en ligne.",
    },
    crumb: "Politique de retour",
    hero: { eyebrow: "Support", title: "Politique de retour", intro: "Les commandes passées sur la boutique en ligne bénéficient d'un délai de rétractation de 14 jours. Le retour est gratuit." },
    secties: [
      { titel: "Délai de rétractation de 14 jours", tekst: "Vous pouvez annuler une commande de la boutique en ligne dans les 14 jours sans donner de motif. Pour un produit physique, le délai commence le jour de la réception, pour un produit en ligne le jour de l'achat." },
      { titel: "Produits physiques", tekst: "Renvoyez le Livre des compétences, le Jeu des compétences hrmforce ou le tapis Teamflow inutilisé et dans son emballage d'origine dans les 14 jours suivant la réception. Après votre signalement, vous recevez une étiquette de retour gratuite." },
      { titel: "Tests en ligne, rapports et formations", tekst: "Vous pouvez annuler gratuitement un test en ligne, un rapport ou une formation dans les 14 jours suivant l'achat, tant que le questionnaire n'a pas été envoyé et que la formation n'a pas commencé. Ensuite, le délai de rétractation prend fin, car la livraison numérique a commencé avec votre accord." },
      { titel: "Signaler un retour", tekst: "Signalez un retour ou une annulation à {mail} ou par téléphone au {tel}. Indiquez votre numéro de commande et le produit." },
      { titel: "Remboursement", tekst: "Vous ne payez aucun frais de retour. Nous remboursons le prix d'achat dans les 14 jours suivant votre annulation ou la réception du produit retourné, avec le moyen de paiement utilisé." },
      { titel: "Autres missions", tekst: "Ce délai de rétractation s'applique aux commandes de la boutique en ligne. Les missions sur devis, comme les assessments, les formations et le conseil, suivent les conditions d'annulation de nos {av}." },
    ],
    av: "conditions générales",
  },
  es: {
    meta: {
      title: "Política de devoluciones | hrmforce",
      description: "Los pedidos de la tienda en línea de hrmforce tienen un plazo de desistimiento de 14 días y devolución gratuita. Lee cómo devolver un producto o cancelar un test en línea.",
    },
    crumb: "Política de devoluciones",
    hero: { eyebrow: "Soporte", title: "Política de devoluciones", intro: "Los pedidos de la tienda en línea tienen un plazo de desistimiento de 14 días. La devolución es gratuita." },
    secties: [
      { titel: "14 días de desistimiento", tekst: "Puedes cancelar un pedido de la tienda en línea en un plazo de 14 días sin indicar el motivo. Para un producto físico el plazo empieza el día de la recepción, para un producto en línea el día de la compra." },
      { titel: "Productos físicos", tekst: "Devuelve el Libro de competencias, el Juego de competencias hrmforce o la alfombra Teamflow sin usar y en su embalaje original en un plazo de 14 días desde la recepción. Tras tu aviso recibes una etiqueta de devolución gratuita." },
      { titel: "Tests en línea, informes y formaciones", tekst: "Puedes cancelar gratis un test en línea, un informe o una formación en un plazo de 14 días desde la compra, mientras el cuestionario no se haya enviado y la formación no haya empezado. Después el plazo de desistimiento termina, porque la entrega digital ha comenzado con tu consentimiento." },
      { titel: "Avisar de una devolución", tekst: "Avisa de una devolución o cancelación en {mail} o llamando al {tel}. Indica tu número de pedido y el producto." },
      { titel: "Reembolso", tekst: "No pagas gastos de devolución. Reembolsamos el precio de compra en un plazo de 14 días desde tu cancelación o desde la recepción del producto devuelto, con el mismo método de pago." },
      { titel: "Otros encargos", tekst: "Este plazo de desistimiento se aplica a los pedidos de la tienda en línea. Los encargos con presupuesto, como assessments, formaciones y consultoría, siguen las condiciones de cancelación de nuestras {av}." },
    ],
    av: "condiciones generales",
  },
  ro: {
    meta: {
      title: "Politica de retur | hrmforce",
      description: "Comenzile din magazinul online hrmforce au o perioadă de retragere de 14 zile, iar returul este gratuit. Află cum returnezi un produs sau anulezi un test online.",
    },
    crumb: "Politica de retur",
    hero: { eyebrow: "Suport", title: "Politica de retur", intro: "Comenzile din magazinul online au o perioadă de retragere de 14 zile. Returul este gratuit." },
    secties: [
      { titel: "14 zile pentru retragere", tekst: "Poți anula o comandă din magazinul online în 14 zile fără să indici motivul. Pentru un produs fizic termenul începe în ziua primirii, pentru un produs online în ziua cumpărării." },
      { titel: "Produse fizice", tekst: "Returnează Cartea competențelor, Jocul competențelor hrmforce sau covorașul Teamflow nefolosit și în ambalajul original în 14 zile de la primire. După ce anunți returul, primești o etichetă de retur gratuită." },
      { titel: "Teste online, rapoarte și training", tekst: "Poți anula gratuit un test online, un raport sau un training în 14 zile de la cumpărare, cât timp chestionarul nu a fost trimis și trainingul nu a început. După aceea perioada de retragere se încheie, deoarece livrarea digitală a început cu acordul tău." },
      { titel: "Anunțarea unui retur", tekst: "Anunță un retur sau o anulare la {mail} sau la telefon {tel}. Menționează numărul comenzii și produsul." },
      { titel: "Rambursare", tekst: "Nu plătești costuri de retur. Rambursăm prețul în 14 zile de la anulare sau de la primirea produsului returnat, prin metoda de plată folosită." },
      { titel: "Alte proiecte", tekst: "Această perioadă de retragere se aplică comenzilor din magazinul online. Proiectele pe bază de ofertă, precum assessment-uri, training și consultanță, urmează condițiile de anulare din {av}." },
    ],
    av: "termenii și condițiile generale",
  },
};
RB_EOF
cat > "src/components/Retourbeleid.astro" <<'RB_EOF'
---
// Retourbeleid voor webshopbestellingen (/retourbeleid/ en /<taal>/retourbeleid/).
// Tekst: src/data/retourbeleid-content.js. Telefoonnummer uit FACTUURGEGEVENS.
import { localizePath } from "../i18n/utils.js";
import { RETOUR_MAIL } from "../data/retourbeleid-content.js";
import { FACTUURGEGEVENS as G } from "../data/facturen-content.js";
const { t, lang } = Astro.props;

const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
const tel = lang === "nl" ? G.telNl : G.telInt;
const avUrl = localizePath("/support/algemene-voorwaarden/", lang);
const vul = (s) => esc(s)
  .replace(/\{mail\}/g, `<a href="mailto:${RETOUR_MAIL}">${RETOUR_MAIL}</a>`)
  .replace(/\{tel\}/g, `<a href="tel:${G.telHref}" class="rb-nowrap">${tel}</a>`)
  .replace(/\{av\}/g, `<a href="${avUrl}">${esc(t.av)}</a>`);
---
<div class="crumb"><div class="wrap"><a href={localizePath("/", lang)}>Home</a> › <span>{t.crumb}</span></div></div>

<section class="ahero"><div class="wrap">
  <div>
    <div class="eyebrow">{t.hero.eyebrow}</div>
    <h1>{t.hero.title}</h1>
    <p class="rb-intro">{t.hero.intro}</p>
  </div>
</div></section>

<section class="rb"><div class="wrap rb-inhoud">
  {t.secties.map((s, i) => (
    <section class="rb-blok">
      <h2><span class="rb-nr">{String(i + 1).padStart(2, "0")}</span>{s.titel}</h2>
      <p set:html={vul(s.tekst)} />
    </section>
  ))}
</div></section>

<style>
  .rb-intro { color: rgba(255,255,255,.85); font-size: 17px; max-width: 620px; }
  .rb { padding: clamp(40px, 5vw, 64px) 0; }
  .rb-inhoud { max-width: 760px; }
  .rb-blok { padding: 24px 0; border-top: 1px solid var(--line); }
  .rb-blok:first-child { border-top: 0; padding-top: 0; }
  .rb-blok h2 { font-size: clamp(1.2rem, 1rem + .8vw, 1.5rem); margin-bottom: 10px; display: flex; gap: 12px; align-items: baseline; }
  .rb-nr { font-family: var(--font-mono); font-size: 13px; color: var(--muted); }
  .rb-blok p { font-size: 16.5px; line-height: 1.65; }
  .rb-blok :global(a) { color: var(--blue); }
  .rb-nowrap { white-space: nowrap; }
</style>
RB_EOF
cat > "src/pages/retourbeleid.astro" <<'RB_EOF'
---
// Retourbeleid voor webshopbestellingen. Merchant Center en de productgegevens
// op de assessmentpagina's verwijzen hiernaar.
import Base from "../layouts/Base.astro";
import Retourbeleid from "../components/Retourbeleid.astro";
import { retourContent } from "../data/retourbeleid-content.js";
const t = retourContent.nl;
---
<Base title={t.meta.title} description={t.meta.description} titelExact={true}>
  <Retourbeleid t={t} lang="nl" />
</Base>
RB_EOF
cat > "src/pages/[lang]/retourbeleid.astro" <<'RB_EOF'
---
// Retourbeleid in elke taal. Een taal zonder eigen tekst valt terug op het
// Engels, nooit op het Nederlands.
import Base from "../../layouts/Base.astro";
import Retourbeleid from "../../components/Retourbeleid.astro";
import { retourContent } from "../../data/retourbeleid-content.js";
import { perTaal } from "../../i18n/paden.js";
export function getStaticPaths() { return perTaal(); }
const { lang } = Astro.params;
const t = retourContent[lang] ?? retourContent.en;
---
<Base title={t.meta.title} description={t.meta.description} titelExact={true}>
  <Retourbeleid t={t} lang={lang} />
</Base>
RB_EOF

python3 - <<'PYEOF'
import pathlib, sys
oud = ('  returnPolicyCategory: "https://schema.org/MerchantReturnNotPermitted",\n'
       '  merchantReturnLink: "https://hrmforce.com/support/algemene-voorwaarden/",\n')
def nieuw(link):
    return ('  returnPolicyCategory: "https://schema.org/MerchantReturnFiniteReturnWindow",\n'
            '  merchantReturnDays: 14,\n'
            '  returnMethod: "https://schema.org/ReturnByMail",\n'
            '  returnFees: "https://schema.org/FreeReturn",\n'
            f'  merchantReturnLink: {link},\n')
doelen = {
  "src/pages/assessments/[slug].astro": '"https://hrmforce.com/retourbeleid/"',
  "src/pages/[lang]/assessments/[slug].astro": '`https://hrmforce.com/${Astro.params.lang}/retourbeleid/`',
}
for pad, link in doelen.items():
    p = pathlib.Path(pad); s = p.read_text()
    if "MerchantReturnFiniteReturnWindow" in s:
        print(f"{pad}: stond al goed"); continue
    if s.count(oud) != 1:
        sys.exit(f"{pad}: retourblok niet gevonden, er is niets vastgelegd.")
    p.write_text(s.replace(oud, nieuw(link)))
    print(f"{pad}: bijgewerkt")
PYEOF

node -e "import('./src/data/retourbeleid-content.js').then(m=>{const k=Object.keys(m.retourContent);if(k.length<6)process.exit(1);console.log('Teksten:',k.join(', '))})"
grep -q "telHref" src/data/facturen-content.js || { echo "facturen-content.js mist telHref, er is niets vastgelegd."; exit 1; }

git add src/data/retourbeleid-content.js src/components/Retourbeleid.astro src/pages/retourbeleid.astro "src/pages/[lang]/retourbeleid.astro" "src/pages/assessments/[slug].astro" "src/pages/[lang]/assessments/[slug].astro"
git commit -q -F - <<'MSGEOF'
Retourbeleid: 14 dagen, gratis retour, in alle talen

Nieuwe pagina /retourbeleid/ (en /<taal>/retourbeleid/) voor
webshopbestellingen. Merchant Center verwijst hiernaar. De productgegevens
op de assessmentpagina's melden nu 14 dagen gratis retour per post in plaats
van geen retour. De algemene voorwaarden blijven ongewijzigd.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_0183TmwYXN6CpBsDNcuxssLW
MSGEOF
git push
echo "Klaar. Patch 122 staat op main. Over 3 tot 5 minuten staat https://hrmforce.com/retourbeleid/ live."
