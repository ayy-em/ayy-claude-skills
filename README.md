# Evgeny's Claudapalooza

Try stuff, break things, have fun.

## TL;DR: symlink into another repo

Sibling folder layout: `new-project/` next to `ayy-claude-skills/`. From **inside** `new-project`, run:

```bash
../ayy-claude-skills/scripts/symlink.sh
```

That adds symlinks for this repo’s `CLAUDE.md`, `agents/`, and `skills/` (skips paths that don’t exist here yet). Optional first arg: destination dir instead of cwd. On Windows you may need Developer Mode or admin so symlinks work.