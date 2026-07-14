#import "../../../style/theme.typ": palette as resolve-palette, fonts, spacing, parse-length

/// Running footer with page number.
#let footer(theme: "light", palette: "default") = context {
  let p = resolve-palette(name: palette, theme: theme)
  set text(size: parse-length(fonts.sizes.sm), fill: p.text-muted)
  align(center)[
    #block(height: parse-length(spacing.at("footer-height", default: "2em")))[
      #line(length: 100%, stroke: 0.5pt + p.border)
      #v(parse-length(spacing.scale.xs) + 0.15em)
      #counter(page).display("1")
    ]
  ]
}
