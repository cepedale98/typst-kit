/// Local test bench for the handletter template (gitignored with test/).
/// One-time setup:  ./install.sh
/// Compile:
///   typst compile --font-path templates/handletter/fonts test/handletter.typ
///
/// Palette / theme: edit `kit-palette` and `kit-theme` below (two lines).
/// Shared swatch keys: c.dark c.primary c.secondary c.accent c.contrast
///   c.light c.highlight c.deep c.glow  (same on every palette)
/// Prefer shared keys over color-subkeys() fancy names.
/// Edit fonts:    style/tokens/typography.yaml → fonts.handletter (+ --font-path)
/// Edit spacing:  style/tokens/spacing.yaml → page.margin
/// Edit brand:    brand/brand.yaml when show-logo: true
/// Widgets alone:
///   typst compile widgets/calendar/example.typ
///   typst compile --font-path templates/handletter/fonts widgets/todo-list/example.typ
///   typst compile --font-path templates/handletter/fonts widgets/media-player/example.typ
/// Tip: `debug-layout: true` strokes letter-grid cells. Pass `debug: false`
/// on a single grid to hide strokes locally while editing.

#import "@local/typst-kit:0.1.0": (
  handletter,
  mark,
  hlink,
  btn-link,
  with-emoji,
  washi-tape,
  photo-frame,
  photo-placeholder,
  text-with-photo,
  day-date,
  cite-frame,
  mini-calendar,
  checklist,
  check-item,
  note-frame,
  schedule-list,
  category-list,
  meal-list,
  letter-grid,
  letter-row,
  letter-aside,
  comparison-table,
  progress-bar,
  song-showcase,
  soft-pagebreak,
  swatches,
)

#let kit-palette = "royal"   // garden | default | royal | french
#let kit-theme = "dark"      // light | dark

#let page-date = datetime(year: 2026, month: 7, day: 30)
#let c = swatches(kit-palette)

#show: handletter.with(
  to: "Alex",
  from: "Jordan",
  date: page-date,
  salutation: "My dearest",
  closing: "With all my heart",
  palette: kit-palette,
  theme: kit-theme,
  media: "print",
  dotted: true,
  show-logo: false,
  letter: true,
  debug-layout: true,
)

= Handletter capability bench
#v(1em)

This document is intentionally long. It shows how justified letter text,
centered chrome, scrapbook photos, planner widgets, and layout grids can
share a page — side by side, stacked, left/right swapped, and in three-wide
rows. Dashed cell borders mean `debug-layout` is on; use `debug: false` on
any `#letter-grid` to preview the finished look without the guides.

#v(0.5em)

#cite-frame(decoration: with-emoji[⭐])[
  I can be both grounded and growing. I don't need to have it all figured
  out to move forward — especially when your hand is in mine.
]

#v(10pt)

#letter-grid(
  columns: (1.15fr, auto),
  gutter: 18pt,
  [
    #day-date(date: page-date, icon: "☀", accent: "🐚", size: 26pt)
    #v(6pt)
    Today is a soft day for writing: coffee cooling beside the keyboard,
    windows open to the garden, and this letter growing one paragraph at a
    time. The calendar on the right keeps us honest about the date; the
    prose keeps us honest about the feeling.
  ],
  // Widget: widgets/calendar/widget.typ — tweak `date`, `highlight-day`, `show-week-numbers`
  mini-calendar(date: page-date, show-week-numbers: false),
)

#soft-pagebreak()


= Text and photos, three ways

== Photo on the right (default)
#v(1em)
#text-with-photo(
  ratio: (0.5fr, auto),
  photo-side: "left",
  [
    I keep thinking about the afternoon we spent under the apricot trees —
    how the light caught your smile and made the whole world feel
    #mark[softly lit from within]. That day sits in my pocket like a smooth
    stone I turn over whenever I need to remember what warmth feels like.

    #v(0.5em)
    The column on the left is justified letter copy. The frame on the right
    is a scrapbook object: tilted, taped, captioned. They share a row without
    fighting for attention.
  ],
  photo-frame(
    photo-placeholder(
      orientation: "portrait",
      size: "md",
      label: "apricot-light.jpg",
      tint: c.light,
    ),
    orientation: "portrait",
    size: "md",
    rotate-deg: -3deg,
    caption: "always you",
    tape: c.highlight,
  ),
)

