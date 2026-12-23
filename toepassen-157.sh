#!/usr/bin/env bash
# Patch 157 voor hrmforce-site: het aanvraagvenster voor het voorbeeldrapport
# stond linksboven in beeld in plaats van in het midden (margin-reset).
#
#   bash toepassen-157.sh
set -euo pipefail
cd "$(dirname "$0")"
[ -f functions/_middleware.js ] || { echo "Draai dit vanuit de hoofdmap van hrmforce-site."; exit 1; }
git config user.email >/dev/null 2>&1 || git config user.email "f.hendriks@hrmforce.com"
git config user.name >/dev/null 2>&1 || git config user.name "Floor Hendriks"
cat > /tmp/157.patch <<'PATCHEOF'
diff --git a/src/components/VoorbeeldrapportAanvraag.astro b/src/components/VoorbeeldrapportAanvraag.astro
index 4a67684..1ad81ac 100644
--- a/src/components/VoorbeeldrapportAanvraag.astro
+++ b/src/components/VoorbeeldrapportAanvraag.astro
@@ -51,7 +51,8 @@ const rq = SHOP_REQ_I18N[lang] || SHOP_REQ_I18N.nl;
   .device-knop { cursor: pointer; transition: border-color .18s ease, box-shadow .18s ease; }
   .device-knop:hover, .device-knop:focus-visible { border-color: var(--gold); outline: none; }
   .device-knop .chip::after { content: " \2192"; }
-  .vr-dialog { border: 0; border-radius: var(--radius); padding: 28px 26px 24px; width: min(440px, calc(100vw - 32px)); box-shadow: var(--shadow-lg); color: var(--text); }
+  /* margin:auto is nodig: de algemene reset zet margin op 0, waardoor het venster linksboven stond (patch 157). */
+  .vr-dialog { margin: auto; border: 0; border-radius: var(--radius); padding: 28px 26px 24px; width: min(440px, calc(100vw - 32px)); box-shadow: var(--shadow-lg); color: var(--text); }
   .vr-dialog::backdrop { background: rgba(10, 26, 51, .55); }
   .vr-dialog h2 { color: var(--navy); font-size: 1.3rem; margin: 0 28px 4px 0; }
   .vr-prod { color: var(--blue); font-weight: 700; font-size: 14.5px; margin: 0 0 8px; }
PATCHEOF
if grep -q "patch 157" src/components/VoorbeeldrapportAanvraag.astro; then
  echo "De patch stond er al in, alleen het vastleggen nog."
else
  git apply --3way /tmp/157.patch
fi
rm -f /tmp/157.patch
git add src
git commit -q -m "Voorbeeldrapport-venster in het midden van het scherm (patch 157)"
git push
echo "Klaar. Patch 157 staat op main."
