#
# ~/.zprofile
#

# XDG Base Directory Specification
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_STATE_HOME="$HOME/.local/state"

# Python 3.14 Native XDG History
export PYTHON_HISTORY="$XDG_STATE_HOME/python/history"

# Deduplicate PATH
typeset -U path PATH
export PATH="$HOME/.local/bin:$HOME/.lmstudio/bin:$PATH"