#v(1em)

== Photo on the left

#text-with-photo(
  ratio: (1fr, auto),
  photo-side: "left",
  [
    Flip `photo-side` to `"left"` and the same helper mirrors the layout.
    The mittens photo arrives first in the reading order of the grid, then
    the paragraph leans into it — useful when you want the image to greet
    the eye before the words continue the story.

    #v(0.4em)
    Inline links stay handwriting-soft:
    #hlink("https://example.com/playlist")[our song list] and
    #hlink("https://example.com/gear-list")[gear-list.pdf] nest inside the
    sentence without breaking the letter voice.
  ],
  photo-frame(
    photo-placeholder(
      orientation: "portrait",
      size: "sm",
      label: "cocoa-mittens.jpg",
      tint: c.dark,
    ),
    orientation: "portrait",
    size: "sm",
    rotate-deg: 3deg,
    caption: "winter cocoa",
    tape: c.secondary,
    fit: "contain",
  ),
)

#v(1em)

== Centered stack (`letter-aside` with `side: "center"`)

#letter-aside(
  side: "center",
  [
    Sometimes neither left nor right is right — you want the paragraph to
    stand alone, then a figure centered beneath it like a polaroid dropped
    onto the desk. That is `letter-aside(..., side: "center")`.
  ],
  photo-frame(
    photo-placeholder(orientation: "landscape", size: "md", label: "porch-light.jpg", tint: c.accent),
    orientation: "landscape",
    size: "md",
    rotate-deg: -1deg,
    caption: "porch light on",
    tape: c.primary,
  ),
)

#v(0.8em)

Marks and washi can live *inside* running text too:
#mark(color: c.accent.transparentize(40%))[your laugh],
#mark(color: c.highlight.transparentize(35%))[the slow walk home],
#mark(color: c.secondary.transparentize(50%))[the quiet after] —
and a scrap of tape for texture:
#box(baseline: 40%, washi-tape(color: c.highlight, w: 36pt, angle: -10deg))
#box(baseline: 40%, washi-tape(color: c.secondary, w: 32pt, angle: 7deg)).

#soft-pagebreak()

= Three-up rows and mixed cells

A `#letter-row` gives equal columns. Mix prose, notes, and tiny photos in the
same band so the page feels like a journal spread rather than a single column.

#letter-row(
  gutter: 10pt,
  note-frame(title: "Wish")[
    Save me the window seat. Bring the blue mug. Leave the last peach for
    breakfast.
  ],
  [
    #set text(size: 11pt)
    Middle cell is freeform writing: still justified, still soft. You can
    drop a #mark[highlighted phrase] here, or a short checklist without a
    paper card:

    #v(4pt)
    #check-item("Write one true sentence", done: true)
    #v(2pt)
    #check-item("Send the letter", done: false)
  ],
  photo-frame(
    photo-placeholder(orientation: "square", size: "sm", label: "stamp.jpg", tint: c.highlight),
    orientation: "square",
    size: "sm",
    rotate-deg: 4deg,
    caption: "stamp",
    tape: none,
  ),
)

#v(1em)

Unequal columns work too — text-heavy left, tools on the right:

