# Static sites on cPanel hosting

[![Check](https://github.com/arabyhost/cpanel-deploy-examples/actions/workflows/check.yml/badge.svg)](https://github.com/arabyhost/cpanel-deploy-examples/actions/workflows/check.yml)

Small sites that build in GitHub Actions and go to `public_html` on every push. Copy the one you use. No SSH and no FTP: the upload is made by [cpanel-deploy](https://github.com/arabyhost/cpanel-deploy) with a cPanel API token.

| Site | Builds into | What its `.htaccess` does | Step by step |
| --- | --- | --- | --- |
| [Astro](astro) | `dist` | The 404 page, long caching for `_astro/`. In English and Arabic, right to left included | [Guide](https://arabyhost.com/en/hosting/astro/) |
| [VitePress](vitepress) | `docs/.vitepress/dist` | Clean addresses, the 404 page, long caching for `assets/` | [Guide](https://arabyhost.com/en/guides/deploy-vitepress-cpanel/) |
| [Jekyll](jekyll) | `_site` | The 404 page | [Guide](https://arabyhost.com/en/guides/deploy-jekyll-cpanel/) |
| [Eleventy](eleventy) | `_site` | The 404 page | [Guide](https://arabyhost.com/en/guides/deploy-eleventy-cpanel/) |
| [Docsify](docsify) | `docs`, no build | Clean addresses with `routerMode: 'history'` | [Static sites](https://arabyhost.com/en/hosting/static-sites/) |
| [Slidev](slidev) | `dist` | Opens `/2` and `/presenter/1` directly, long caching for `assets/` | [Static sites](https://arabyhost.com/en/hosting/static-sites/) |
| [Lume](lume) | `_site` | The 404 page | [Static sites](https://arabyhost.com/en/hosting/static-sites/) |

## Use one

1. Copy the folder to a repository of your own, with its hidden files: `.github/workflows/deploy.yml` and `.htaccess`.
2. In `deploy.yml`, set `host` to your server's own name (the one in the address of your cPanel) and `username` to your cPanel username.
3. In cPanel open **Security › Manage API Tokens**, create a token, and save it in the repository as the secret `CPANEL_TOKEN`.
4. Commit the lock file that `npm install` or `bundle install` writes (Docsify has none), then push to `main`.

The files work on Apache and on LiteSpeed, which reads the same `.htaccess`. If your `public_html` already has an `.htaccess` with rules you need, such as redirects made in cPanel, add them to the one in the repository first: a deploy replaces that file.

## Is the power on at the office?

[`power-log`](power-log) is a small PHP page for the same hosting. A computer next to the UPS reports to it once a minute, and it shows whether the power is on and every cut of the last 30 days. [Step by step](https://arabyhost.com/en/guides/power-outage-log-nut/).

## Photos that say too much

[`photo-check`](photo-check) stops a deploy when a photo in the built site still carries the place it was taken, a serial number or what was cropped away, and cleans it without touching copyright, author or the AI mark.

## How they are tested

On every push, and once a week with the newest releases, each site is built and served by Apache with `.htaccess` switched on. The test opens the home page, a page without `.html` in its address and an address that does not exist. On the Docsify and Slidev sites Chrome opens an inner address as well, and the text of that page has to appear. The VitePress rules, which the Astro ones repeat without the rewriting, were tried on a LiteSpeed server with cPanel too.

MIT licence. Made by [ArabyHost](https://arabyhost.com/en/), web hosting and domains for Egypt and the Arab world. Not a product of cPanel, L.L.C. or of the projects above.
