#import "../../../style/theme.typ": palette as resolve-palette, fonts, spacing, parse-length
#import "../../../brand/brand.typ": logo, brand
#import "../../../lib/utils.typ": format-date

/// Cover / title page for the report template.
#let cover(
  title: none,
  author: none,
  subject: none,
  date: none,
  theme: "light",
  palette: "default",
  show-logo: true,
) = {
  let p = resolve-palette(name: palette, theme: theme)
  let logo-w = parse-length(brand.at("min-logo-width", default: "4cm"))
  let gap-md = parse-length(spacing.scale.md)
  let gap-lg = parse-length(spacing.scale.lg)
  let gap-xl = parse-length(spacing.scale.xl)
  let gap-2xl = parse-length(spacing.scale.at("2xl"))

  align(center + horizon)[
    #if show-logo {
      let variant = if theme == "dark" { "mono-light" } else { "full-color" }
      logo(variant: variant, width: logo-w)
      v(gap-xl)
    }

    #if subject != none {
      text(
        size: parse-length(fonts.sizes.xl),
        fill: p.text-muted,
        weight: "medium",
        subject,
      )
      v(gap-md)
    }

    #if title != none {
      text(
        size: parse-length(fonts.sizes.at("3xl")),
        fill: p.primary,
        weight: "bold",
        title,
      )
      v(gap-lg)
    }

    #if author != none {
      text(size: parse-length(fonts.sizes.lg), fill: p.text, author)
      v(parse-length(spacing.scale.sm))
    }

    #let date-str = format-date(date)
    #if date-str != none {
      text(size: parse-length(fonts.sizes.base), fill: p.text-muted, date-str)
    }

    #if brand.at("tagline", default: none) != none {
      v(gap-2xl)
      text(size: parse-length(fonts.sizes.sm), fill: p.text-muted, brand.tagline)
    }
  ]
}
