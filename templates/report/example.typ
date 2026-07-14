/// Packaged report demo.
///
/// Palette / theme (two lines in a real doc):
///   #let kit-palette = "garden" | "default" | "royal" | "french"
///   #let kit-theme = "light" | "dark"
/// Templates use shared role keys via the selected palette/theme.
/// Compile:       typst compile templates/report/example.typ

#import "@local/typst-kit:0.1.0": report

#let kit-palette = "garden"
#let kit-theme = "light"

#show: report.with(
  title: "Sample Report",
  author: "Jane Doe",
  subject: "Design Systems",
  semester: "Spring 2026",
  date: datetime(year: 2026, month: 7, day: 10),
  palette: kit-palette,
  theme: kit-theme,
  media: "print",
  maketitle: true,
  makeoutline: true,
  show-contact: true,
)

= Introduction

This document demonstrates the `typst-kit` report template. It is compiled from
placeholder example data only — no real personal information is included.

== Purpose

The kit centralizes brand assets, style tokens, color palettes, and personal
metadata so other Typst projects can import a consistent look without redefining
styling each time.

== How to use

```typst
#import "@local/typst-kit:0.1.0": *
#show: report.with(title: "My Doc", author: "Me", palette: "garden", theme: "light", maketitle: true)
```

= Design tokens

Typography and spacing live in YAML under `style/tokens/`. Color palettes live
under `style/palettes/` and are exposed through `style/palettes.typ`. Templates
import adapters, never raw YAML.

= Conclusion

Replace the example YAML files with your local copies, run `./install.sh`, and
start writing reports against `@local/typst-kit:0.1.0`.
