# typst-kit

Personal Typst design system: brand assets, style tokens, color palettes, personal metadata, and reusable report / handletter templates. Targets **Typst 0.15**.

## Quick start

```bash
# 1. Clone this repo
git clone https://github.com/example/typst-kit.git
cd typst-kit

# 2. Create local (gitignored) data files and install as a local package
chmod +x install.sh
./install.sh

# 3. Edit your private copies
#    myinfo/profile.yaml
#    myinfo/socials.yaml
#    brand/brand.yaml
```

In any Typst project on the same machine (including `test/` and folders outside this repo):

```typst
#import "@local/typst-kit:0.1.0": *

#show: report.with(
  title: "My Report",
  author: "Your Name",
  palette: "garden",  // or default | royal | french — one line
  theme: "light",     // or dark — one line; remaps roles + background
  maketitle: true,
  makeoutline: true,
)

= Hello
Body goes here. Shared swatch: #swatches("garden").primary
```

Prefer `#import "@local/typst-kit:0.1.0": *` so you do not depend on `--root` or absolute `/lib.typ` paths. Run `./install.sh` once (symlink); after that the kit resolves from anywhere.

## Layout

| Path | Purpose |
|------|---------|
| `brand/` | Logos, icons, brand metadata |
| `style/palettes/` | Named color palettes (YAML) — add new files here |
| `style/palettes.typ` | Palette registry + `palette` / `swatches` API |
| `style/tokens/` | Typography & spacing tokens |
| `style/theme.typ` | Theme adapter (`#apply-theme`, `#colors`) |
| `myinfo/` | Contact + socials (examples committed; real files local) |
| `widgets/` | Cross-template composites (calendar, todo-list, media-player) |
| `templates/report/` | Report template (`#show: report.with(...)`) |
| `templates/handletter/` | Handwritten letter template (`#show: handletter.with(...)`) |
| `test/` | Local test bench (gitignored) |
| `contextfiles/` | Temporary agent context drop zone (contents gitignored; delete when done) |
| `lib.typ` | Public package entrypoint |

**Data vs logic:** edit YAML for values; import `.typ` adapters from templates. Never import raw YAML from consumer projects.

## Color palettes

Every palette under `style/palettes/` has the **same shape**: exactly **nine** colors (six core + three tint/shade accents) and identical `roles.light` / `roles.dark` keys. Choosing `theme` remaps those roles and sets a light or dark page background.

| Codename | Title | Description |
|----------|-------|-------------|
| `default` | Default | Cool teal / slate / gold |
| `garden` | Garden | Apricot, copper tulip, olive, sunshine, burgundy |
| `royal` | Royal Blue | Mosaic pool blues with gold and terracotta |
| `french` | French Walnut | Dusk bookstore neutrals (walnut, freinacht, smog) |

Always set **both** when creating a document (two lines; everything recolors):

```typst
#let kit-palette = "royal"   // garden | default | royal | french
#let kit-theme = "dark"      // light | dark

#show: report.with(
  palette: kit-palette,
  theme: kit-theme,
  maketitle: true,
)

#let p = palette(name: kit-palette, theme: kit-theme)
#p.primary
#let c = swatches(kit-palette)
#c.primary                 // shared key on every palette
#c.highlight               // accent tint — same key everywhere
#color-subkeys(kit-palette).primary  // optional fancy name, e.g. copper-tulip
#color-keys(kit-palette)
#list-palettes()
```

Shared color `key`s (prefer these): `dark`, `primary`, `secondary`, `accent`, `contrast`, `light`, `highlight`, `deep`, `glow`.  
`subkey` holds palette-specific names (apricot, azurite, …) for labels only.

### Add a palette

1. Create `style/palettes/<name>.yaml` with `name`, `title`, `description`, exactly nine `colors` using the shared `key`s (+ `subkey` display names), and `roles.light` / `roles.dark` (same ten role keys; role values reference shared color keys or `#hex`).
2. Register it in `_sources` inside `style/palettes.typ`.
3. Pass `palette: "<name>"` **and** `theme: "light"|"dark"` to `report` / `handletter` / `apply-theme`.

If you author fewer or more than nine colors, the registry can normalize by mixing neighbors and deriving three accents — prefer shipping exact nines in YAML.

Swatches may include `hex`, `rgb`, and optional `cmyk` (used when `prefer-cmyk: true` for print).

## What is safe to commit

**Safe (committed):**
- `style/palettes/*.yaml` — color palettes
- `style/tokens/*.yaml` — typography / spacing
- `*.example.yaml` — placeholder identity only
- Logos/icons you intend to be public
- Templates, adapters, docs, CI

