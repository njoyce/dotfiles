# dotfiles

Home directory configs and a Homebrew package list for this machine.

## Prerequisites

- macOS with Xcode Command Line Tools
- [Homebrew](https://brew.sh)
- [go-task](https://taskfile.dev) (`brew install go-task`)

## Bootstrap (new machine)

```sh
./install.sh
```

This installs Homebrew (if needed), `git`, and `go-task`, clones the repo if missing, then runs `task setup`.

## Common tasks

```sh
task setup       # link home/ into ~ and brew bundle
task link        # symlink home/ only
task brew:bundle # install from Brewfile
task brew:dump   # refresh Brewfile from this machine (curated)
task update      # brew update/upgrade, then dump Brewfile
task vim         # vim dirs, jellybeans, Vundle plugins
task finder      # show hidden files in Finder
```

## Layout

- `home/` — files linked into `~`
- `Brewfile` — curated formulae and work casks (not a full machine dump)
- `Taskfile.yml` — all install/link/update tasks
- `scripts/link-files.py` — safe symlink helper
- `scripts/dump-brewfile.py` — regenerates `Brewfile` with exclude/include rules
