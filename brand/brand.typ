/// Brand adapter: logos and brand metadata.

#let brand = yaml("brand.yaml")

#let _logo-paths = (
  full-color: "logos/logo-full-color.svg",
  "full": "logos/logo-full-color.svg",
  color: "logos/logo-full-color.svg",
  "mono-light": "logos/logo-mono-light.svg",
  light: "logos/logo-mono-light.svg",
  "mono-dark": "logos/logo-mono-dark.svg",
  dark: "logos/logo-mono-dark.svg",
)

/// Render a brand logo by variant name.
#let logo(variant: "full-color", width: 4cm, ..args) = {
  let path = if brand.at("logos", default: none) != none {
    brand.logos.at(variant, default: _logo-paths.at(variant))
  } else {
    _logo-paths.at(variant)
  }
  image(path, width: width, ..args)
}

/// Render a custom icon from brand/icons by stem name (e.g. "mark" -> icons/mark.svg).
#let icon(name, width: 1em, ..args) = {
  image("icons/" + name + ".svg", width: width, ..args)
}
