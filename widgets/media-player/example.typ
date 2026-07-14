/// Standalone media-player widget preview.
///
/// Edit palette:   palette-name + theme on apply-theme ("garden" | "default" | "royal" | "french", light|dark)
/// Edit fonts:     style/tokens/typography.yaml → fonts.handletter
/// Edit widget:    widgets/media-player/widget.typ
///                 (`title`, `artist`, `album`, `progress` 0–1, `duration`, `link`, `cover`)
/// Handletter fonts: typst compile --font-path templates/handletter/fonts widgets/media-player/example.typ
/// Compile:        typst compile --font-path templates/handletter/fonts widgets/media-player/example.typ

#import "@local/typst-kit:0.1.0": apply-theme, media-player

#let kit-palette = "garden"
#let kit-theme = "light"

#set page(width: 14cm, height: auto, margin: 1cm)
#show: apply-theme.with(palette-name: kit-palette, theme: kit-theme)

= media-player

#media-player(
  title: "Track Three",
  artist: "Our Playlist",
  album: "Summer Mix",
  progress: 0.35,
  duration: "3:42",
  link: "https://example.com/playlist",
)