#letter-grid(
  columns: (1.4fr, 1fr),
  gutter: 14pt,
  [
    === What the grids are for

    Invisible grids are the scaffolding. With debug strokes you see where
    cells begin and end; without them, the same structure just looks like
    careful placement. Below, a nested row lives *inside* a cell — grids
    compose.

    #v(0.5em)
    #letter-row(
      debug: false,
      gutter: 8pt,
      btn-link("https://example.com/playlist")[Playlist],
      btn-link("https://example.com/album", style: "outline")[Album],
      btn-link("https://example.com/map", style: "outline")[Map],
    )

    #v(0.6em)
    Nested row above used `debug: false` so the button strip stays clean
    while the outer page still shows guides.
  ],
  [
    #progress-bar(0.75, label: "Letter draft", show-percent: true)
    #v(8pt)
    #progress-bar(0.8, label: "Courage", fill: c.secondary, show-percent: true)
    #v(8pt)
    #progress-bar(0.2, label: "Days until Friday dinner", fill: c.primary, show-percent: true)
  ],
)

#soft-pagebreak()

= Photo sizes and orientations

Presets (`portrait` / `landscape` / `square` × `sm` / `md` / `lg`) and
explicit `w` + `aspect` can sit in one gallery row, then be narrated below.

#letter-row(
  gutter: 8pt,
  photo-frame(
    photo-placeholder(orientation: "portrait", size: "sm", label: "p-sm"),
    orientation: "portrait", size: "sm", rotate-deg: -3deg, caption: "portrait sm",
  ),
  photo-frame(
    photo-placeholder(orientation: "square", size: "sm", label: "sq-sm"),
    orientation: "square", size: "sm", rotate-deg: 8deg, caption: "square sm",
  ),
  photo-frame(
    photo-placeholder(orientation: "landscape", size: "sm", label: "l-sm"),
    orientation: "landscape", size: "sm", rotate-deg: -2deg, caption: "landscape sm",
  ),
)

#v(0.8em)

#letter-grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #photo-frame(
      photo-placeholder(orientation: "portrait", size: "lg", label: "p-lg", tint: c.light),
      orientation: "portrait", size: "lg", rotate-deg: -2deg, caption: "portrait lg", tape: c.highlight,
    )
    #v(6pt)
    Large portraits work as chapter openers: one image, short caption, then
    a full-width paragraph that resumes the letter voice underneath the grid.
  ],
  [
    #photo-frame(
      photo-placeholder(w: 180pt, aspect: 16 / 9, label: "wide-16-9", tint: c.secondary),
      w: 180pt, aspect: 16 / 9, rotate-deg: 1deg, caption: "16:9 custom", tape: c.secondary,
    )
    #v(6pt)
    Custom aspect ratios (`aspect: 16/9`) are for film stills, maps, or any
    wide memory that should not be forced into a polaroid portrait.
  ],
)

#v(0.8em)

#align(left)[
  After the gallery, resume full-width justified prose. The images above are
  decorations; this paragraph is the letter again — no cards, no columns —
  just ink on dotted paper, the way a handwritten page settles when you stop
  arranging and start speaking.
]

#soft-pagebreak()

= Media player, buttons, and asides

== Song card beside a letter column

#letter-aside(
  side: "right",
  [
    Track three still undoes me. I play it while the pasta water comes to a
    boil and somehow the kitchen becomes the mountain trail again — wind,
    laughter, the cheap thermos that tasted like metal and oranges.

    #v(0.5em)
    Use `#song-showcase` / `#media-player` as a decorative player (not real audio).
    Source: `widgets/media-player/widget.typ` — tweak `title`, `artist`, `progress`, `duration`, `link`.
    Pair with `#btn-link` for actions and `#hlink` when the URL should stay
    inside a sentence.
  ],
  // Widget: widgets/media-player/widget.typ (alias: media-player)
  song-showcase(
    title: "Track Three",
    artist: "Our Playlist",
    album: "Apricot Afternoons",
    progress: 0.35,
    duration: "3:42",
    cover: photo-placeholder(w: 72pt, h: 72pt, label: "cover", tint: c.dark),
    link: "https://example.com/playlist",
    width: 270pt,
  ),
)

#v(1em)

== Song card on the left

