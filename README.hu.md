[English](README.md) · **Magyar**

# armands-labs

Az armands ökoszisztéma kísérleteinek és demóinak gyűjtőoldala:
<https://labs.armands.dev>. Statikus [Hugo](https://gohugo.io)-oldal (alapnyelv
az angol, második a magyar), amely kártyákon sorolja fel a kísérleteket. Az
armands.dev-hez és az armands.site-hoz hasonlóan git submodule-ként a közös
[armands-ui](https://gitlab.com/bozsikarmand/armands-ui) komponenst használja.
Cloudflare Workers statikus eszközként fut; Worker-szkript nincs.

**Állapot:** aktív; 2026 novemberében indult.

## A felsorolt kísérletek

A kártyák a `data/{en,hu}/experiments.json`-ból jönnek; mindegyik az élő
demóra és egy részletező oldalra (armands.dev-es projektoldalra vagy repóra)
mutat.

| Kártya | Élő demó |
|---|---|
| Narrative Pipeline – lokalizációs pipeline Ink-történetekhez Unityben, WebGL-demóval | <https://narrative.armands.dev> |
| Bar Project – interaktív 3D bárvizualizáció (WebGL, saját shaderek) | <https://bar.armands.dev> |
| Késésfigyelő – budapesti közlekedési késéskövető (GTFS-RT) | <https://kesesfigyelo.armands.dev> |
| Neumann-archívum – egy 2013–14-es pályázati oldal statikus archívuma | <https://neumann.armands.dev> |
| Státuszoldal – konfigurációként kezelt státuszoldal az armands ökoszisztémához | <https://status.armands.dev> |

## Gyors indulás bírálóknak

Követelmények: Git, Node.js 20+ és npm, Linux x64/arm64-en vagy macOS-en
(a build-szkript a megfelelő Hugo-binárist tölti le).

```sh
git clone --recursive https://gitlab.com/bozsikarmand/armands-labs.git
cd armands-labs
npm install                 # playwright-core + jpeg-js, csak a tesztekhez
npm run build               # rögzített Hugo extended -> public/
npm run serve               # http://localhost:1313/en/
npm run setup:browser       # egyszeri: a Playwright headless Chromiuma (~100 MB)
npm test                    # vizuális regresszió + reszponzív audit
```

- **Hugo-verzió:** a [`.hugo-version`](.hugo-version) rögzíti (a Dart Sasst a
  `.dart-sass-version`). A `scripts/with-latest-hugo.sh` pontosan ezt a
  verziót tölti le a `.tools/` alá (ellenőrzőösszeggel, gyorsítótárazva), és
  azzal futtatja a megadott parancsot; minden npm-szkript ezen megy át. A
  `PATH`-on lévő Hugót nem használja. Ha a fájlba `latest` kerül, visszaáll a
  régi „mindig a legújabb kiadás” viselkedés.
- **Kimaradt a `--recursive`?** Futtasd: `git submodule update --init --recursive`
  (a build-szkript is megteszi, ha a `themes/armands-ui` üres).
- **Tesztek:** az `npm run test:visual` a `public-visual/` alá buildel, a
  `127.0.0.1:8791`-en kiszolgálja, és a képernyőképeket (oldalanként 4
  szélesség × 2 téma) a `visual/baseline/`-ban commitolt alapképekkel veti
  össze; 2%-nál több eltérő pixel hibát jelent. Az `npm run test:audit`
  (8792-es port) elrendezési invariánsokat ellenőriz (nincs vízszintes
  túlcsordulás, fejlécmagasság, menügomb, űrlap-térköz, érintési célok)
  16 szélességen. Egyszerre csak az egyiket futtasd. Szándékos vizuális
  változás után: `npm run test:visual:update`, nézd át a képeket, majd
  commitold őket. Az alapképek a rögzített Hugóval és a Playwright headless
  Chromiumával készültek Linuxon; más rendszeren vagy böngészőben a betűk
  kissé eltérhetnek. A böngészőt a `CHROMIUM_PATH=/útvonal/chrome` írja felül.

### Ami csak Cloudflare-en működik

- **Telepítés:** Cloudflare Workers (csak statikus eszközök, lásd
  [`wrangler.toml`](wrangler.toml)). Éles build:
  `bash scripts/with-latest-hugo.sh hugo`, majd `npx wrangler deploy`. A
  `labs.armands.dev` egyedi domaint egyszer, `--domain` kapcsolóval csatoltuk,
  és csatolva marad. A gyökér `/en/`-re irányítását a `static/_redirects` végzi.
- A kártyák az élő kísérletekre mutatnak; ezek külön projektek.
- **Akadálypálya-játék:** a `deploy/obstacle/` egy külön, statikus eszközös
  Worker az `obstacle.armands.dev`-hez. A `deploy/obstacle/deploy.sh` a
  multimedia-assignment repóból (alapból e repó mellett; az útvonalat a `REPO`
  írja felül) az `index.html`-t, a `game/` és az `assets/` könyvtárat a
  `deploy/obstacle/site/` alá másolja (git-ignorált), majd `wrangler deploy`-t
  futtat.

## Kísérlet hozzáadása

1. Vegyél fel egy objektumot a `data/en/experiments.json`-ba és a
   `data/hu/experiments.json`-ba is: `id`, `title`, `summary`, `tags`,
   `links.live`, `links.details`.
2. `npm run build`; a kártya mindkét nyelven megjelenik. Ha az oldal láthatóan
   változik, frissítsd az alapképeket: `npm run test:visual:update`.

## Szerkezet

| Útvonal | Tartalom |
|---|---|
| `config/_default/` | Hugo-konfiguráció (angol alap, magyar második), menük |
| `content/{en,hu}/_index.md` | a kezdőlap front mattere |
| `data/{en,hu}/experiments.json` | a kísérletkártyák |
| `themes/hugo-theme-armands-labs/` | layoutok és i18n |
| `themes/armands-ui/` | közös UI-komponens (git submodule) |
| `static/assets/stylesheets/` | oldalspecifikus CSS az armands-ui réteg fölött |
| `visual/` | vizuális regressziós futtató, reszponzív audit, alapképek |
| `scripts/with-latest-hugo.sh` | rögzített Hugo + Dart Sass letöltése és wrapper |
| `deploy/obstacle/` | az akadálypálya-játék telepítőszkriptje és Worker-konfigurációja |

A teljes armands ökoszisztémára vonatkozó közreműködői jegyzetek (magyarul) az
[AGENTS.md](AGENTS.md)-ben vannak.

## Licenc

- **Kód** (layoutok, stílusok, szkriptek, konfiguráció): MIT, lásd [LICENSE](LICENSE).
- **Tartalom** (a `content/` alatti szövegek, fotók, rajzok, egyéb média): minden jog a szerzőké; az MIT-licenc nem vonatkozik rá.

## Szerző

Bozsik Armand Viktor – <https://armands.dev>
