#import "../../style/theme.typ": apply-theme, palette as resolve-palette, fonts, spacing, parse-length
#import "../../myinfo/info.typ": contact-block
#import "../../lib/utils.typ": soft-pagebreak
#import "components/cover.typ": cover
#import "components/header.typ": header
#import "components/footer.typ": footer
#import "components/toc.typ": toc

/// Report template entry point (typst-ori–style API).
///
/// Usage:
/// ```
/// #import "@local/typst-kit:0.1.0": report
/// #show: report.with(title: "…", author: "…", palette: "garden", theme: "light", maketitle: true)
/// ```
#let report(
  media: "print",
  theme: "light",
  palette: "default",
  size: none,
  screen-size: none,
  title: none,
  author: none,
  subject: none,
  semester: none,
  date: none,
  lang: "en",
  region: "US",
  maketitle: false,
  makeoutline: false,
  outline-depth: 2,
  show-logo: true,
  show-contact: false,
  prefer-cmyk: false,
  body,
) = {
  assert(media == "screen" or media == "print", message: "media must be 'screen' or 'print'")
  assert(theme == "light" or theme == "dark", message: "theme must be 'light' or 'dark'")

  let p = resolve-palette(name: palette, theme: theme, prefer-cmyk: prefer-cmyk)
  let text-size = if media == "screen" {
    if screen-size != none { screen-size } else { parse-length(fonts.sizes.base) }
  } else if size != none {
    size
  } else {
    parse-length(fonts.sizes.base)
  }

  let page-margin = if media == "screen" {
    (
      x: parse-length(spacing.page.screen-margin.x),
      y: parse-length(spacing.page.screen-margin.y),
    )
  } else {
    (
      x: parse-length(spacing.page.margin.x),
      y: parse-length(spacing.page.margin.y),
    )
  }

  set document(
    title: if title != none { title } else { "" },
    author: if type(author) == str { (author,) } else if type(author) == array { author } else { () },
  )

  set text(lang: lang, region: region)
  set page(paper: spacing.page.paper, margin: page-margin, fill: p.background)
  set heading(numbering: "1.1")
  set list(indent: 1em)
  set enum(indent: 1em)

  show: apply-theme.with(
    palette-name: palette,
    theme: theme,
    size: text-size,
    prefer-cmyk: prefer-cmyk,
  )

  // Cover page
  if maketitle {
    cover(
      title: title,
      author: author,
      subject: subject,
      date: date,
      theme: theme,
      palette: palette,
      show-logo: show-logo,
    )
    soft-pagebreak()
  }

  // Table of contents
  if makeoutline {
    toc(depth: outline-depth, theme: theme, palette: palette)
    soft-pagebreak()
  }

  counter(page).update(1)

  set page(
    header: header(
      title: title,
      subject: subject,
      semester: semester,
      theme: theme,
      palette: palette,
    ),
    footer: footer(theme: theme, palette: palette),
    numbering: "1",
  )

  if show-contact {
    align(right, text(size: parse-length(fonts.sizes.sm), fill: p.text-muted)[
      #contact-block()
    ])
    v(parse-length(spacing.scale.md))
  }

  body
}
