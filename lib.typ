/// Public API for typst-kit.
///
/// From any project (after `./install.sh`):
/// ```
/// #import "@local/typst-kit:0.1.0": *
/// ```
/// Or import only what you need:
/// ```
/// #import "@local/typst-kit:0.1.0": report, handletter, palette, swatches, mini-calendar
/// ```

#import "style/theme.typ": (
  colors,
  fonts,
  spacing,
  palette,
  apply-theme,
  parse-length,
  swatches,
  list-palettes,
  palette-meta,
  set-palette,
  set-theme-mode,
  current-palette,
  current-swatches,
  swatch-strip,
  resolve-color,
  color-keys,
  color-subkeys,
)
#import "brand/brand.typ": brand, logo, icon
#import "myinfo/info.typ": profile, socials, contact-block, social-icons
#import "templates/report/mod.typ": report, cover, header, footer, toc
#import "templates/handletter/template.typ": (
  handletter,
  with-emoji,
  mark,
  hlink,
  btn-link,
  washi-tape,
  photo-frame,
  photo-placeholder,
  text-with-photo,
  dotted-background,
  letter-fonts,
  resolve-photo-size,
  day-date,
  cite-frame,
  note-frame,
  schedule-list,
  category-list,
  meal-list,
  letter-grid,
  letter-row,
  letter-aside,
  comparison-table,
  progress-bar,
)
#import "widgets/mod.typ": (
  mini-calendar,
  checklist,
  check-item,
  todo-list,
  song-showcase,
  media-player,
  ensure-palette,
)
#import "lib/utils.typ": format-date, soft-pagebreak
