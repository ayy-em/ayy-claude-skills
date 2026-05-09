# Evgeny's Claudapalooza

Try stuff, break things, have fun.

## TL;DR: symlink into another repo

Sibling folder layout: `new-project/` next to `ayy-claude-skills/`. From **inside** `new-project`:

**cmd.exe** does not run `.sh` files itself — invoke Bash (Git for Windows’ `bash.exe`, or WSL).  
Use **forward slashes** in the script path; **backslashes are mangled** by WSL’s `bash` (you get `No such file or directory` with a broken path like `..ayy-claude-skillsscripts…`).

```bat
bash ../ayy-claude-skills/scripts/symlink.sh
```

If `bash` is not on your `PATH`, use the full path to `Git\bin\bash.exe`, or run the same line from **Git Bash**.

**Git Bash / WSL prompt / macOS / Linux:**

```bash
../ayy-claude-skills/scripts/symlink.sh
```

That adds symlinks for this repo’s `CLAUDE.md`, `agents/`, and `skills/` (skips paths that don’t exist here yet). Optional first arg: destination dir instead of cwd. On Windows you may need **Developer Mode** (Settings → System → For developers) or an elevated shell so symlink creation is allowed.