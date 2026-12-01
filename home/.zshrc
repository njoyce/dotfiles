# Interactive zsh.

# Homebrew for non-login interactive shells (Terminal often skips .zprofile).
if [[ -z "${HOMEBREW_PREFIX:-}" && -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="afowler"

# Do not auto-update Oh My Zsh from the network on shell start.
DISABLE_AUTO_UPDATE="true"
DISABLE_UPDATE_PROMPT="true"

# Faster git status in large repos.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# 1Password SSH agent (before OMZ so no competing ssh-agent starts)
export SSH_AUTH_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"

plugins=(git task)

source "$ZSH/oh-my-zsh.sh"

# History hygiene (OMZ sets base options; tighten further)
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
HISTORY_IGNORE="(export *TOKEN*|export *SECRET*|export *PASSWORD*|export *API_KEY*)"

# --- PATH (interactive tools) ---
export PATH="/opt/homebrew/lib/ruby/gems/3.3.0/bin:$PATH"
export PATH="/opt/homebrew/opt/postgresql@17/bin:$PATH"
export PATH="/opt/homebrew/opt/rustup/bin:$PATH"

# --- Tool inits ---
eval "$(mcfly init zsh)"
eval "$(mise activate zsh)"

# gcloud PATH always; completion on first use
if [[ -f /opt/homebrew/share/google-cloud-sdk/path.zsh.inc ]]; then
  source /opt/homebrew/share/google-cloud-sdk/path.zsh.inc
fi
_gcloud_lazy_completion() {
  unset -f _gcloud_lazy_completion gcloud
  source /opt/homebrew/share/google-cloud-sdk/completion.zsh.inc
  gcloud "$@"
}
if [[ -f /opt/homebrew/share/google-cloud-sdk/completion.zsh.inc ]]; then
  gcloud() { _gcloud_lazy_completion "$@" }
fi

[[ -e "${HOME}/.iterm2_shell_integration.zsh" ]] && source "${HOME}/.iterm2_shell_integration.zsh"

# Shared aliases / helpers
[[ -f "$HOME/.bash_aliases" ]] && source "$HOME/.bash_aliases"

# --- Env (non-secret) ---
export USE_GKE_GCLOUD_AUTH_PLUGIN=True
export DOCKER_SCAN_SUGGEST=false
export MCFLY_KEY_SCHEME=vim
export MCFLY_FUZZY=2
export MCFLY_RESULTS_SORT=LAST_RUN
export EDITOR="${EDITOR:-vim}"

# --- Aliases ---
alias agent=cursor-agent
