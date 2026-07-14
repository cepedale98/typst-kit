/// Standalone calendar widget preview.
///
/// Palette / theme: edit the two lines below.
/// Compile: typst compile widgets/calendar/example.typ

#import "@local/typst-kit:0.1.0": apply-theme, mini-calendar

#let kit-palette = "garden"   // garden | default | royal | french
#let kit-theme = "light"      // light | dark

#set page(width: 12cm, height: auto, margin: 1cm)
#show: apply-theme.with(palette-name: kit-palette, theme: kit-theme)

= mini-calendar

#mini-calendar(date: datetime(year: 2026, month: 7, day: 30))
