/// Shared helpers for standalone widget previews and embeds.
#import "../style/theme.typ": (
  fonts,
  parse-length,
  set-palette,
  set-theme-mode,
  current-palette,
  apply-theme,
)

/// Handwriting faces from `style/tokens/typography.yaml`.
#let letter-fonts = fonts.handletter

/// Ensure active palette state (call before widgets that use `current-palette`).
#let ensure-palette(name: "garden", theme: "light") = {
  set-palette(name)
  set-theme-mode(theme)
}
