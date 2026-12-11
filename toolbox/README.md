# Toolbox — the CTF tool library

A catalog of every CTF tool on this machine, by category: what it does,
whether it's installed, whether it's GUI or CLI, and how to launch it.

- `LIBRARY.html` — browsable version (dark theme)
- `LIBRARY.md` — same content for the terminal
- `build-library.sh` — the generator

## Regenerating

After installing (or removing) tools, run:

```sh
./build-library.sh
```

It re-checks every tool against the live system (`pacman -Q`, `command -v`)
and rewrites both files. Nothing is hand-edited — the catalog in the
script is the single source of truth.

## Adding tools to the catalog

Append a line to `CATALOG` in `build-library.sh`:

```
Name|check|Category|GUI or CLI|launch command|one-line description
```

`check` is either a pacman package name or `cmd:executable` for tools
installed outside pacman (release binaries, jars, pip).
