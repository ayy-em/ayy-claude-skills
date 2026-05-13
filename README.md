# Evgeny's Claudapalooza

Try stuff, break things, have fun.

## TL;DR: reuse CLAUDE.md / agents / skills / commands in another repo

Sibling folders: `new-project/` next to `ayy-claude-skills/`. Resulting layout in the **destination** repo:

- `CLAUDE.md` at the repo root  
- `agents/`, `skills/`, and `commands/` as `.claude/agents`, `.claude/skills`, and `.claude/commands`

`CLAUDE.md` imports the reusable skill rule files from `.claude/skills`, so they load automatically after linking. Commands stay in `.claude/commands` and are invoked as commands.

### Windows (cmd.exe) — recommended

Uses **directory junctions** (`mklink /J`) and a **hard link** for `CLAUDE.md` — usually **no Administrator / Developer Mode**. `CLAUDE.md` must live on the **same drive** as the destination repo (hard-link limit).

```bat
..\ayy-claude-skills\scripts\symlink.cmd
```

Optional arg: destination directory (default: current directory).

### macOS / Linux / WSL

```bash
../ayy-claude-skills/scripts/symlink.sh
```

Use **forward slashes** if you invoke this through **cmd → bash** (e.g. WSL); backslashes in the path get mangled.

**Git Bash on Windows** runs the same logic as `symlink.cmd` (no extra setup).

## What's included

### Skills

| Skill | Description |
|-------|-------------|
| `code-style` | Python style rules — ruff, uv, naming, project structure |
| `dependencies` | Third-party dependency management via Context7 MCP and uv |
| `task-workflow` | Assess task complexity and pick a simple or thorough workflow |
| `terminal` | Shell preferences per OS (cmd.exe on Windows, zsh on macOS) |

### Commands

| Command | Description |
|---------|-------------|
| `impeccable` | Design, critique, polish, and ship production-grade frontend interfaces |
| `emil-design-eng` | Emil Kowalski's philosophy on UI polish, animations, and component craft |

### Agents

None yet.

---

### Why not plain `.sh` + symlinks on Windows?

Classic symlinks often need elevation or Developer Mode. Junctions + hard links avoid that. If you **cannot** share a drive for `CLAUDE.md`, copy that file once or keep an eye on a small sync script — hard links cannot span volumes.

### Other approaches (if you outgrow links)

- **Git submodule** or **subtree** of this repo under `.claude/` — versioned, works everywhere, heavier workflow.  
- **One-way sync** (`robocopy` / `rsync` in a task) — no links; good if policies block junctions.  
- **Copy this repo’s paths in CI** — reproducible, no local links.
