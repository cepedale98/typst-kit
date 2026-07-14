/// Theme adapter: loads style tokens and exposes Typst-ready values.

#import "palettes.typ": (
  palette,
  swatches,
  list-palettes,
  palette-meta,
  set-palette,
  set-theme-mode,
  current-palette,
  current-swatches,
  swatch-strip,
  resolve-color,
  color-keys,
  color-subkeys,
)

#let fonts = yaml("tokens/typography.yaml")
#let spacing = yaml("tokens/spacing.yaml")

/// Backward-compatible flat color map (default palette, light + nested `.dark`).
/// Prefer `palette(name: …, theme: …)` for new code.
#let colors = {
  let light = palette(name: "default", theme: "light")
  let dark = palette(name: "default", theme: "dark")
  (
    primary: light.primary,
    secondary: light.secondary,
    accent: light.accent,
    background: light.background,
    background-alt: light.background-alt,
    text: light.text,
    text-muted: light.text-muted,
    border: light.border,
    link: light.link,
    code-bg: light.code-bg,
    dark: dark,
  )
}

/// Parse a Typst length string from YAML (e.g. "11pt", "2.5cm").
#let parse-length(value) = eval(str(value), mode: "code")

/// Apply base document theme (text, page fill, links, code blocks).
#let apply-theme(
  palette-name: "default",
  theme: "light",
  size: none,
  prefer-cmyk: false,
  body,
) = {
  set-palette(palette-name)
  set-theme-mode(theme)

  let p = palette(name: palette-name, theme: theme, prefer-cmyk: prefer-cmyk)
  let text-size = if size == none {
    parse-length(fonts.sizes.base)
  } else {
    size
  }

  set text(
    font: fonts.body,
    size: text-size,
    fill: p.text,
  )
  set page(fill: p.background)
  set par(justify: true, leading: 0.65em)

  show heading: set text(font: fonts.heading, fill: p.primary)
  show heading.where(level: 1): set text(size: parse-length(fonts.sizes.at("2xl")))
  show link: set text(fill: p.link)
  show raw: set text(font: fonts.mono)
  show raw.where(block: false): it => box(
    fill: p.code-bg,
    inset: (x: 3pt, y: 0pt),
    outset: (y: 3pt),
    radius: 2pt,
    it,
  )
  show raw.where(block: true): it => block(
    width: 100%,
    fill: p.code-bg,
    inset: 8pt,
    radius: 4pt,
    it,
  )
  // Typst 0.15 thematic break
  show divider: it => {
    set align(center)
    block(
      width: 40%,
      inset: (y: 0.8em),
      line(length: 100%, stroke: 0.8pt + p.border),
    )
  }

  // State updates must appear in the document tree (not discarded as intermediates).
  [
    #set-palette(palette-name)
    #set-theme-mode(theme)
    #body
  ]
}
