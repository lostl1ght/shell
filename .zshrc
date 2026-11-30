# -----------------
# Zsh configuration
# -----------------
ZSH_CACHE_DIR="$HOME/.cache/zsh"
ZIM_HOME="$ZSH_CACHE_DIR/zim"
ZIM_CONFIG_FILE="$HOME/.config/zimfw/zimrc.zsh"
ZIM_CONFIG="${ZIM_CONFIG_FILE:h}"

# History
setopt HIST_IGNORE_ALL_DUPS

# Input/output
bindkey -e

# Remove path separator from WORDCHARS.
WORDCHARS=${WORDCHARS//[\/]}

# --------------------
# Module configuration
# --------------------

# to use zimfw without git
zstyle ':zim:zmodule' use 'degit'

# git
zstyle ':zim:git' aliases-prefix 'g'

# input
zstyle ':zim:input' double-dot-expand yes

# zsh-autosuggestions
ZSH_AUTOSUGGEST_MANUAL_REBIND=1

# zim completion
zstyle ':zim:completion' dumpfile "${ZSH_CACHE_DIR}/zcompdump"
zstyle ':completion::complete:*' cache-path "${ZSH_CACHE_DIR}/zcompcache"

# ------------------
# Initialize modules
# ------------------
source "$ZIM_CONFIG/init.zsh"

# ------------------------------
# Post-init module configuration
# ------------------------------

export TERM=alacritty
