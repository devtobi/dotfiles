# Homebrew package manager
export PATH=$(/opt/homebrew/bin/brew --prefix)/bin:$PATH

# Development
export PATH="$PATH:$HOME/.local/bin"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# Go binaries
export PATH=$HOME/go/bin:$PATH

# Own scripts
export PATH=$HOME/.scripts:$PATH

# SnippetsLab
export PATH="/Applications/SnippetsLab.app/Contents/Helpers:$PATH"