#letter-aside(
  side: "left",
  [
    Same helper, `side: "left"` — the player leads, the explanation follows.
    This is useful when the media object *is* the point of the page and the
    paragraph is only a caption that grew into sentences.
  ],
  song-showcase(
    title: "Kitchen Window",
    artist: "Unreleased",
    progress: 0.62,
    duration: "2:18",
    link: "https://example.com/demo",
    width: 260pt,
  ),
)

#v(1em)

#align(center)[
  #btn-link("https://example.com/playlist")[Open full playlist]
  #h(8pt)
  #btn-link("https://example.com/album", style: "outline")[See album]
  #h(8pt)
  #btn-link("https://example.com/share", style: "outline")[Share a verse]
]

#v(0.8em)

Centered button rows sit well under a short, centered invitation:

#align(center)[
  #text(font: "Caveat", size: 16pt)[Come listen with me — even from far away.]
]

#soft-pagebreak()

= Comparison tables inside a letter

Tables do not have to look corporate. A small comparison can sit between
two paragraphs like a pressed leaf.

Before the table: I keep making lists of how ordinary days differ from
extraordinary ones, and the difference is usually smaller than I expect.

#v(0.6em)

#comparison-table(
  headers: ("Trait", "Us", "The mountains"),
  rows: (
    ("Warmth", "Your hands", "Sun on snow"),
    ("Sound", "Track three", "Wind in pines"),
    ("Pace", "Slow mornings", "Long descents"),
    ("Light", "Kitchen gold", "Alpine blue"),
  ),
  caption: "A tiny comparison of ordinary miracles",
)

#v(0.6em)

After the table: the grid of words is only a sketch. What I mean is that
home and trail keep trading metaphors until I cannot tell which one taught
me patience first.

#v(1em)

#letter-grid(
  columns: (1fr, 1fr),
  gutter: 14pt,
  comparison-table(
    headers: ("Morning", "Evening"),
    rows: (
      ("Coffee", "Cocoa"),
      ("Pages", "Playlist"),
      ("Errands", "Porch light"),
    ),
    caption: "Two halves of Tuesday",
  ),
  [
    #note-frame(title: "Reading the table")[
      Pair a table with a note frame when you want commentary without
      stuffing the caption. The note can be messy; the table stays neat.
    ]
    #v(8pt)
    Free text under the note stays justified in this cell, so you can keep
    explaining without leaving the column.
  ],
)

#soft-pagebreak()

= Planner spread: schedule, meals, checklists

#letter-grid(
  columns: (1fr, auto),
  gutter: 12pt,
  day-date(date: page-date, icon: "🌿", accent: "🍊", size: 24pt),
  cite-frame[
    Progress over perfection — and over empty to-do circles.
  ],
)

#v(10pt)

