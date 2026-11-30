# Modules
zmodule environment
zmodule git
zmodule input

# Completion
zmodule $ZIM_CONFIG/rust
zmodule zsh-users/zsh-completions --fpath src
zmodule completion

# Modules that must be initialized last
zmodule zdharma-continuum/fast-syntax-highlighting
#zmodule zsh-users/zsh-syntax-highlighting
zmodule zsh-users/zsh-history-substring-search
zmodule zsh-users/zsh-autosuggestions
zmodule $ZIM_CONFIG/aliases
zmodule $ZIM_CONFIG/functions
zmodule $ZIM_CONFIG/cmd_not_found
zmodule $ZIM_CONFIG/starship
zmodule $ZIM_CONFIG/skim
zmodule $ZIM_CONFIG/zoxide
zmodule $ZIM_CONFIG/nvm
