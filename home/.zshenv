# Always loaded (interactive and non-interactive zsh).

[[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

# uv / user-local binaries
export PATH="$HOME/.local/bin:$PATH"
