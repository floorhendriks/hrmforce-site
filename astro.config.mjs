import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';
import { languages } from './src/i18n/ui.js';
import fs from 'node:fs';

// Paden die met een exacte regel in src/data/redirects.txt doorverwijzen, horen
// niet in de sitemap: Search Console meldt ze anders als "Page with redirect".
const DOORVERWEZEN = new Set(
  fs.readFileSync('./src/data/redirects.txt', 'utf8').split('\n')
    .map((r) => r.trim()).filter((r) => r && !r.startsWith('#'))
    .map((r) => r.split(/\s+/)[0]).filter((b) => !b.includes('*'))
    .map((b) => b.replace(/\/$/, '')),
);

export default defineConfig({
  site: 'https://hrmforce.com',
  output: 'static',
  integrations: [
    sitemap({
      // Pagina's met noindex horen niet in de sitemap. Anders meldt Search Console
      // ze als "verzonden URL met noindex". Het gaat om de volledige profielen van
      // het skills framework (Nederlands: /volledig/, overige talen: /full/), de
      // matchcalculator per functie, de bevestigingspagina's na een bestelling en
      // de verborgen ondertekenpagina voor assessoren, de factuurinstructie voor
      // leveranciers (/invoices/) en de wekelijkse updates in
      // het kenniscentrum (1.206 pagina's in zes talen, op de oude site ook noindex).
      //
      // De matchcalculator is een rekenhulp, geen tekstpagina. Met 450 functies
      // maal zes talen stonden er 2.700 van in de sitemap, tegenover één
      // overzichtspagina die wel kan ranken. Google kreeg daardoor vooral
      // rekenschermen aangeboden en kwam aan de rest van de site niet toe.
      filter: (page) =>
        !/\/skills-framework\/(jobs\/[^/]+\/full|functies\/[^/]+\/volledig)\/?$/.test(page) &&
        !/\/skills-framework\/(match-calculator|matchcalculator)\/[^/]+\/?$/.test(page) &&
        !/\/(bestelling-gelukt|afrekenen|invoices)\/?$/.test(page) &&
        !/\/assessor\//.test(page) &&
        !/\/kenniscentrum\/wekelijkse-update\//.test(page) &&
        !DOORVERWEZEN.has(new URL(page).pathname.replace(/\/$/, '')),
    }),
  ],
  i18n: {
    defaultLocale: 'nl',
    // Volgt languages in src/i18n/ui.js.
    locales: Object.keys(languages),
    routing: { prefixDefaultLocale: false },
  },
});
