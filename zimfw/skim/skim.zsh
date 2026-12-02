if command -v sk &>/dev/null; then
    source <(sk --shell zsh --shell-bindings)

    export SKIM_CTRL_R_IDX_COLOR="\033[90m"
    export SKIM_DEFAULT_OPTIONS="\
    --cycle \
    --keep-right \
    --height=40% \
    --border=plain \
    --layout=reverse
    "
fi
