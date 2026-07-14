#import "../../../style/theme.typ": current-palette
#import "decorations.typ": letter-fonts, with-emoji

/// Large day/date header for planner-style pages.
///
/// ```
/// #day-date(date: datetime(year: 2026, month: 7, day: 30), icon: "☀", accent: "🐚")
/// ```
#let day-date(
  date: none,
  month: none,
  day: none,
  icon: none,
  accent: none,
  size: 28pt,
) = context {
  let p = current-palette()
  let month-text = if month != none {
    upper(str(month))
  } else if date != none and type(date) == datetime {
    upper(date.display("[month repr:long]"))
  } else {
    ""
  }
  let day-text = if day != none {
    str(day)
  } else if date != none and type(date) == datetime {
    date.display("[day padding:none]")
  } else {
    ""
  }

  let label = if month-text != "" and day-text != "" {
    month-text + ", " + day-text
  } else {
    month-text + day-text
  }

  stack(
    dir: ttb,
    spacing: 4pt,
    if icon != none {
      align(left, with-emoji(text(size: 22pt)[#icon]))
    },
    grid(
      columns: (auto, auto),
      column-gutter: 8pt,
      align(horizon, text(
        font: letter-fonts.heading,
        size: size,
        fill: p.text,
        weight: "bold",
        tracking: 1pt,
        label,
      )),
      if accent != none {
        align(horizon, with-emoji(text(size: 16pt)[#accent]))
      },
    ),
  )
}
