/// Decorative helpers for the handletter template.
/// Colors resolve from the active kit palette (set by `handletter` / `apply-theme`).

#import "../../../style/theme.typ": current-palette, palette as resolve-palette, fonts

/// Handwriting faces from `style/tokens/typography.yaml` → `fonts.handletter`.
#let letter-fonts = fonts.handletter

/// Text with emoji font as fallback (keeps handwriting for letters).
#let with-emoji(body) = text(font: (letter-fonts.body, letter-fonts.emoji), body)

/// Soft highlighter stroke behind text.
#let mark(body, color: none, angle: -1deg) = context {
  let p = current-palette()
  let fill = if color != none { color } else { p.accent.transparentize(45%) }
  box(rotate(angle, highlight(fill: fill, extent: 2pt, radius: 2pt)[#body]))
}

/// Underlined handwriting-style hyperlink.
#let hlink(url, body) = context {
  let p = current-palette()
  link(url)[
    #text(fill: p.link, font: letter-fonts.body, weight: "bold")[
      #underline(offset: 2pt, stroke: 0.6pt + p.link)[#body]
    ]
    #text(fill: p.link, size: 8pt)[↗]
  ]
}

/// Pill / outline button-style hyperlink.
///
/// ```
/// #btn-link("https://…")[Open playlist]
/// #btn-link("https://…", style: "outline")[Details]
/// ```
#let btn-link(url, style: "filled", body) = context {
  let p = current-palette()
  let filled = style != "outline"
  link(url)[
    #box(
      fill: if filled { p.primary } else { none },
      stroke: if filled { none } else { 1pt + p.primary },
      radius: 999pt,
      inset: (x: 14pt, y: 6pt),
    )[
      #set text(
        font: letter-fonts.body,
        size: 11pt,
        fill: if filled { white } else { p.primary },
        weight: "bold",
      )
      #body
    ]
  ]
}

/// Decorative rotated strip for photo corners.
#let washi-tape(color: none, w: 34pt, angle: -8deg) = context {
  let p = current-palette()
  let fill = if color != none { color } else { p.border.transparentize(25%) }
  rotate(angle, rect(
    width: w,
    height: 12pt,
    fill: fill.transparentize(25%),
    stroke: none,
  ))
}

#let _orient-base = (
  portrait: (w: 120pt, h: 150pt),
  landscape: (w: 160pt, h: 110pt),
  square: (w: 130pt, h: 130pt),
)

#let _size-scale = (
  sm: 0.75,
  md: 1.0,
  lg: 1.35,
)

/// Resolve photo outer dimensions from orientation / size / aspect / overrides.
#let resolve-photo-size(
  orientation: "portrait",
  size: "md",
  w: none,
  h: none,
  aspect: none,
) = {
  let base = _orient-base.at(orientation, default: _orient-base.portrait)
  let scale = _size-scale.at(size, default: 1.0)
  let bw = base.w * scale
  let bh = base.h * scale

  let width = if w != none { w } else { bw }
  let height = if h != none { h } else { bh }

  if aspect != none {
    if w != none and h == none {
      height = width / aspect
    } else if h != none and w == none {
      width = height * aspect
    } else if w == none and h == none {
      height = width / aspect
    }
  }

  (w: width, h: height)
}

/// Polaroid-style photo frame with flexible sizing.
///
/// ```
/// #photo-frame(img, orientation: "landscape", size: "lg", fit: "cover")
/// #photo-frame(img, w: 200pt, aspect: 16/9)
/// ```
#let photo-frame(
  body,
  orientation: "portrait",
  size: "md",
  w: none,
  h: none,
  aspect: none,
  fit: "cover",
  rotate-deg: -2deg,
  caption: none,
  tape: auto,
) = context {
  let p = current-palette()
  let dims = resolve-photo-size(
    orientation: orientation,
    size: size,
    w: w,
    h: h,
    aspect: aspect,
  )
  let tape-color = if tape == auto {
    p.border
  } else if tape == none {
    none
  } else {
    tape
  }

  let inner = if fit == "contain" {
    box(
      width: dims.w,
      height: dims.h,
      fill: p.background-alt,
      stroke: 0.75pt + p.border,
    )[
      #align(center + horizon, body)
    ]
  } else {
    box(
      width: dims.w,
      height: dims.h,
      fill: p.background-alt,
      stroke: 0.75pt + p.border,
    )[
      #box(width: 100%, height: 100%, clip: true)[#body]
    ]
  }

  align(center, rotate(rotate-deg, reflow: true)[
    #box(
      fill: white,
      stroke: 0.5pt + rgb("#00000015"),
      radius: 2pt,
      inset: 6pt,
    )[
      #inner
      #if caption != none {
        v(4pt)
        align(center)[
          #text(font: letter-fonts.heading, size: 13pt, fill: p.text-muted)[#caption]
        ]
      }
    ]
    #if tape-color != none {
      place(top + center, dy: -8pt, washi-tape(color: tape-color))
    }
  ])
}

/// Tinted placeholder while drafting layouts before real photos.
#let photo-placeholder(
  orientation: "portrait",
  size: "md",
  w: none,
  h: none,
  aspect: none,
  label: "photo.jpg",
  tint: none,
) = context {
  let p = current-palette()
  let dims = resolve-photo-size(
    orientation: orientation,
    size: size,
    w: w,
    h: h,
    aspect: aspect,
  )
  let fill = if tint != none { tint.transparentize(55%) } else { p.secondary.transparentize(55%) }
  box(width: dims.w, height: dims.h, fill: fill)[
    #align(center + horizon)[
      #text(font: "Liberation Sans", size: 8pt, fill: p.text-muted)[🖼 #label]
    ]
  ]
}

/// Text column beside a photo (reserves space so layout stays stable).
/// `photo-side`: `"right"` (default) or `"left"`.
#let text-with-photo(
  text-body,
  photo,
  photo-width: 150pt,
  ratio: (1fr, auto),
  gutter: 16pt,
  photo-side: "right",
) = {
  let cols = if photo-side == "left" {
    (ratio.at(1), ratio.at(0))
  } else {
    ratio
  }
  let cells = if photo-side == "left" {
    (align(top, photo), align(top, text-body))
  } else {
    (align(top, text-body), align(top, photo))
  }
  grid(
    columns: cols,
    column-gutter: gutter,
    ..cells,
  )
}

/// Repeating dot-grid behind page content.
#let dotted-background(
  spacing: 14pt,
  dot-radius: 0.5pt,
  color: none,
  palette: none,
  theme: "light",
) = {
  let fill-color = if color != none {
    color
  } else if palette != none {
    resolve-palette(name: palette, theme: theme).border.transparentize(55%)
  } else {
    rgb("#e4ded2")
  }
  let tile = tiling(size: (spacing, spacing))[
    #place(top + left, circle(radius: dot-radius, fill: fill-color))
  ]
  place(top + left, rect(width: 100%, height: 100%, fill: tile))
}
