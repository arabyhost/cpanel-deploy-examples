import { defineConfig } from 'astro/config';

export default defineConfig({
  site: 'https://example.com',
  // Apache and LiteSpeed answer /about with a redirect to /about/, so the links say it from the start
  trailingSlash: 'always',
  i18n: {
    defaultLocale: 'en',
    locales: ['en', 'ar'],
  },
});
