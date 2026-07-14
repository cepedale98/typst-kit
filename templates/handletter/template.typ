#import "../../style/theme.typ": (
  palette as resolve-palette,
  fonts,
  spacing,
  parse-length,
  set-palette,
  set-theme-mode,
)
#import "components/decorations.typ": (
  letter-fonts,
  with-emoji,
  mark,
  hlink,
  btn-link,
  washi-tape,
  photo-frame,
  photo-placeholder,
  text-with-photo,
  dotted-background,
  resolve-photo-size,
)
#import "components/letterhead.typ": letterhead
#import "components/greeting.typ": greeting
#import "components/signature.typ": signature
#import "components/day-date.typ": day-date
#import "components/cite-frame.typ": cite-frame
#import "components/note-frame.typ": note-frame
#import "components/lists.typ": schedule-list, category-list, meal-list
#import "components/layout.typ": (
  letter-grid,
  letter-row,
  letter-aside,
  set-debug-layout,
)
#import "components/tables.typ": comparison-table
#import "components/progress.typ": progress-bar
#import "../../widgets/mod.typ": (
  mini-calendar,
  checklist,
  check-item,
  todo-list,
  song-showcase,
  media-player,
)

/// Handwritten letter / planner page template.
///
/// Letter mode (default) renders letterhead → greeting → body → signature.
/// Set `letter: false` for a free planner page using handletter components.
/// Set `debug-layout: true` to stroke `letter-grid` cells while editing.
///
/// Body paragraphs are justified; headings and chrome default to centered.
#let handletter(
  media: "print",
  theme: "light",
  palette: "garden",
  size: none,
  screen-size: none,
  to: none,
  from: none,
  date: none,
  salutation: "My dearest",
  closing: "Yours always",
  lang: "en",
  region: "US",
  dotted: true,
  show-logo: false,
  letter: true,
  debug-layout: false,
  prefer-cmyk: false,
  body,
) = {
  assert(media == "screen" or media == "print", message: "media must be 'screen' or 'print'")
  assert(theme == "light" or theme == "dark", message: "theme must be 'light' or 'dark'")

  set-palette(palette)
  set-theme-mode(theme)
  set-debug-layout(debug-layout)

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

  let author-name = if from != none { from } else { "" }

  set document(
    title: if to != none { "Letter to " + str(to) } else { "Handletter" },
    author: if author-name != "" { (author-name,) } else { () },
  )

  set text(lang: lang, region: region)
  set page(
    paper: spacing.page.paper,
    margin: page-margin,
    fill: p.background,
    background: if dotted {
      dotted-background(palette: palette, theme: theme)
    } else {
      none
    },
  )

  set text(
    font: letter-fonts.body,
    size: text-size,
    fill: p.text,
  )
  set par(justify: true, leading: 0.85em)

  show heading: it => {
    set text(font: letter-fonts.heading, fill: p.primary)
    set align(center)
    it
  }
  show link: set text(fill: p.link)

  if letter {
    letterhead(
      date: date,
      theme: theme,
      palette: palette,
      show-logo: show-logo,
    )

    greeting(
      salutation: salutation,
      to: to,
      theme: theme,
      palette: palette,
    )
  }

  body

  if letter {
    signature(
      closing: closing,
      from: from,
      theme: theme,
      palette: palette,
    )
  }
}
