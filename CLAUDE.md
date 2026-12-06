# armands-labs
Hugo site for labs.armands.dev: frame page for experiments/demos (bar project, latency monitor, Neumann archive, status page), EN/HU.

## Commands
- Dev: `hugo server` (or `serve.sh` on port 8005 if present); build: `hugo --destination public --baseURL https://labs.armands.dev`.
- Deploy: `npx wrangler deploy` (custom domain already attached; no `--domain` needed again).

## Architecture
- `config/_default/`; theme `themes/hugo-theme-armands-labs/` (layouts + i18n); `content/{en,hu}/_index.md`.
- Experiment cards come from `data/{en,hu}/experiments.json`: add one object (`id`, `title`, `summary`, `tags`, `links.live`, `links.details`) in BOTH languages, then rebuild.
- `static/assets/stylesheets/main.css` is the site CSS. Shared UI (design layer `armands-ui.css`, shared JS, Iconoir icons + `icon.html`, flags, favicons, fonts, nav/footer/social partials) comes from the `armands-ui` git submodule at `themes/armands-ui` (`theme = [site theme, "armands-ui"]`); edit it in the armands-ui repo, then `git submodule update --remote themes/armands-ui` and commit the pointer. Nav/footer are driven by `config/_default/menus.toml` + `[params.armandsUI]`. After cloning: `git submodule update --init`.

## Gotchas
- Neumann/bar archives are intentionally different; do not unify them with the design layer.
- Shared ecosystem rules (armands-ui design layer, responsiveness, icons, CSP, visual tests) are in AGENTS.md (Hungarian); read it before UI changes.
- Licence: code MIT, content all rights reserved (`LICENSE`); footer licence line via `[params.armandsUI.footer] license`. Hungarian name order: "Bozsik Armand Viktor" (`[hu.params.armandsUI.footer] owner`).
