/// Shared helpers not specific to one template.

/// Format a datetime as YYYY-MM-DD, or return a string as-is.
#let format-date(date) = {
  if date == none {
    none
  } else if type(date) == datetime {
    date.display("[year]-[month]-[day]")
  } else {
    date
  }
}

/// Soft page break that does nothing when already at a page boundary.
#let soft-pagebreak() = pagebreak(weak: true)
