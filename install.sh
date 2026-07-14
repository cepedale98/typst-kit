#!/usr/bin/env bash
# Install typst-kit into Typst's local package directory (symlink preferred).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NAME="typst-kit"
VERSION="$(sed -n 's/^version = "\(.*\)"/\1/p' "$ROOT/typst.toml" | head -n1)"

if [[ -z "$VERSION" ]]; then
  echo "error: could not read version from typst.toml" >&2
  exit 1
fi

# Ensure local YAML overrides exist (never overwrite existing real files).
ensure_local_yaml() {
  local example="$1"
  local target="$2"
  if [[ ! -f "$target" ]]; then
    cp "$example" "$target"
    echo "created $target (from $(basename "$example")) — edit with your real data"
  fi
}

ensure_local_yaml "$ROOT/myinfo/profile.example.yaml" "$ROOT/myinfo/profile.yaml"
ensure_local_yaml "$ROOT/myinfo/socials.example.yaml" "$ROOT/myinfo/socials.yaml"
ensure_local_yaml "$ROOT/brand/brand.example.yaml" "$ROOT/brand/brand.yaml"

# Resolve Typst data directory
if [[ -n "${XDG_DATA_HOME:-}" ]]; then
  DATA_HOME="$XDG_DATA_HOME"
elif [[ "$(uname -s)" == "Darwin" ]]; then
  DATA_HOME="$HOME/Library/Application Support"
else
  DATA_HOME="$HOME/.local/share"
fi

DEST_DIR="$DATA_HOME/typst/packages/local/$NAME/$VERSION"
PARENT="$(dirname "$DEST_DIR")"
mkdir -p "$PARENT"

if [[ -e "$DEST_DIR" || -L "$DEST_DIR" ]]; then
  rm -rf "$DEST_DIR"
fi

if ln -s "$ROOT" "$DEST_DIR" 2>/dev/null; then
  echo "symlinked $DEST_DIR -> $ROOT"
else
  mkdir -p "$DEST_DIR"
  # Copy package contents (exclude git metadata)
  if command -v rsync >/dev/null 2>&1; then
    rsync -a --exclude '.git' --exclude '.github' "$ROOT/" "$DEST_DIR/"
  else
    cp -a "$ROOT/." "$DEST_DIR/"
    rm -rf "$DEST_DIR/.git" "$DEST_DIR/.github"
  fi
  echo "copied package to $DEST_DIR"
fi

echo
echo "Import in any Typst project (one line):"
echo "  #import \"@local/$NAME:$VERSION\": *"
echo
echo "Remember: myinfo/*.yaml, brand/brand.yaml, and test/ are gitignored — keep real data local."
echo "Test bench: typst compile test/report.typ"
