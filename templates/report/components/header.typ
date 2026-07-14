#import "../../../style/theme.typ": palette as resolve-palette, fonts, spacing, parse-length

/// Running header for report pages.
#let header(
  title: none,
  subject: none,
  semester: none,
  theme: "light",
  palette: "default",
) = context {
  let p = resolve-palette(name: palette, theme: theme)
  set text(size: parse-length(fonts.sizes.sm), fill: p.text-muted)

  block(height: parse-length(spacing.at("header-height", default: "2.5em")), {
    stack(
      spacing: parse-length(spacing.scale.xs),
      grid(
        columns: (1fr, auto, 1fr),
        align(left, if semester != none { semester } else { [] }),
        align(center, if subject != none { subject } else { [] }),
        align(right, if title != none { title } else { [] }),
      ),
      v(parse-length(spacing.scale.xs)),
      line(length: 100%, stroke: 1pt + p.border),
    )
  })
}
