/// Packaged handletter demo.
///
/// Palette / theme: edit `kit-palette` and `kit-theme` below (two lines).
/// Templates resolve chrome via shared semantic roles from the selected palette.
/// Compile: typst compile --font-path templates/handletter/fonts templates/handletter/example.typ

#import "@local/typst-kit:0.1.0": (
  handletter,
  mark,
  photo-frame,
  photo-placeholder,
  text-with-photo,
  with-emoji,
  hlink,
  btn-link,
  day-date,
  cite-frame,
  mini-calendar,
  checklist,
  note-frame,
  schedule-list,
  category-list,
  letter-grid,
  letter-row,
  comparison-table,
  progress-bar,
  song-showcase,
)

#let kit-palette = "garden"   // garden | default | royal | french
#let kit-theme = "light"      // light | dark

#let page-date = datetime(year: 2026, month: 7, day: 12)

#show: handletter.with(
  to: "Alex",
  from: "Jordan",
  date: page-date,
  salutation: "My dearest",
  closing: "Yours always",
  palette: kit-palette,
  theme: kit-theme,
  media: "print",
  dotted: true,
  show-logo: false,
  letter: true,
  debug-layout: false,
)

// ---- Letter body with photo ----
#text-with-photo(
  ratio: (1fr, auto),
  photo-side: "right",
  [
    I keep thinking about the afternoon we spent under the apricot trees —
    how the light caught your smile and made the whole world feel
    #mark[softly lit from within]. That day sits in my pocket like a smooth
    stone I turn over whenever I need to remember what warmth feels like.

    #v(0.6em)
    #with-emoji[There is no grand adventure here — only the quiet certainty that
    loving you is the truest thing I know. 💌]
  ],
  photo-frame(
    photo-placeholder(orientation: "portrait", size: "md", label: "shared-moment.jpg"),
    orientation: "portrait",
    size: "md",
    rotate-deg: -3deg,
    caption: "always you",
  ),
)

#v(0.8em)

Wherever this letter finds you, know that my heart is already leaning toward
yours. If you want the playlist from that evening:
#hlink("https://example.com/playlist")[our song list] — track three still
undoes me every time.

#v(0.8em)

#song-showcase(
  // Widget: widgets/media-player/widget.typ — also `#media-player`
  title: "Track Three",
  artist: "Our Playlist",
  album: "Apricot Afternoons",
  progress: 0.42,
  duration: "3:42",
  link: "https://example.com/playlist",
)

#v(0.6em)
#align(center)[
  #btn-link("https://example.com/playlist")[Open full playlist]
  #h(8pt)
  #btn-link("https://example.com/gear-list", style: "outline")[Trip notes]
]

#v(1em)

#progress-bar(0.65, label: "Days until we meet again", show-percent: true)

#v(1em)

// ---- Planner strip ----
#cite-frame[
  I can be both grounded and growing. I don't need to have it all
  figured out to move forward.
]

#v(10pt)

#letter-grid(
  columns: (1fr, auto),
  gutter: 14pt,
  day-date(date: page-date, icon: "☀", accent: "🐚"),
  // Widget: widgets/calendar/widget.typ
  mini-calendar(date: page-date),
)

#v(12pt)

#letter-row(
  gutter: 12pt,
  note-frame(title: "Wish")[Save me the window seat.],
  note-frame(title: "Plan")[Friday dinner, soft light.],
  note-frame(title: "Keep")[Your laugh on repeat.],
)

#v(12pt)

#comparison-table(
  headers: ("Trait", "Morning", "Evening"),
  rows: (
    ("Light", "Apricot", "Burgundy"),
    ("Mood", "Quiet", "Warm"),
    ("Drink", "Coffee", "Cocoa"),
  ),
  caption: "A small map of our ordinary days",
)

#v(12pt)

#letter-grid(
  columns: (1fr, 1fr),
  gutter: 16pt,
  [
    #schedule-list((
      (time: "07:00", text: "Wake up gently"),
      (time: "08:00", text: "Coffee + morning pages"),
      (time: "12:30", text: "Lunch outside"),
      (time: "18:30", text: "Cook dinner together"),
    ))

    #v(10pt)

    #category-list(
      title: "Meal Plan",
      sections: (
        (name: "Breakfast", items: ("Overnight oats", "Peach + yogurt")),
        (name: "Dinner", items: ("Roasted veggie pasta", "Garlic bread")),
      ),
    )
  ],
  [
    // Widget: widgets/todo-list/widget.typ — also `#todo-list`
    #checklist((
      (
        title: "For us",
        items: (
          (text: "Buy flowers for the table", done: false),
          (text: "Print the trip photos", done: true),
          (text: "Save a table for Friday", done: false),
        ),
      ),
    ))

    #v(12pt)

    #note-frame(title: "Notes")[
      Progress over perfection. Leave the phone in another room during
      morning pages — and save me the last square of chocolate.
    ]
  ],
)
