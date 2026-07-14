/// Layout helpers for the handletter template.
/// Invisible grids by default; enable strokes via `debug-layout` on `handletter`.

#import "../../../style/theme.typ": current-palette

#let _debug-layout = state("typst-kit.handletter.debug-layout", false)

#let set-debug-layout(enabled) = _debug-layout.update(enabled)

#let debug-layout-enabled() = _debug-layout.get()

/// Normalize `columns` when given as an integer (N equal `1fr` tracks).
#let _normalize-columns(columns) = {
  if type(columns) == int {
    (1fr,) * columns
  } else {
    columns
  }
}

/// Flexible page grid. Strokes appear only when debugging.
///
/// ```
/// #letter-grid(columns: 3, ..(a, b, c))
/// #letter-grid(columns: (1fr, auto), gutter: 14pt, left, right)
/// ```
#let letter-grid(
  columns: 2,
  gutter: 12pt,
  row-gutter: auto,
  cell-align: center + top,
  debug: auto,
  width: 100%,
  ..cells,
) = context {
  let p = current-palette()
  let cols = _normalize-columns(columns)
  let show-debug = if debug == auto { debug-layout-enabled() } else { debug }
  let rg = if row-gutter == auto { gutter } else { row-gutter }
  let stroke = if show-debug {
    (
      paint: p.border.transparentize(25%),
      thickness: 0.6pt,
      dash: "dashed",
    )
  } else {
    none
  }

  block(width: width)[
    #set align(center)
    #grid(
      columns: cols,
      column-gutter: gutter,
      row-gutter: rg,
      align: cell-align,
      stroke: stroke,
      inset: if show-debug { 4pt } else { 0pt },
      ..cells.pos(),
    )
  ]
}

/// Equal-width row for N children.
#let letter-row(gutter: 12pt, debug: auto, width: 100%, ..cells) = {
  let items = cells.pos()
  letter-grid(
    columns: items.len(),
    gutter: gutter,
    debug: debug,
    width: width,
    ..items,
  )
}

/// Two-column figure placement: main text + aside, or centered stack.
///
/// `side`: `"left"` | `"right"` | `"center"`
#let letter-aside(
  main,
  aside,
  side: "right",
  ratio: (1fr, auto),
  gutter: 16pt,
  debug: auto,
  width: 100%,
) = {
  if side == "center" {
    block(width: width)[
      #set align(center)
      #main
      #v(gutter)
      #aside
    ]
  } else if side == "left" {
    letter-grid(
      columns: (ratio.at(1), ratio.at(0)),
      gutter: gutter,
      debug: debug,
      width: width,
      aside,
      main,
    )
  } else {
    letter-grid(
      columns: ratio,
      gutter: gutter,
      debug: debug,
      width: width,
      main,
      aside,
    )
  }
}
