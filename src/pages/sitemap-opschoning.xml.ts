// Patch 139: tijdelijke sitemap met de oude wekelijkse updates (noindex), zodat
// Google ze sneller opnieuw bezoekt en uit de index haalt. Weghalen zodra ze
// uit de index zijn (zie werknotities).
import { createClient } from "@sanity/client";
export async function GET() {
  const client = createClient({ projectId: "hqo56w28", dataset: "production", apiVersion: "2024-01-01", useCdn: false });
  const paden = await client.fetch(`*[defined(path) && string::startsWith(path, "/kenniscentrum/wekelijkse-update/")].path`);
  const urls = [...new Set(paden)].map((p) => `  <url><loc>https://hrmforce.com${p.endsWith("/") ? p : p + "/"}</loc><lastmod>2026-12-09</lastmod></url>`).join("\n");
  const body = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls}\n</urlset>\n`;
  return new Response(body, { headers: { "Content-Type": "application/xml; charset=utf-8" } });
}
