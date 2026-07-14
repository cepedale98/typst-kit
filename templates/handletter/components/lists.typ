#import "../../../style/theme.typ": current-palette
#import "decorations.typ": letter-fonts, mark

/// Time-anchored schedule list (no bullets — time is the structure).
///
/// `items` is an array of `(time: "07:00", text: "Wake up")` dictionaries
/// or `(time, text)` pairs.
///
/// ```
/// #schedule-list((
///   (time: "07:00", text: "Wake up gently"),
///   (time: "08:00", text: "Coffee + pages"),
/// ))
/// ```
#let schedule-list(items, width: 100%) = context {
  let p = current-palette()
  block(width: width)[
    #for item in items {
      let time = if type(item) == dictionary {
        item.at("time", default: "")
      } else {
        item.at(0)
      }
      let label = if type(item) == dictionary {
        item.at("text", default: item.at("label", default: ""))
      } else {
        item.at(1)
      }
      grid(
        columns: (42pt, 1fr),
        column-gutter: 8pt,
        align(top, text(
          font: letter-fonts.body,
          size: 11pt,
          fill: p.text,
          weight: "bold",
        )[#time]),
        align(top, text(font: letter-fonts.body, size: 11pt, fill: p.text-muted)[#label]),
      )
      v(5pt)
    }
  ]
}

/// Category list with highlighter section titles and dash bullets.
///
/// ```
/// #category-list(
///   title: "Meal Plan",
///   sections: (
///     (name: "Breakfast", items: ("Oatmeal", "Fruit")),
///     (name: "Lunch", items: ("Salad wrap",)),
///   ),
/// )
/// ```
#let category-list(
  title: none,
  sections: (),
  width: 100%,
  mark-color: none,
) = context {
  let p = current-palette()
  let highlight = if mark-color != none { mark-color } else { p.secondary.transparentize(55%) }

  block(width: width)[
    #if title != none {
      mark(
        text(font: letter-fonts.heading, size: 14pt, fill: p.text)[#title],
        color: highlight,
        angle: -1deg,
      )
      v(8pt)
    }
    #for section in sections {
      mark(
        text(font: letter-fonts.body, size: 11pt, fill: p.text, weight: "bold")[#section.name],
        color: highlight,
        angle: 0deg,
      )
      v(4pt)
      for item in section.items {
        text(font: letter-fonts.body, size: 11pt, fill: p.text)[– #item]
        linebreak()
      }
      v(8pt)
    }
  ]
}

/// Alias matching planner "meal plan" naming.
#let meal-list = category-list
