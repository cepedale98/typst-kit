#import "../../../style/theme.typ": current-palette
#import "decorations.typ": letter-fonts

/// Soft quote / cite frame with rounded peach-tinted panel.
///
/// ```
/// #cite-frame[I can be both grounded and growing.]
/// ```
#let cite-frame(
  body,
  width: 100%,
  inset: (x: 14pt, y: 12pt),
  decoration: none,
) = context {
  let p = current-palette()
  block(width: width)[
    #if decoration != none {
      align(right, move(dx: -4pt, dy: 6pt, decoration))
    }
    #block(
      width: 100%,
      fill: p.background-alt,
      stroke: 0.6pt + p.border.transparentize(30%),
      radius: 8pt,
      inset: inset,
    )[
      #set text(font: letter-fonts.heading, size: 13pt, fill: p.text, style: "italic")
      #set align(center)
      #set par(leading: 0.9em, justify: false)
      #body
    ]
  ]
}
