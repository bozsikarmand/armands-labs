# armands-labs — labs.armands.dev

**Experiments & demos gyűjtemény** az armands-ökoszisztémához: a kísérletek
keretoldala (bar projekt, késésfigyelő, Neumann archívum, státuszoldal).

Statikus **Hugo** oldal, ugyanaz a Monokai-alapú design rendszer
(`armands-ui` CSS-másolattal), EN/HU. Deploy: Cloudflare Pages
(Workers Static Assets) – lásd `wrangler.toml`.

## Struktúra

- `config/_default/` – Hugo config (EN default, HU második)
- `content/{en,hu}/_index.md` – főoldal front matter
- `data/{en,hu}/experiments.json` – a kísérlet-kártyák (itt szerkeszted!)
- `themes/hugo-theme-armands-labs/` – layout + i18n
- `static/assets/` – armands-ui.css + oldalspecifikus main.css, ikonok, scriptek
- `assets/icons/` – Iconoir SVG-k (`resources.Get` tölti be)

## Kísérlet hozzáadása

1. `data/en/experiments.json` + `data/hu/experiments.json` – új objektum:
   `id`, `title`, `summary`, `tags`, `links.live`, `links.details`
2. `hugo` build – ennyi, a kártya megjelenik mindkét nyelven.

## Fejlesztés

```bash
hugo server
# vagy a gyökérbeli serve.sh indítja a 8005-ös porton
```

## Deploy

```bash
hugo --destination public --baseURL https://labs.armands.dev
npx wrangler deploy --domain labs.armands.dev
```

A custom domain csatolása egyszeri művelet volt (`--domain` flag, a
wrangler.toml `routes`-bejegyzés önmagában nem csatolta); a további
deployok simán `npx wrangler deploy`-dal mennek, a domain csatolva marad.
