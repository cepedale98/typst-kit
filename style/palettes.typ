/// Extensible color-palette registry.
///
/// Every palette YAML has exactly 9 `colors` with:
/// - `key` — shared usage name (identical across all palettes): dark, primary,
///   secondary, accent, contrast, light, highlight, deep, glow
/// - `subkey` — optional fancy display name (apricot, azurite, …)
/// - `hex` / `rgb` / `cmyk`
///
/// Prefer shared `key`s in documents and templates so swapping
/// `palette: "garden"` → `palette: "royal"` recolors everything.
///
/// ```
/// #let kit-palette = "royal"
/// #let kit-theme = "dark"
/// #show: report.with(palette: kit-palette, theme: kit-theme, …)
/// #let c = swatches(kit-palette)
/// #c.primary   // shared key — works for every palette
/// #c.highlight
/// ```

/// Registry of palette YAML sources. Append new entries here.
#let _sources = (
  default: yaml("palettes/default.yaml"),
  garden: yaml("palettes/garden.yaml"),
  royal: yaml("palettes/royal.yaml"),
  french: yaml("palettes/french.yaml"),
)

#let _color-count = 9
#let _core-count = 6

/// Shared usage keys — same on every palette YAML (order matters).
#let _shared-keys = (
  "dark",
  "primary",
  "secondary",
  "accent",
  "contrast",
  "light",
  "highlight",
  "deep",
  "glow",
)

#let _role-keys = (
  "primary",
  "secondary",
  "accent",
  "background",
  "background-alt",
  "text",
  "text-muted",
  "border",
  "link",
  "code-bg",
)

/// Convert a CMYK component list `[c, m, y, k]` (0–100) to a Typst color.
#let _cmyk-from(components) = {
  let pct(n) = float(n) * 1%
  cmyk(pct(components.at(0)), pct(components.at(1)), pct(components.at(2)), pct(components.at(3)))
}

/// Resolve a swatch dictionary or hex string to an `rgb` / `cmyk` color.
#let resolve-color(value, prefer-cmyk: false) = {
  if type(value) == color {
    value
  } else if type(value) == str {
    rgb(value)
  } else if type(value) == dictionary {
    if prefer-cmyk and "cmyk" in value {
      _cmyk-from(value.cmyk)
    } else if "hex" in value {
      rgb(value.hex)
    } else if "rgb" in value {
      let r = value.rgb
      rgb(r.at(0), r.at(1), r.at(2))
    } else {
      panic("swatch needs hex, rgb, or cmyk")
    }
  } else {
    panic("unsupported color value: " + repr(value))
  }
}

#let _color-to-hex(c) = {
  let comps = c.components(alpha: false).map(x => calc.round(float(x) * 255))
  "#"
    + str(comps.at(0), base: 16).pad-start(2, pad: "0")
    + str(comps.at(1), base: 16).pad-start(2, pad: "0")
    + str(comps.at(2), base: 16).pad-start(2, pad: "0")
}

/// Mix entry toward white; keep / set shared key + subkey.
#let _lighten-entry(entry, t, key: none, subkey-suffix: "-light") = {
  let c = resolve-color(entry)
  let mixed = color.mix((c, 100% - t * 100%), (white, t * 100%), space: oklab)
  let base-sub = entry.at("subkey", default: entry.at("key", default: "mix"))
  (
    key: if key != none { key } else { str(entry.key) + subkey-suffix },
    subkey: str(base-sub) + subkey-suffix,
    hex: _color-to-hex(mixed),
  )
}

#let _darken-entry(entry, t, key: none, subkey-suffix: "-deep") = {
  let c = resolve-color(entry)
  let mixed = color.mix((c, 100% - t * 100%), (black, t * 100%), space: oklab)
  let base-sub = entry.at("subkey", default: entry.at("key", default: "mix"))
  (
    key: if key != none { key } else { str(entry.key) + subkey-suffix },
    subkey: str(base-sub) + subkey-suffix,
    hex: _color-to-hex(mixed),
  )
}

#let _mid-entry(a, b, key: "mid", subkey: "mid") = {
  let mixed = color.mix((resolve-color(a), 50%), (resolve-color(b), 50%), space: oklab)
  (key: key, subkey: subkey, hex: _color-to-hex(mixed))
}

/// Reduce/expand toward 6 cores, then add highlight/deep/glow accents with shared keys.
#let _normalize-colors(entries) = {
  let list = entries
  while list.len() < _core-count {
    let next = (list.at(0),)
    for i in range(1, list.len()) {
      next.push(_mid-entry(list.at(i - 1), list.at(i), key: "mix-" + str(i), subkey: "mix-" + str(i)))
      next.push(list.at(i))
    }
    list = next
    if list.len() > _core-count {
      let step = (list.len() - 1) / (_core-count - 1)
      list = range(_core-count).map(i => list.at(calc.min(list.len() - 1, calc.round(i * step))))
    }
  }
  if list.len() > _core-count {
    let step = (list.len() - 1) / (_core-count - 1)
    list = range(_core-count).map(i => list.at(calc.min(list.len() - 1, calc.round(i * step))))
  }
  // Assign shared keys to six cores if they don't already match.
  let core-keys = _shared-keys.slice(0, _core-count)
  list = range(_core-count).map(i => {
    let e = list.at(i)
    (
      key: core-keys.at(i),
      subkey: e.at("subkey", default: e.at("key", default: core-keys.at(i))),
      hex: if "hex" in e { e.hex } else { _color-to-hex(resolve-color(e)) },
    )
  })
  let deep-e = list.at(0)
  let brand = list.at(calc.min(1, list.len() - 1))
  let warm = list.at(calc.min(3, list.len() - 1))
  list + (
    _lighten-entry(brand, 0.22, key: "highlight"),
    _darken-entry(warm, 0.15, key: "deep"),
    _lighten-entry(deep-e, 0.25, key: "glow", subkey-suffix: "-glow"),
  )
}

