#!/usr/bin/env bash

dryrun=true
echo "[DRY RUN] No commands will be executed."
echo "to execute code, run"
echo "$0 link"
if [[ "$1" == "link" ]]; then
  dryrun=false
fi

mise_path=$HOME/.local/share/mise/installs
target=/usr/local/bin/
mapfile -t tools < <(mise list | grep aqua | awk '{print $1}')
# tools=(
#     "aqua:bat"
#     "aqua:bottom"
#     "aqua:dua"
#     "aqua:duf"
#     "aqua:eza"
#     "aqua:fd"
#     "aqua:fzf"
#     "aqua:glow"
#     "aqua:hyperfine"
#     "aqua:jq"
#     "aqua:lazygit"
#     "aqua:neovim"
#     "aqua:ouch-org/ouch"
#     "aqua:ripgrep"
#     "aqua:skim-rs/skim"
#     "aqua:yazi"
#     "aqua:zoxide"
# )

for tool in "${tools[@]}"; do

    tool_path=$(echo "$tool" | sed 's/[:/]/-/g')

    tool_fullpath="$mise_path/$tool_path/latest/"
    echo -e "\n\e[32m$tool\e[0m = \e[33m$mise_path/$tool_path\e[0m"

    # find all executable without file extensions (like .sh)
    tool_execs="$(find "$tool_fullpath" -type f -executable ! -name "*.*")"

    for exec in $tool_execs; do
        echo -e "\e[4m\e[31m$(basename "$exec") = $exec\e[0m"

        if $dryrun; then
            echo "ln -sf $exec $target"
        else
            sudo ln -sf "$exec" "$target"
        fi
    done

done
