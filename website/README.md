# Website showcase

Static marketing and showcase site for **Animal Crossing UI**, built with plain
HTML, CSS and JavaScript and deployed to Cloudflare.

The site bundles:

- `index.html` — landing page with real screenshots, an interactive theme
  playground, components catalog, code examples and documentation links.
- `/demo/` — the live Flutter Web example app (built from `example/`).
- `/storybook/` — the live Widgetbook catalog (built from `storybook/`).

## Develop

```bash
bash website/build.sh --skip-flutter
python3 -m http.server 8780 --directory website/dist
```

For the full build with live Flutter apps and base hrefs:

```bash
bash website/build.sh
```

## Deploy (Cloudflare Workers static assets)

```bash
bash website/build.sh
(cd website && wrangler deploy)
```

The Worker serves `website/dist` at `https://animal-crossing-ui.sazardev.stream/`.
The design is intentionally flat and solid: Animal Crossing-inspired parchment,
mint and sunny colors, leaf motifs, patterned paper and chunky layered shadows.
