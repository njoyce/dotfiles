# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="afowler"

# Case-sensitive completion.
# CASE_SENSITIVE="true"

# Hyphen-insensitive completion (_ and - interchangeable).
# HYPHEN_INSENSITIVE="true"

# DISABLE_AUTO_UPDATE="true"
# DISABLE_UPDATE_PROMPT="true"
# export UPDATE_ZSH_DAYS=13

# DISABLE_MAGIC_FUNCTIONS="true"
# DISABLE_LS_COLORS="true"
# DISABLE_AUTO_TITLE="true"
# ENABLE_CORRECTION="true"
# COMPLETION_WAITING_DOTS="true"

# Faster git status in large repos.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# HIST_STAMPS="yyyy-mm-dd"

# 1Password SSH agent (before OMZ so no competing ssh-agent starts)
export SSH_AUTH_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"

plugins=(git task)

source $ZSH/oh-my-zsh.sh

# --- PATH ---
export PATH="/opt/homebrew/lib/ruby/gems/3.3.0/bin:$PATH"
export PATH="/opt/homebrew/opt/postgresql@17/bin:$PATH"
export PATH="/opt/homebrew/opt/rustup/bin:$PATH"

# --- Build / pkg-config flags (interactive compile helpers) ---
export LDFLAGS="-L/opt/homebrew/opt/ruby/lib -L/opt/homebrew/opt/openssl@3/lib -L/opt/homebrew/opt/unixodbc/lib -L/opt/homebrew/opt/boost/lib -L/opt/homebrew/opt/zlib/lib -L/opt/homebrew/opt/zstd/lib -L/opt/homebrew/opt/simdutf/lib $LDFLAGS"
export CPPFLAGS="-I/opt/homebrew/opt/ruby/include -I/opt/homebrew/opt/openssl@3/include -I/opt/homebrew/opt/unixodbc/include -I/opt/homebrew/opt/boost/include -I/opt/homebrew/opt/zlib/include -I/opt/homebrew/opt/zstd/include -I/opt/homebrew/opt/simdutf/include $CPPFLAGS"
export PKG_CONFIG_PATH="/opt/homebrew/opt/ruby/lib/pkgconfig"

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

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

# --- Env (non-secret) ---
export USE_GKE_GCLOUD_AUTH_PLUGIN=True
export DOCKER_SCAN_SUGGEST=false
export MCFLY_KEY_SCHEME=vim
export MCFLY_FUZZY=2
export MCFLY_RESULTS_SORT=LAST_RUN

# --- Aliases ---
alias agent=cursor-agent
