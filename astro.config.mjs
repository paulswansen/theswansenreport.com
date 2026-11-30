// @ts-check
import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';
import { readdirSync, readFileSync } from 'node:fs';

const SITE = 'https://theswansenreport.com';

// Read each story's date (and "updated" date, if any) so the sitemap can tell
// search engines when a story was last changed. Date-only values are treated
// as noon Central time, matching src/content.config.ts.
function readDate(frontmatter, key) {
  const m = frontmatter.match(new RegExp(`^${key}:\\s*["']?([^"'\\n]+)["']?\\s*$`, 'm'));
  if (!m) return undefined;
  const v = m[1].trim();
  const d = /^\d{4}-\d{2}-\d{2}$/.test(v) ? new Date(`${v}T12:00:00-06:00`) : new Date(v);
  return isNaN(d.getTime()) ? undefined : d;
}

const postsDir = new URL('./src/content/posts/', import.meta.url);
const lastModByUrl = new Map();
for (const file of readdirSync(postsDir)) {
  if (!file.endsWith('.md')) continue;
  const text = readFileSync(new URL(file, postsDir), 'utf8');
  const fm = text.match(/^---\n([\s\S]*?)\n---/)?.[1] ?? '';
  const lastmod = readDate(fm, 'updated') ?? readDate(fm, 'date');
  if (lastmod) lastModByUrl.set(`${SITE}/news/${file.replace(/\.md$/, '')}/`, lastmod);
}

// The public address of the site.
export default defineConfig({
  site: SITE,
  trailingSlash: 'ignore',
  integrations: [
    sitemap({
      serialize(item) {
        const lastmod = lastModByUrl.get(item.url);
        if (lastmod) item.lastmod = lastmod.toISOString();
        return item;
      },
    }),
  ],
});
