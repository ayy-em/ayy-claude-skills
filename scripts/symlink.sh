#!/usr/bin/env bash
# Symlink this repo's CLAUDE.md, agents/, skills/, and commands/ into another project.
#
# Layout: CLAUDE.md at repo root; agents/, skills/, commands/ under .claude/
#
# Usage (from the destination repo):
#   ../ayy-claude-skills/scripts/symlink.sh
# From cmd.exe on Windows, prefer ../ayy-claude-skills/scripts/symlink.cmd (no admin).
# From cmd.exe calling WSL bash, use forward slashes in the path.
#
# Optional first arg: destination directory (default: cwd)
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source_root="$(cd "$script_dir/.." && pwd)"
dest="$(cd "${1:-.}" && pwd)"
dest_claude="$dest/.claude"

# Git Bash / MSYS: use native Windows junctions + hardlink (no symlinks, no PowerShell)
case "$(uname -s)" in
MINGW* | MSYS* | CYGWIN*)
  win_script=$(cygpath -w "$script_dir/symlink.cmd")
  win_dest=$(cygpath -w "$dest")
  cmd.exe //c "$win_script" "$win_dest"
  exit $?
  ;;
esac

mkdir -p "$dest_claude"

make_symlink() {
  local src=$1 dst=$2
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    echo "error: $dst exists and is not a symlink; remove or move it first." >&2
    exit 1
  fi
  ln -sfn "$src" "$dst"
  printf 'linked %s -> %s\n' "$dst" "$src"
}

if [[ -e "$source_root/CLAUDE.md" ]]; then
  make_symlink "$source_root/CLAUDE.md" "$dest/CLAUDE.md"
else
  echo "skip (missing in skills repo): CLAUDE.md" >&2
fi

if [[ -d "$source_root/agents" ]]; then
  make_symlink "$source_root/agents" "$dest_claude/agents"
else
  echo "skip (missing in skills repo): agents" >&2
fi

if [[ -d "$source_root/skills" ]]; then
  make_symlink "$source_root/skills" "$dest_claude/skills"
else
  echo "skip (missing in skills repo): skills" >&2
fi

if [[ -d "$source_root/commands" ]]; then
  make_symlink "$source_root/commands" "$dest_claude/commands"
else
  echo "skip (missing in skills repo): commands" >&2
fi
