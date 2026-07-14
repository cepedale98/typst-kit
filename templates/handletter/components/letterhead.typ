#import "../../../style/theme.typ": palette as resolve-palette, parse-length, fonts, spacing
#import "../../../brand/brand.typ": logo, brand
#import "decorations.typ": letter-fonts

/// Format a letter date for display (long month when datetime).
#let _letter-date(date) = {
  if date == none {
    none
  } else if type(date) == datetime {
    date.display("[month repr:long] [day], [year]")
  } else {
    date
  }
}

/// Letterhead: optional brand mark + handwritten date (centered).
#let letterhead(
  date: none,
  theme: "light",
  palette: "garden",
  show-logo: false,
) = {
  let p = resolve-palette(name: palette, theme: theme)
  let date-text = _letter-date(date)

  if show-logo {
    let logo-w = parse-length(brand.at("min-logo-width", default: "4cm"))
    align(center)[
      #let variant = if theme == "dark" { "mono-light" } else { "full-color" }
      #logo(variant: variant, width: logo-w)
      #v(parse-length(spacing.scale.sm) + 0.3em)
    ]
  }

  if date-text != none {
    align(center)[
      #text(
        font: letter-fonts.heading,
        size: parse-length(fonts.sizes.xl),
        fill: p.text-muted,
        date-text,
      )
    ]
    v(parse-length(spacing.scale.lg) - 0.3em)
  }
}
