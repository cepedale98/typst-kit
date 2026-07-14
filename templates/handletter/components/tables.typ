#import "../../../style/theme.typ": current-palette
#import "decorations.typ": letter-fonts

/// Handwritten comparison table with soft header and centered cells.
///
/// ```
/// #comparison-table(
///   headers: ("Trait", "Us", "Them"),
///   rows: (("Warmth", "High", "Soft"),),
/// )
/// ```
#let comparison-table(
  headers: (),
  rows: (),
  caption: none,
  width: 100%,
) = context {
  let p = current-palette()
  let cols = headers.len()
  assert(cols > 0, message: "comparison-table needs at least one header")

  let header-cells = headers.map(h => {
    set text(font: letter-fonts.heading, size: 12pt, fill: p.text, weight: "bold")
    align(center, h)
  })

  let body-cells = ()
  for row in rows {
    assert(row.len() == cols, message: "row length must match headers")
    for cell in row {
      body-cells.push({
        set text(font: letter-fonts.body, size: 11pt, fill: p.text)
        align(center, [#cell])
      })
    }
  }

  block(width: width)[
    #set align(center)
    #table(
      columns: (1fr,) * cols,
      stroke: 0.6pt + p.border.transparentize(20%),
      inset: 8pt,
      fill: (_, y) => if y == 0 {
        p.background-alt
      } else if calc.odd(y) {
        p.background.transparentize(40%)
      } else {
        none
      },
      align: center + horizon,
      ..header-cells,
      ..body-cells,
    )
    #if caption != none {
      v(6pt)
      text(font: letter-fonts.heading, size: 11pt, fill: p.text-muted)[#caption]
    }
  ]
}
