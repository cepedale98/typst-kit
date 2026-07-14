/// Cross-template widgets (composites of kit design elements).
///
/// Standalone previews:
///   typst compile [--font-path templates/handletter/fonts] widgets/calendar/example.typ
///   typst compile [--font-path templates/handletter/fonts] widgets/todo-list/example.typ
///   typst compile [--font-path templates/handletter/fonts] widgets/media-player/example.typ

#import "calendar/widget.typ": mini-calendar
#import "todo-list/widget.typ": checklist, check-item, todo-list
#import "media-player/widget.typ": song-showcase, media-player
#import "_theme.typ": letter-fonts, ensure-palette, apply-theme
