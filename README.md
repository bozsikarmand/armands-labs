**English** · [Magyar](README.hu.md)

# armands-labs

Index of experiments and demos of the armands ecosystem:
<https://labs.armands.dev>. Static [Hugo](https://gohugo.io) site (English
default, Hungarian second) listing the experiments as cards. It uses the shared
[armands-ui](https://gitlab.com/bozsikarmand/armands-ui) component as a git
submodule, like armands.dev and armands.site. Served by Cloudflare Workers
static assets; there is no Worker script.

**Status:** active; started in November 2026.

## Experiments listed

The cards come from `data/{en,hu}/experiments.json`; each links to the live
demo and to a details page (a project page on armands.dev or a repository).

| Card | Live demo |
|---|---|
| Narrative Pipeline – localisation pipeline for Ink stories in Unity, WebGL demo | <https://narrative.armands.dev> |
| Bar Project – interactive 3D bar visualisation (WebGL, custom shaders) | <https://bar.armands.dev> |
| Késésfigyelő – Budapest transit delay tracker (GTFS-RT) | <https://kesesfigyelo.armands.dev> |
| Neumann archive – static archive of a 2013–14 competition site | <https://neumann.armands.dev> |
| Status page – config-as-code status page for the armands ecosystem | <https://status.armands.dev> |

## Quick start for reviewers

Requirements: Git, Node.js 20+ and npm, on Linux x64/arm64
or macOS (the build script downloads the matching Hugo binary).

```sh
git clone --recursive https://gitlab.com/bozsikarmand/armands-labs.git
cd armands-labs
npm install                 # playwright-core + jpeg-js, for the tests only
npm run build               # pinned Hugo extended -> public/
npm run serve               # http://localhost:1313/en/
npm run setup:browser       # one-off: Playwright's headless Chromium (~100 MB)
npm test                    # visual regression + responsive audit
```

- **Hugo version:** pinned in [`.hugo-version`](.hugo-version) (Dart Sass in
  `.dart-sass-version`). `scripts/with-latest-hugo.sh` downloads exactly that
  version into `.tools/` (checksum-verified, cached) and runs the given
  command with it; every npm script goes through it. A Hugo on your `PATH` is
  not used. Writing `latest` into the file restores the old "newest release"
  behaviour.
- **Forgot `--recursive`?** Run `git submodule update --init --recursive`
  (the build script also does this when `themes/armands-ui` is empty).
- **Tests:** `npm run test:visual` builds into `public-visual/`, serves it on
  `127.0.0.1:8791` and compares screenshots (4 widths × 2 themes per page)
  with the committed baselines in `visual/baseline/`; more than 2% changed
  pixels fails. `npm run test:audit` (port 8792) checks layout invariants
  (no horizontal overflow, header height, menu button, form spacing, tap
  targets) over 16 widths. Run them one at a time. After an intended visual
  change: `npm run test:visual:update`, review the images, commit them.
  The baselines were recorded with the pinned Hugo and Playwright's headless
  Chromium on Linux; other OSes or browsers may render fonts slightly
  differently. `CHROMIUM_PATH=/path/to/chrome` overrides the browser.

### What only works on Cloudflare

- **Deploy:** Cloudflare Workers (static assets only, see
  [`wrangler.toml`](wrangler.toml)). Production build:
  `bash scripts/with-latest-hugo.sh hugo`, then
  `npx wrangler deploy`. The `labs.armands.dev` custom domain was attached
  once with `--domain` and stays attached. The root redirect to `/en/` is
  `static/_redirects`.
- The cards link to the live experiments, which are separate projects.
- **Obstacle game:** `deploy/obstacle/` holds a separate static-assets Worker
  for `obstacle.armands.dev`. `deploy/obstacle/deploy.sh` copies `index.html`,
  `game/` and `assets/` from the multimedia-assignment repository (by default
  next to this repository; `REPO` overrides the path) into
  `deploy/obstacle/site/` (git-ignored) and runs `wrangler deploy`.

## Adding an experiment

1. Add an object to both `data/en/experiments.json` and
   `data/hu/experiments.json`: `id`, `title`, `summary`, `tags`,
   `links.live`, `links.details`.
2. `npm run build`; the card appears in both languages. If the page changes
   visibly, refresh the baselines with `npm run test:visual:update`.

## Structure

| Path | Contents |
|---|---|
| `config/_default/` | Hugo configuration (EN default, HU second), menus |
| `content/{en,hu}/_index.md` | home page front matter |
| `data/{en,hu}/experiments.json` | the experiment cards |
| `themes/hugo-theme-armands-labs/` | layouts and i18n |
| `themes/armands-ui/` | shared UI component (git submodule) |
| `static/assets/stylesheets/` | site-specific CSS on top of the armands-ui layer |
| `visual/` | visual regression runner, responsive audit, baselines |
| `scripts/with-latest-hugo.sh` | pinned Hugo + Dart Sass download and wrapper |
| `deploy/obstacle/` | deploy script and Worker config for the obstacle game |

Contributor notes for the whole armands ecosystem (in Hungarian) are in
[AGENTS.md](AGENTS.md).

## Licence

- **Code** (layouts, styles, scripts, configuration): MIT, see [LICENSE](LICENSE).
- **Content** (texts under `content/`, photos, drawings, other media): all rights reserved by the respective authors; not covered by the MIT licence.

## Author

Armand Viktor Bozsik – <https://armands.dev>
