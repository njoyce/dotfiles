alias ls='ls -G'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias grep='grep --color=auto'

alias gb='git branch -a -v'
alias gs='git status'
alias gd='git diff'

# Default checkout target is main. Unalias so this wins over OMZ's gco.
unalias gco 2>/dev/null || true
gco() {
  if [ "$#" -eq 0 ]; then
    git checkout main
  else
    git checkout "$@"
  fi
}

# Load env files into the current shell. Only .env / .env.* names.
envup() {
  local file=${1:-.env}
  local base

  base=$(basename "$file")
  case "$base" in
    .env | .env.*) ;;
    *)
      echo "envup: refuse to source '$file' (only .env or .env.*)" >&2
      return 1
      ;;
  esac

  # zsh's `source` searches $PATH unless the path contains a slash.
  case "$file" in
    */*) ;;
    *) file="./$file" ;;
  esac

  if [ ! -f "$file" ]; then
    echo "No $file file found" >&2
    return 1
  fi

  set -a
  # shellcheck disable=SC1090
  . "$file"
  set +a
}
