/// Local test bench for typst-kit (gitignored).
/// One-time setup:  ./install.sh
/// Compile anywhere: typst compile test/report.typ
///
/// Palette / theme: edit the two lines below only.
/// Shared swatch keys (every palette): dark primary secondary accent contrast
///   light highlight deep glow — prefer these over color-subkeys() fancy names.
/// Edit fonts:    style/tokens/typography.yaml → fonts.*
/// Edit spacing:  style/tokens/spacing.yaml
/// Edit brand:    brand/brand.yaml + brand/logos/
/// Chrome alone:  #import "@local/typst-kit:0.1.0": cover, header, footer, toc
///
/// Same import works from any project outside this repo.

#import "@local/typst-kit:0.1.0": *

#let kit-palette = "garden"   // garden | default | royal | french
#let kit-theme = "light"      // light | dark

#show: report.with(
  title: "Typst Kit Capability Report",
  author: "Test Bench",
  subject: "Design System Validation",
  semester: "Local",
  date: datetime.today(),
  palette: kit-palette,
  theme: kit-theme,
  media: "print",
  maketitle: true,
  makeoutline: true,
  show-contact: true,
)

= Overview

This document exercises the `typst-kit` package from the local `test/` bench.
Every palette exposes *exactly nine* shared usage keys plus optional display
`subkey`s. Change `kit-palette` / `kit-theme` above to recolor the whole doc.

Registered palettes: #list-palettes().map(n => raw(n)).join(", ", last: ", and ").

```typst
#let kit-palette = "royal"
#let kit-theme = "dark"
#show: report.with(palette: kit-palette, theme: kit-theme, …)
#let c = swatches(kit-palette)
#c.primary  // same key on garden, royal, french, default
```

= Palettes (uniform API)

#let role-names = (
  "primary",
  "secondary",
  "accent",
  "background",
  "background-alt",
  "text",
  "text-muted",
  "border",
  "link",
  "code-bg",
)

#let role-grid(name, theme-mode) = {
  let roles = palette(name: name, theme: theme-mode)
  grid(
    columns: (1fr, 1fr),
    column-gutter: 0.8em,
    row-gutter: 0.5em,
    ..role-names.map(rn => stack(
      spacing: 3pt,
      block(
        width: 100%,
        height: 0.95cm,
        fill: roles.at(rn),
        radius: 3pt,
        stroke: 0.4pt + roles.border,
      ),
      text(size: 7.5pt, fill: roles.text-muted, rn),
    )),
  )
}

#for name in list-palettes() {
  let meta = palette-meta(name)
  let title = meta.at("title", default: name)
  let keys = color-keys(name)
  let s = swatches(name)
  let sk = color-subkeys(name)

  heading(level: 2, title + " (`" + name + "`)")
  text(fill: palette(name: name, theme: "light").text-muted, meta.description)
  v(0.6em)

  heading(level: 3, outlined: false)[Nine shared keys]
  swatch-strip(name, height: 1.5cm)
  v(0.5em)

  table(
    columns: (1.4cm, auto, 1fr, auto),
    stroke: 0.4pt + palette(name: name, theme: "light").border,
    inset: 5pt,
    fill: (_, y) => {
      let r = palette(name: name, theme: "light")
      if calc.odd(y) { r.background-alt } else { r.background }
    },
    table.header([*Swatch*], [*Key*], [*Subkey*], [*Slot*]),
    ..keys
      .enumerate()
      .map(((i, key)) => (
        box(width: 100%, height: 0.75cm, fill: s.at(key), radius: 2pt),
        raw(key),
        text(size: 8pt, sk.at(key)),
        text(
          size: 8pt,
          fill: palette(name: name, theme: "light").text-muted,
          if i < 6 { "core" } else { "accent" },
        ),
      ))
      .flatten(),
  )

  v(0.7em)
  heading(level: 3, outlined: false)[Roles · light]
  role-grid(name, "light")
  v(0.7em)
  heading(level: 3, outlined: false)[Roles · dark]
  role-grid(name, "dark")
  [#divider]
  v(0.4em)
}

= Typography & components

This page uses `kit-palette` / `kit-theme`. Headings use the semantic `primary`
role; chrome uses `current-palette()` shared role keys — swap the palette line
above and everything recolors.

```typst
#let kit-palette = "garden"
#let kit-theme = "light"
#show: report.with(palette: kit-palette, theme: kit-theme, maketitle: true)
#swatches(kit-palette).primary
```

== Lists and emphasis

- Primary callouts use shared key *primary*
- Secondary structure uses *secondary*
- Accents land on *accent* / *highlight*
- Deep contrast from *dark* / *contrast*

+ Numbered steps still pick up theme text color
+ Links resolve through the `link` role: #link("https://typst.app")[typst.app]

== Gradient (Oklab)

Blend across shared keys (works for any `kit-palette`):

#let c = swatches(kit-palette)
#block(
  width: 100%,
  height: 1.4cm,
  radius: 4pt,
  fill: gradient.linear(
    c.dark,
    c.primary,
    c.secondary,
    c.accent,
    c.light,
    c.highlight,
    space: oklab,
  ),
)

= Default palette (compat)

The legacy flat `#colors` map still exposes the *default* light roles for older
call sites:

#box(fill: colors.primary, inset: 6pt, radius: 2pt, text(fill: white, "colors.primary"))
#h(0.5em)
#box(fill: colors.accent, inset: 6pt, radius: 2pt, text(fill: luma(20%), "colors.accent"))

= Adding another palette

1. Create `style/palettes/<name>.yaml` with the nine shared `key`s (+ `subkey` labels) and `roles.light` / `roles.dark`
2. Register it in `style/palettes.typ` → `_sources`
3. Point `kit-palette` / `kit-theme` (or `palette:` / `theme:`) at the new name

= Conclusion

If this PDF renders nine shared-key chips for every palette, with light and dark
role grids, the kit palette path is healthy.
