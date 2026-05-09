#!/usr/bin/env bash
# Symlink this repo's CLAUDE.md, agents/, and skills/ into another project.
#
# Usage (from the destination repo, e.g. D:\Python\new-project):
#   ../ayy-claude-skills/scripts/symlink.sh
# From cmd.exe calling WSL/Git bash, use forward slashes in the path (not backslashes).
#
# Or pass the destination directory explicitly:
#   ../ayy-claude-skills/scripts/symlink.sh /d/Python/new-project
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source_root="$(cd "$script_dir/.." && pwd)"
dest="$(cd "${1:-.}" && pwd)"
dest_claude="$dest/.claude"

# CLAUDE.md goes in the repo root; agents/ and skills/ go under .claude/
declare -A items
items["CLAUDE.md"]="$dest/CLAUDE.md"
items["agents"]="$dest_claude/agents"
items["skills"]="$dest_claude/commands"

mkdir -p "$dest_claude"

# On Windows (Git Bash / MSYS2), ln -s doesn't create real symlinks; use PowerShell instead.
is_windows=false
case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) is_windows=true ;; esac

make_symlink() {
  local src="$1" dst="$2"
  if $is_windows; then
    local win_src win_dst
    win_src="$(cygpath -w "$src")"
    win_dst="$(cygpath -w "$dst")"
    powershell.exe -NoProfile -Command "
      if (Test-Path -LiteralPath '$win_dst') { (Get-Item -LiteralPath '$win_dst' -Force).Delete() }
      New-Item -ItemType SymbolicLink -Path '$win_dst' -Target '$win_src' | Out-Null
    "
  else
    ln -sfn "$src" "$dst"
  fi
}

for name in "${!items[@]}"; do
  src="$source_root/$name"
  if [[ ! -e "$src" ]]; then
    echo "skip (missing in skills repo): $name" >&2
    continue
  fi

  dst="${items[$name]}"
  # On Windows, bash's -L doesn't reliably detect Windows symlinks; the PowerShell
  # path in make_symlink handles removal itself, so only guard on non-Windows.
  if ! $is_windows && [[ -e "$dst" && ! -L "$dst" ]]; then
    echo "error: $dst exists and is not a symlink; remove or move it first." >&2
    exit 1
  fi

  make_symlink "$src" "$dst"
  printf 'linked %s -> %s\n' "$dst" "$src"
done
