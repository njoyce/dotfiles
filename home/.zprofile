eval $(/opt/homebrew/bin/brew shellenv)
export PATH="/usr/local/bin:$PATH"

# Native build flags (static Homebrew paths; no brew --prefix on login)
export CFLAGS="-I/opt/homebrew/opt/openssl/include -I/opt/homebrew/opt/protobuf/include -I/opt/homebrew/opt/zlib/include"
export LDFLAGS="-L/opt/homebrew/opt/openssl/lib -L/opt/homebrew/opt/protobuf/lib -L/opt/homebrew/opt/zlib/lib"
export GRPC_PYTHON_BUILD_SYSTEM_OPENSSL=1
export GRPC_PYTHON_BUILD_SYSTEM_ZLIB=1
export CPPFLAGS="${CPPFLAGS} -I/opt/homebrew/opt/libxml2/include -I/opt/homebrew/opt/libxslt/include"
export LDFLAGS="${LDFLAGS} -L/opt/homebrew/opt/libxml2/lib -L/opt/homebrew/opt/libxslt/lib"

export TF_INPUT=false

export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/tools
export PATH=$PATH:$ANDROID_HOME/tools/bin
export PATH=$PATH:$ANDROID_HOME/platform-tools

# Added by Kiri: its docker and kiri commands (kiri setup --uninstall removes this)
case ":$PATH:" in *":$HOME/.kiri/bin:"*) ;; *) export PATH="$PATH:$HOME/.kiri/bin" ;; esac