**Never commit (gitignored):**
- `myinfo/profile.yaml`
- `myinfo/socials.yaml`
- `brand/brand.yaml`
- `test/` — local scratch documents
- `contextfiles/*` — temporary agent context (except `contextfiles/README.md`)

`./install.sh` copies `*.example.yaml` → the real filenames if they are missing. CI does the same with placeholders so previews build without secrets.

## Local package paths

After `./install.sh`, the kit is available as `@local/typst-kit:0.1.0` from:

- Linux: `~/.local/share/typst/packages/local/typst-kit/0.1.0/`
- macOS: `~/Library/Application Support/typst/packages/local/typst-kit/0.1.0/`
- Windows: `%APPDATA%\typst\packages\local\typst-kit\0.1.0\`

The installer prefers a symlink so `git pull` updates the kit immediately.

## Test bench

`test/` is gitignored. After `./install.sh`, compile from anywhere (no `--root` needed):

```bash
./install.sh
typst compile test/report.typ
typst compile --font-path templates/handletter/fonts test/handletter.typ
# or from another directory:
typst compile /path/to/typst-kit/test/report.typ
```

## Widgets

Cross-template composites live under `widgets/` and use kit palettes/fonts. They compile independently (no full template required):

```bash
typst compile widgets/calendar/example.typ
typst compile --font-path templates/handletter/fonts widgets/todo-list/example.typ
typst compile --font-path templates/handletter/fonts widgets/media-player/example.typ
```

| Widget | Names | Source |
|--------|-------|--------|
| Calendar | `mini-calendar` | `widgets/calendar/` |
| Todo list | `todo-list`, `checklist`, `check-item` | `widgets/todo-list/` |
| Media player | `media-player`, `song-showcase` | `widgets/media-player/` |

```typst
#import "@local/typst-kit:0.1.0": apply-theme, mini-calendar, todo-list, media-player
#show: apply-theme.with(palette-name: "garden")
#mini-calendar(date: datetime.today())
```

## Preview the example report

```bash
./install.sh
typst compile templates/report/example.typ
```

## Preview the example handletter

Handwriting fonts ship under `templates/handletter/fonts/` (Patrick Hand, Caveat). Pass that path when compiling:

```bash
./install.sh
typst compile --font-path templates/handletter/fonts templates/handletter/example.typ
```

## Report API

```typst
#show: report.with(
  title: "…",
  author: "…",
  subject: "…",
  semester: "…",
  date: datetime.today(),
  theme: "light",      // or "dark" — remaps roles + page background
  palette: "garden",   // garden | default | royal | french
  media: "print",      // or "screen"
  maketitle: true,
  makeoutline: true,
  show-contact: true,
  prefer-cmyk: false,  // true → use CMYK when a swatch defines it
)
```

## Handletter API

```typst
#import "@local/typst-kit:0.1.0": handletter, day-date, checklist, note-frame

#show: handletter.with(
  to: "…",
  from: none,            // default: myinfo profile.name
  date: datetime.today(),
  salutation: "My dearest",
  closing: "Yours always",
  theme: "light",
  palette: "garden",
  media: "print",
  dotted: true,          // dotted paper background
  show-logo: false,
  letter: true,          // false → planner page (no greeting/signature)
  debug-layout: false,   // true → stroke letter-grid cells while editing
  prefer-cmyk: false,
)
```

Defaults: justified body paragraphs; centered headings and letter chrome.

**Letter helpers:** `mark`, `photo-frame`, `photo-placeholder`, `text-with-photo`, `washi-tape`, `hlink`, `btn-link`, `with-emoji`.

**Layout:** `letter-grid`, `letter-row`, `letter-aside` (invisible grids; dashed when `debug-layout: true`).

**Media / data:** `comparison-table`, `progress-bar`, `media-player` / `song-showcase`.

**Photo frame:** `orientation` (`portrait` / `landscape` / `square`), `size` (`sm` / `md` / `lg`), `w` / `h` / `aspect`, `fit` (`cover` / `contain`). `text-with-photo` accepts `photo-side: "left" | "right"`.

**Planner elements** (template-local under `templates/handletter/components/`; calendar / todo / media live in `widgets/`):

| Helper | Purpose |
|--------|---------|
| `day-date` | Large month/day header with optional icons |
| `cite-frame` | Soft quote / cite panel |
| `mini-calendar` | Compact month grid with highlighted day (`widgets/calendar`) |
| `todo-list` / `checklist` / `check-item` | Paper checklist card (`widgets/todo-list`) |
| `note-frame` | Bordered notes box with titled edge |
| `schedule-list` | Time-anchored schedule rows |
| `category-list` / `meal-list` | Highlighter section titles + dash bullets |
| `media-player` / `song-showcase` | Decorative player card (`widgets/media-player`) |

## License

MIT — see [LICENSE](LICENSE).
