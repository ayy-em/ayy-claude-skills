#!/usr/bin/env bash
# Symlink this repo's CLAUDE.md, agents/, and skills/ into another project.
#
# Usage (from the destination repo, e.g. D:\Python\new-project):
#   ../ayy-claude-skills/scripts/symlink.sh
#
# Or pass the destination directory explicitly:
#   ../ayy-claude-skills/scripts/symlink.sh /d/Python/new-project
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source_root="$(cd "$script_dir/.." && pwd)"
dest="$(cd "${1:-.}" && pwd)"

items=(CLAUDE.md agents skills)

for name in "${items[@]}"; do
  src="$source_root/$name"
  if [[ ! -e "$src" ]]; then
    echo "skip (missing in skills repo): $name" >&2
    continue
  fi

  dst="$dest/$name"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    echo "error: $dst exists and is not a symlink; remove or move it first." >&2
    exit 1
  fi

  ln -sfn "$src" "$dst"
  printf 'linked %s -> %s\n' "$dst" "$src"
done
