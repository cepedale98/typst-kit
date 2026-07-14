#import "../../../style/theme.typ": current-palette
#import "decorations.typ": letter-fonts

/// Soft progress track with optional label and percent.
///
/// ```
/// #progress-bar(0.65, label: "Days until we meet", show-percent: true)
/// ```
#let progress-bar(
  value,
  label: none,
  show-percent: true,
  fill: none,
  width: 100%,
  height: 10pt,
) = context {
  let p = current-palette()
  let amount = calc.max(0.0, calc.min(1.0, float(value)))
  let bar-fill = if fill != none { fill } else { p.primary }

  block(width: width)[
    #set align(center)
    #if label != none {
      text(font: letter-fonts.heading, size: 12pt, fill: p.text)[#label]
      v(4pt)
    }
    #block(
      width: 100%,
      height: height,
      fill: p.background-alt,
      stroke: 0.5pt + p.border.transparentize(30%),
      radius: height / 2,
      clip: true,
    )[
      #place(left + horizon, block(
        width: 100% * amount,
        height: 100%,
        fill: bar-fill,
        radius: height / 2,
      ))
    ]
    #if show-percent {
      v(3pt)
      text(
        font: letter-fonts.body,
        size: 10pt,
        fill: p.text-muted,
        str(calc.round(amount * 100)) + "%",
      )
    }
  ]
}
