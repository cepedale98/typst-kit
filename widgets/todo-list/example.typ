/// Standalone todo-list / checklist widget preview.
///
/// Edit palette:   palette-name + theme on apply-theme ("garden" | "default" | "royal" | "french", light|dark)
/// Edit fonts:     style/tokens/typography.yaml → fonts.handletter
/// Edit widget:    widgets/todo-list/widget.typ (`sections`, item `done` flags)
/// Handletter fonts: typst compile --font-path templates/handletter/fonts widgets/todo-list/example.typ
/// Compile:        typst compile --font-path templates/handletter/fonts widgets/todo-list/example.typ

#import "@local/typst-kit:0.1.0": apply-theme, todo-list

#let kit-palette = "garden"
#let kit-theme = "light"

#set page(width: 14cm, height: auto, margin: 1cm)
#show: apply-theme.with(palette-name: kit-palette, theme: kit-theme)

= todo-list

#todo-list((
  (
    title: "Life & Home",
    items: (
      (text: "Water the plants", done: true),
      (text: "Clear the desk", done: false),
    ),
  ),
  (
    title: "Work",
    items: (
      (text: "Send the notes", done: false),
      (text: "Review the pull request", done: true),
    ),
  ),
))
