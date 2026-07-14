#import "../../../style/theme.typ": palette as resolve-palette, parse-length, fonts
#import "decorations.typ": letter-fonts

/// Opening salutation line, e.g. "My dearest Alex,".
#let greeting(
  salutation: "My dearest",
  to: none,
  theme: "light",
  palette: "garden",
) = {
  let p = resolve-palette(name: palette, theme: theme)
  let line = if to != none {
    salutation + " " + str(to) + ","
  } else {
    salutation + ","
  }

  align(center)[
    #text(
      font: letter-fonts.heading,
      size: parse-length(fonts.sizes.at("2xl")),
      fill: p.primary,
      line,
    )
  ]
  v(1em)
}
