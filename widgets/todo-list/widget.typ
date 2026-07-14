#import "../../style/theme.typ": current-palette, fonts, parse-length, set-palette, set-theme-mode
#import "../_theme.typ": letter-fonts

#let _mark(body, color: none) = context {
  let p = current-palette()
  let fill = if color != none { color } else { p.accent.transparentize(45%) }
  box(highlight(fill: fill, extent: 2pt, radius: 2pt)[#body])
}

/// Single checklist row: empty or checked circle + label.
#let check-item(label, done: false) = context {
  let p = current-palette()
  let mark-box = if done {
    box(
      width: 11pt,
      height: 11pt,
      stroke: 1pt + p.primary,
      radius: 50%,
      inset: 0pt,
    )[
      #align(center + horizon, text(size: 8pt, fill: p.text, weight: "bold")[✓])
    ]
  } else {
    box(
      width: 11pt,
      height: 11pt,
      stroke: 1pt + p.primary.transparentize(20%),
      radius: 50%,
    )
  }
  grid(
    columns: (14pt, 1fr),
    column-gutter: 6pt,
    align(horizon, mark-box),
    align(horizon, text(
      font: letter-fonts.body,
      size: parse-length(fonts.sizes.base),
      fill: p.text,
    )[#label]),
  )
}

/// Paper-style todo / checklist card with titled sections.
///
/// Aliases: `todo-list` (preferred) and `checklist` (legacy).
#let checklist(
  sections,
  width: 100%,
  clip: true,
  palette: none,
  theme: none,
) = {
  let body = context {
    let p = current-palette()

    block(
      width: width,
      fill: p.background-alt,
      stroke: 0.7pt + p.border.transparentize(35%),
      radius: 6pt,
      inset: (top: 14pt, rest: 12pt),
      clip: clip,
    )[
      #place(top + right, dx: -6pt, dy: -10pt, text(
        font: (letter-fonts.body, letter-fonts.emoji),
        size: parse-length(fonts.sizes.lg),
      )[📎])

      #for (i, section) in sections.enumerate() {
        if i > 0 { v(10pt) }
        _mark(
          text(
            font: letter-fonts.heading,
            size: parse-length(fonts.sizes.lg),
            fill: p.text,
          )[#section.title],
          color: p.border.transparentize(25%),
        )
        v(6pt)
        for item in section.items {
          let label = if type(item) == dictionary {
            item.at("text", default: item.at("label", default: ""))
          } else {
            item
          }
          let done = if type(item) == dictionary {
            item.at("done", default: false)
          } else {
            false
          }
          check-item(label, done: done)
          v(4pt)
        }
      }

      #place(bottom + right, dx: 2pt, dy: 2pt, polygon(
        fill: p.background,
        stroke: 0.5pt + p.border.transparentize(40%),
        (0pt, 14pt),
        (14pt, 14pt),
        (14pt, 0pt),
      ))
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

#let todo-list = checklist
