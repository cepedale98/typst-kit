#import "../../../style/theme.typ": palette as resolve-palette, fonts, parse-length

/// Table of contents page.
#let toc(
  depth: 2,
  theme: "light",
  palette: "default",
  title: "Contents",
) = {
  let p = resolve-palette(name: palette, theme: theme)

  show heading: set align(center)
  show heading: set text(fill: p.primary)
  show outline.entry: set block(spacing: 1.1em)

  heading(level: 1, outlined: false, title)
  v(1em)
  outline(depth: depth, indent: 1.5em)
}
