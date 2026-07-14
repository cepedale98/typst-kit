#import "../../style/theme.typ": current-palette, fonts, parse-length, set-palette, set-theme-mode
#import "../_theme.typ": letter-fonts

#let _progress-bar(value, height: 6pt, fill: none) = context {
  let p = current-palette()
  let amount = calc.max(0.0, calc.min(1.0, float(value)))
  let bar-fill = if fill != none { fill } else { p.primary }
  block(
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
}

#let _cover-placeholder(size: 72pt) = context {
  let p = current-palette()
  block(
    width: size,
    height: size,
    fill: p.primary.transparentize(75%),
    radius: 6pt,
    stroke: 0.5pt + p.border.transparentize(40%),
  )[
    #align(center + horizon, text(
      font: letter-fonts.body,
      size: parse-length(fonts.sizes.sm),
      fill: p.text-muted,
    )[cover])
  ]
}

#let _btn-link(url, body) = context {
  let p = current-palette()
  link(url)[
    #box(
      fill: none,
      stroke: 0.8pt + p.primary,
      radius: 4pt,
      inset: (x: 10pt, y: 5pt),
    )[
      #text(
        font: letter-fonts.body,
        size: parse-length(fonts.sizes.sm),
        fill: p.primary,
        weight: "bold",
      )[#body]
    ]
  ]
}

/// Decorative media-player card (not real audio playback).
///
/// Aliases: `media-player` (preferred) and `song-showcase` (legacy).
#let song-showcase(
  title: "Untitled",
  artist: none,
  album: none,
  progress: 0.0,
  duration: none,
  cover: none,
  link: none,
  width: 320pt,
  palette: none,
  theme: none,
) = {
  let body = context {
    let p = current-palette()
    let cover-body = if cover != none {
      cover
    } else {
      _cover-placeholder(size: 72pt)
    }

    block(width: width)[
      #set align(center)
      #block(
        width: 100%,
        fill: p.background-alt,
        stroke: 0.7pt + p.border.transparentize(25%),
        radius: 10pt,
        inset: 12pt,
      )[
        #grid(
          columns: (72pt, 1fr),
          column-gutter: 12pt,
          align: (center + horizon, left + horizon),
          block(
            width: 72pt,
            height: 72pt,
            radius: 6pt,
            clip: true,
            stroke: 0.5pt + p.border.transparentize(40%),
          )[#cover-body],
          [
            #set align(left)
            #text(
              font: letter-fonts.heading,
              size: parse-length(fonts.sizes.xl),
              fill: p.text,
            )[#title]
            #if artist != none {
              linebreak()
              text(
                font: letter-fonts.body,
                size: parse-length(fonts.sizes.base),
                fill: p.text-muted,
              )[#artist]
            }
            #if album != none {
              linebreak()
              text(
                font: letter-fonts.body,
                size: parse-length(fonts.sizes.sm),
                fill: p.text-muted,
              )[#album]
            }
          ],
        )

        #v(10pt)

        #text(
          font: (letter-fonts.body, letter-fonts.emoji),
          size: parse-length(fonts.sizes.lg),
          fill: p.primary,
        )[
          ⏮  #h(10pt)  ▶  #h(10pt)  ⏭
        ]

        #v(8pt)

        #_progress-bar(progress, height: 6pt, fill: p.primary)

        #if duration != none {
          v(2pt)
          align(right, text(
            font: letter-fonts.body,
            size: parse-length(fonts.sizes.sm),
            fill: p.text-muted,
          )[#duration])
        }

        #if link != none {
          v(8pt)
          _btn-link(link)[Open track]
        }
      ]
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

#let media-player = song-showcase
