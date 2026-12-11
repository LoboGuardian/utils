# nano configuration

nano reads `/etc/nanorc` and then `~/.nanorc`. Every option below exists in
nano 9 (checked against `man nanorc`); an unknown option makes nano print an
error at startup.

## Quick setup

[`scripts/nano_settings.sh`](../scripts/nano_settings.sh) writes the
recommended `~/.nanorc`. It is safe to run again: the file is rewritten, never
appended to, and a different existing file is kept as
`~/.nanorc.bak-<date>`.

```bash
scripts/nano_settings.sh --dry-run   # print the file it would write
scripts/nano_settings.sh             # write it
```

## What each option does

| Option | Effect |
|--------|--------|
| `set linenumbers` | Line numbers in the left margin |
| `set softwrap` | Wrap long lines on screen instead of scrolling sideways |
| `set atblanks` | With `softwrap`, break lines at spaces/tabs instead of mid-word |
| `set autoindent` | New lines start with the previous line's indentation |
| `set indicator` | Scrollbar on the right showing the viewport's position |
| `set minibar` | One-line bar at the bottom (name, position, state) instead of the title bar |
| `set speller "hunspell"` | Spell checker used by `^T` |

## Optional extras

| Option | Effect |
|--------|--------|
| `set constantshow` | Always show the cursor position on the status bar |
| `set stateflags` | Show state flags (indent, mark, soft-wrap…) in the top-right corner |
| `set mouse` | Click to place the cursor, double-click to set the mark (Shift+drag still selects text) |
| `set backup` | When saving, keep the previous version as `<file>~` |

Two options often suggested elsewhere do not exist in nano 9 and only
produce startup errors: `set highlight` and `set titlebar`. `set showcursor`
exists but is not a position display: it shows the cursor in the file browser
and help viewer for braille users.

## Syntax highlighting

Fedora's `/etc/nanorc` already includes every bundled syntax file. On a
system where it does not, add this to `~/.nanorc`:

```
include "/usr/share/nano/*.nanorc"
```

## Key bindings

Bindings take a key, a function and a menu:

```
bind ^S savefile main
bind ^Q exit all
```

`^S` already saves in nano 9; rebinding is only needed for other keys.
