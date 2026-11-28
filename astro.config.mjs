// @ts-check
import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';

// The public address of the site.
export default defineConfig({
  site: 'https://theswansenreport.com',
  trailingSlash: 'ignore',
  integrations: [sitemap()],
});
