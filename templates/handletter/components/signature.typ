#import "../../../style/theme.typ": palette as resolve-palette, parse-length, fonts
#import "../../../myinfo/info.typ": profile
#import "decorations.typ": letter-fonts

/// Closing phrase + sign-off name (centered).
#let signature(
  closing: "Yours always",
  from: none,
  theme: "light",
  palette: "garden",
) = {
  let p = resolve-palette(name: palette, theme: theme)
  let name = if from != none {
    from
  } else {
    profile.at("name", default: none)
  }

  v(1.5em)
  align(center)[
    #text(
      font: letter-fonts.body,
      size: parse-length(fonts.sizes.lg),
      fill: p.text,
      closing + ",",
    )
    #v(0.6em)
    #if name != none {
      text(
        font: letter-fonts.heading,
        size: parse-length(fonts.sizes.at("2xl")),
        fill: p.primary,
        name,
      )
    }
  ]
}
