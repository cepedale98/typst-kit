#import "../../style/theme.typ": current-palette, fonts, parse-length, set-palette, set-theme-mode

#let _month-days = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31)

#let _is-leap(year) = {
  calc.rem(year, 400) == 0 or (calc.rem(year, 4) == 0 and calc.rem(year, 100) != 0)
}

#let _days-in-month(year, month) = {
  if month == 2 and _is-leap(year) { 29 } else { _month-days.at(month - 1) }
}

/// Compact mini-month calendar with one day highlighted.
///
/// Uses the active kit palette (`apply-theme` / `handletter` / optional args).
///
/// ```
/// #mini-calendar(date: datetime(year: 2026, month: 7, day: 30))
/// ```
#let mini-calendar(
  date: datetime.today(),
  highlight-day: auto,
  start-weekday: auto,
  days-in-month: auto,
  week-labels: ("WK", "MO", "TU", "WE", "TH", "FR", "SA", "SU"),
  show-week-numbers: true,
  palette: none,
  theme: none,
) = {
  let body = context {
    let p = current-palette()
    let year = date.year()
    let month = date.month()
    let focus = if highlight-day == auto { date.day() } else { highlight-day }
    let dim = if days-in-month == auto { _days-in-month(year, month) } else { days-in-month }
    let first = datetime(year: year, month: month, day: 1)
    let start = if start-weekday == auto { first.weekday() } else { start-weekday }
    let cell-size = parse-length(fonts.sizes.xs)

    set text(font: fonts.heading, size: cell-size, fill: p.text-muted)

    let headers = if show-week-numbers {
      week-labels
    } else {
      week-labels.slice(1)
    }

    let cells = headers.map(h => align(
      center,
      text(weight: "bold", size: cell-size, fill: p.text-muted)[#h],
    ))

    let d = 1
    let week = 1
    while d <= dim {
      if show-week-numbers {
        cells.push(align(center, text(size: cell-size)[#week]))
      }
      for wd in range(1, 8) {
        if week == 1 and wd < start {
          cells.push([])
        } else if d <= dim {
          let cell = if d == focus {
            box(
              fill: p.border.transparentize(40%),
              stroke: 0.7pt + p.primary,
              radius: 2pt,
              inset: (x: 2pt, y: 1.5pt),
            )[
              #text(fill: p.text, weight: "bold")[#d]
            ]
          } else {
            text(fill: p.text)[#d]
          }
          cells.push(align(center, cell))
          d += 1
        } else {
          cells.push([])
        }
      }
      week += 1
    }

    let cols = if show-week-numbers { 8 } else { 7 }
    block(
      fill: p.background-alt.transparentize(20%),
      radius: 4pt,
      inset: 6pt,
    )[
      #grid(
        columns: (1.35em,) * cols,
        row-gutter: 3.5pt,
        column-gutter: 1.5pt,
        ..cells,
      )
    ]
  }

  if palette != none or theme != none {
    [
      #if palette != none { set-palette(palette) }
      #if theme != none { set-theme-mode(theme) }
      #body
    ]
  } else {
    body
  }
}
