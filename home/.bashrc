# Interactive bash fallback (tmux/vim legacy paths should prefer zsh).

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Prefer 1Password SSH agent (same as zsh)
export SSH_AUTH_SOCK="${SSH_AUTH_SOCK:-$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock}"

export EDITOR="${EDITOR:-vim}"
export GIT_EDITOR="$EDITOR"

# Homebrew (Apple Silicon)
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export PATH="$HOME/.local/bin:$HOME/.bin:$PATH"

[[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

# Kiri CLI
case ":$PATH:" in
  *":$HOME/.kiri/bin:"*) ;;
  *) export PATH="$PATH:$HOME/.kiri/bin" ;;
esac

# Completions when present
if [[ -r /opt/homebrew/etc/bash_completion ]]; then
  # shellcheck source=/dev/null
  . /opt/homebrew/etc/bash_completion
fi

# gcloud (ARM Homebrew path)
if [[ -f /opt/homebrew/share/google-cloud-sdk/path.bash.inc ]]; then
  # shellcheck source=/dev/null
  . /opt/homebrew/share/google-cloud-sdk/path.bash.inc
fi
if [[ -f /opt/homebrew/share/google-cloud-sdk/completion.bash.inc ]]; then
  # shellcheck source=/dev/null
  . /opt/homebrew/share/google-cloud-sdk/completion.bash.inc
fi

if [[ -f "$(brew --prefix 2>/dev/null)/opt/mcfly/mcfly.bash" ]]; then
  # shellcheck source=/dev/null
  . "$(brew --prefix)/opt/mcfly/mcfly.bash"
fi

[[ -f "$HOME/.bash_aliases" ]] && source "$HOME/.bash_aliases"

# Simple prompt (no heavy git hooks)
PS1='\u@\h \w\$ '
