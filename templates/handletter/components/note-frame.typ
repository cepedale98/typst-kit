#import "../../../style/theme.typ": current-palette
#import "decorations.typ": letter-fonts, with-emoji

/// Bordered notes panel with title integrated into the top edge.
///
/// ```
/// #note-frame(title: "Notes")[Remember to buy flowers.]
/// ```
#let note-frame(
  body,
  title: "Notes",
  width: 100%,
  min-height: 90pt,
  decoration-top: "🎀",
  decoration-bottom: "🧡",
) = context {
  let p = current-palette()
  let stroke-paint = p.border.transparentize(15%)

  block(width: width)[
    #box(width: 100%)[
      #place(top + left, dx: -4pt, dy: -8pt, with-emoji(text(size: 14pt)[#decoration-top]))
      #block(
        width: 100%,
        stroke: 0.9pt + stroke-paint,
        radius: 4pt,
        inset: (top: 16pt, x: 12pt, bottom: 14pt),
        breakable: false,
      )[
        #place(top + center, dy: -24pt)[
          #box(fill: p.background, inset: (x: 8pt, y: 0pt))[
            #text(font: letter-fonts.heading, size: 12pt, fill: p.text-muted)[#title]
          ]
        ]
        #block(width: 100%, height: min-height)[
          #set text(font: letter-fonts.body, size: 11pt, fill: p.text)
          #set par(leading: 0.85em, justify: false)
          #set align(left)
          #body
        ]
        #place(bottom + right, dx: 2pt, dy: 6pt, with-emoji(text(size: 11pt)[#decoration-bottom]))
      ]
    ]
  ]
}