/// Validate and return the ordered 9-color entry array for a palette.
#let _color-entries(name) = {
  assert(name in _sources, message: "unknown palette '" + name + "'; known: " + repr(_sources.keys()))
  let raw = _sources.at(name)
  assert("colors" in raw, message: "palette '" + name + "' missing colors array")
  let entries = raw.colors
  let normalized = if entries.len() == _color-count {
    entries
  } else {
    _normalize-colors(entries)
  }
  assert(
    normalized.len() == _color-count,
    message: "palette '" + name + "' must resolve to "
      + str(_color-count)
      + " colors, got "
      + str(normalized.len()),
  )
  let seen = (:)
  for (i, entry) in normalized.enumerate() {
    assert("key" in entry, message: "color entry missing key in palette '" + name + "'")
    let expected = _shared-keys.at(i)
    assert(
      entry.key == expected,
      message: "palette '"
        + name
        + "' color["
        + str(i)
        + "] key must be '"
        + expected
        + "', got '"
        + str(entry.key)
        + "'",
    )
    assert(not (entry.key in seen), message: "duplicate color key '" + entry.key + "' in '" + name + "'")
    seen.insert(entry.key, true)
  }
  normalized
}

/// Ordered shared usage keys (same for every palette).
#let color-keys(name) = _color-entries(name).map(e => e.key)

/// Fancy display names keyed by shared usage key (`primary` → `copper-tulip`).
#let color-subkeys(name) = {
  let out = (:)
  for entry in _color-entries(name) {
    out.insert(entry.key, entry.at("subkey", default: entry.key))
  }
  out
}

/// Build a dictionary of colors keyed by shared usage names (cross-palette).
#let swatches(name, prefer-cmyk: false) = {
  let entries = _color-entries(name)
  let out = (:)
  for entry in entries {
    out.insert(entry.key, resolve-color(entry, prefer-cmyk: prefer-cmyk))
  }
  out
}

/// Resolve a role value: shared key, hex string, or inline swatch dict.
#let _resolve-role(value, swatch-map, prefer-cmyk: false) = {
  if type(value) == str {
    if value.starts-with("#") {
      rgb(value)
    } else if value in swatch-map {
      swatch-map.at(value)
    } else {
      panic("unknown swatch key or hex '" + value + "'")
    }
  } else {
    resolve-color(value, prefer-cmyk: prefer-cmyk)
  }
}

/// Semantic role palette for documents (`primary`, `text`, …).
/// Pass `theme: "light"` or `"dark"` — remaps roles and document background.
#let palette(name: "default", theme: "light", prefer-cmyk: false) = {
  assert(name in _sources, message: "unknown palette '" + name + "'; known: " + repr(_sources.keys()))
  assert(theme == "light" or theme == "dark", message: "theme must be 'light' or 'dark'")

  let raw = _sources.at(name)
  assert("roles" in raw, message: "palette '" + name + "' missing roles")
  assert(theme in raw.roles, message: "palette '" + name + "' missing roles." + theme)

  let swatch-map = swatches(name, prefer-cmyk: prefer-cmyk)
  let roles = raw.roles.at(theme)
  let out = (:)
  for key in _role-keys {
    assert(key in roles, message: "palette '" + name + "' theme '" + theme + "' missing role '" + key + "'")
    out.insert(key, _resolve-role(roles.at(key), swatch-map, prefer-cmyk: prefer-cmyk))
  }
  out
}

#let list-palettes() = _sources.keys()

#let palette-meta(name) = {
  assert(name in _sources, message: "unknown palette '" + name + "'")
  _sources.at(name)
}

#let _active-palette = state("typst-kit.palette", "default")
#let _active-theme = state("typst-kit.theme", "light")

#let set-palette(name) = {
  assert(name in _sources, message: "unknown palette '" + name + "'")
  _active-palette.update(name)
}

#let set-theme-mode(theme) = {
  assert(theme == "light" or theme == "dark", message: "theme must be 'light' or 'dark'")
  _active-theme.update(theme)
}

#let current-palette(prefer-cmyk: false) = {
  palette(
    name: _active-palette.get(),
    theme: _active-theme.get(),
    prefer-cmyk: prefer-cmyk,
  )
}

/// Active document swatches (shared keys) inside `context { … }`.
#let current-swatches(prefer-cmyk: false) = {
  swatches(_active-palette.get(), prefer-cmyk: prefer-cmyk)
}

/// Swatch strip labeled with shared keys (subkey in smaller type when present).
#let swatch-strip(name, height: 1.6cm, prefer-cmyk: false) = {
  let entries = _color-entries(name)
  let s = swatches(name, prefer-cmyk: prefer-cmyk)
  grid(
    columns: entries.len() * (1fr,),
    column-gutter: 0pt,
    row-gutter: 3pt,
    ..entries.map(e => block(
      width: 100%,
      height: height,
      fill: s.at(e.key),
      stroke: 0.4pt + luma(80%),
    )),
    ..entries.map(e => align(center, {
      text(size: 6.5pt, fill: luma(25%), weight: "bold", e.key)
      let sk = e.at("subkey", default: none)
      if sk != none and sk != e.key {
        linebreak()
        text(size: 5.5pt, fill: luma(45%), sk)
      }
    })),
  )
}