#letter-grid(
  columns: (1fr, 1.05fr),
  gutter: 16pt,
  [
    === Schedule
    Times on the left, handwriting on the right — no bullets needed.

    #v(4pt)
    #schedule-list((
      (time: "07:00", text: "Wake up gently — no phone"),
      (time: "07:30", text: "Make coffee + open the windows"),
      (time: "08:00", text: "Morning pages (for you)"),
      (time: "09:30", text: "Deep work block"),
      (time: "12:30", text: "Lunch outside if the light holds"),
      (time: "15:00", text: "Walk + flower market"),
      (time: "18:30", text: "Cook dinner together"),
      (time: "21:00", text: "Read before bed"),
    ))

    #v(10pt)

    === Meals
    #meal-list(
      title: "Meal Plan",
      sections: (
        (name: "Breakfast", items: ("Overnight oats", "Peach + yogurt")),
        (name: "Lunch", items: ("Garden salad wrap", "Iced tea")),
        (name: "Dinner", items: ("Roasted veggie pasta", "Garlic bread")),
        (name: "Snacks", items: ("Almonds", "Dark chocolate — save me one")),
      ),
    )

    #v(6pt)
    #with-emoji[🥧 🥤 🌿]
  ],
  [
    === Checklists
    // Widget: widgets/todo-list/widget.typ — `#todo-list` / `#checklist`; flip item `done` flags
    #checklist((
      (
        title: "Life & Home",
        items: (
          (text: "Water the plants", done: true),
          (text: "Tidy writing desk", done: true),
          (text: "Change bed sheets", done: false),
          (text: "Buy flowers for the table", done: false),
        ),
      ),
      (
        title: "For Alex",
        items: (
          (text: "Print the trip photos", done: true),
          (text: "Save a table for Friday", done: false),
          (text: "Leave a note on the fridge", done: false),
          (text: "Charge the camera", done: false),
        ),
      ),
    ))

    #v(10pt)

    Standalone rows (outside the paper card):
    #v(4pt)
    #check-item("Pack the picnic blanket", done: true)
    #v(3pt)
    #check-item("Write the postcard", done: false)

    #v(12pt)

    #note-frame(title: "Notes")[
      Progress over perfection. Leave the phone in another room during the
      morning pages. Call after lunch if the walk goes long — I will be
      waiting with tea and the last square of chocolate.
    ]
  ],
)

#soft-pagebreak()

= Dense collage: four zones

When a page needs many small objects, use a 2×2 grid and let each cell own
one job: prose, media, list, note.

#letter-grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  row-gutter: 14pt,
  [
    *Zone A — letter voice.* I am still choosing us on ordinary Tuesdays.
    The apricot jam finally set. Your blue mug is on the drying rack. None
    of that is dramatic, and somehow that is the point.
  ],
  [
    #song-showcase(
      title: "Porch Hymn",
      artist: "Us",
      progress: 0.1,
      duration: "4:01",
      width: 100%,
    )
  ],
  [
    #category-list(
      title: "Things I want to tell you",
      sections: (
        (name: "Small", items: ("Jam set", "Mug drying", "Light soft")),
        (name: "Large", items: ("Still choosing us", "Porch light stays on")),
      ),
    )
  ],
  [
    #note-frame(title: "Keep")[
      If this page feels busy, that is intentional — it is a stress test for
      coexistence. In a real letter you would use fewer cells. In this bench
      we use more, on purpose.
    ]
    #v(6pt)
    #align(center)[
      #photo-frame(
        photo-placeholder(orientation: "square", size: "sm", label: "heart", tint: c.highlight),
        orientation: "square", size: "sm", rotate-deg: -4deg, caption: "keep", tape: c.highlight,
      )
    ]
  ],
)

#v(1em)

#letter-row(
  gutter: 10pt,
  progress-bar(0.9, label: "Softness", show-percent: true),
  progress-bar(0.55, label: "Clarity", fill: c.secondary, show-percent: true),
  progress-bar(0.33, label: "Distance", fill: c.dark, show-percent: true),
)

#soft-pagebreak()

= Closing scrap

#category-list(
  title: "Last inventory",
  sections: (
    (
      name: "On the table",
      items: (
        "This letter, nearly finished",
        "A pressed apricot leaf",
        "The playlist paused on track three",
      ),
    ),
    (
      name: "In my chest",
      items: (
        "I am still choosing us, every ordinary Tuesday",
        "Come home when you can — the porch light stays on",
      ),
    ),
  ),
)

#v(0.8em)

#letter-aside(
  side: "center",
  cite-frame[
    Until then — soft light, warm kitchens, and you.
  ],
  align(center)[
    #with-emoji[💌 ☀ 🐚]
    #v(4pt)
    #btn-link("https://example.com/playlist")[One more listen]
  ],
)

#v(1em)

#align(left)[
  End of the capability bench. If the PDF shows dotted paper, justified
  paragraphs, centered titles, dashed debug grids, photos on both sides,
  three-up rows, song cards, tables, progress bars, and planner widgets
  living together without collisions, the handletter template is healthy.
]
