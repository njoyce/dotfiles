#!/bin/sh -e

# Bootstrap a new Mac, then install and link this repo.

if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
  echo "Install Xcode Command Line Tools, then re-run this script."
  exit 1
fi

if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [ -x /usr/local/bin/brew ]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
fi

brew update
brew install git go-task

DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dev/njoyce/dotfiles}"

if [ ! -d "$DOTFILES_DIR/.git" ]; then
  git clone git@github.com:njoyce/dotfiles.git "$DOTFILES_DIR"
fi

cd "$DOTFILES_DIR"
task setup
