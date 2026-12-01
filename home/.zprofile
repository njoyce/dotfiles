# Login zsh only.

eval "$(/opt/homebrew/bin/brew shellenv)"

export TF_INPUT=false

export ANDROID_HOME="$HOME/Library/Android/sdk"
export PATH="$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools"

# Kiri CLI (kiri setup --uninstall removes this)
case ":$PATH:" in
  *":$HOME/.kiri/bin:"*) ;;
  *) export PATH="$PATH:$HOME/.kiri/bin" ;;
esac
