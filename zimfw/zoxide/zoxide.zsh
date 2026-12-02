if command -v zoxide &>/dev/null; then
    export _ZO_FZF_OPTS="\
    --no-sort \
    --bind=ctrl-z:ignore,btab:up,tab:down \
    --cycle \
    --keep-right \
    --layout=reverse \
    --tabstop=1 \
    --exit-0 \
    --info=inline \
    --border=rounded \
    --select-1 \
    --height=40%
    "

    eval "$(zoxide init zsh)"
fi


if command -v sk &>/dev/null; then
    __zoxide_zi() {
        \builtin local result
        result="$(
            zoxide query -ls -- "$@" |
                awk '{sub(/^[[:space:]]*[0-9.]+/, "\033[90m&\033[0m"); print}' |
                sk \
                    --ansi \
                    --delimiter='[^\t\n ][\t\n ]+' \
                    -n2.. \
                    --no-sort \
                    --keep-right \
                    --height='40%' \
                    --layout='reverse' \
                    --border=plain \
                    --exit-0 \
                    --select-1 \
                    --bind='ctrl-z:ignore' \
                    --preview='command -p ls -F --color=always {2..}'
        )" && __zoxide_cd "$(printf '%s' "${result}" | command sed 's/^[[:space:]]*[0-9.]*[[:space:]]*//')"
    }
fi
