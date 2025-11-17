## PATH

fish_add_path ~/.local/bin
fish_add_path ~/bin

if test -n "$_FISH_ALT"
    source "$_FISH_ALT/fish.fish"
    return
end
# BINDINGS
function _my_bind

    # make tab show
    bind --erase tab
    bind tab '
        if commandline --search-field >/dev/null
            commandline -f complete
        else
            commandline -f complete-and-search
        end
    '

end

# CUSTOM CONFIG FOR PLUGINS
function _my_plugin_config
    # fifc
    set -U fifc_chafa_opts --size=60x60
    set -U fifc_fd_opts --max-depth=1 --hidden
    set -U fifc_bat_opts --style=numbers
    set -U fifc_exa_opts --icons
end

## ALIAS & ABBR
function _my_alias
    # v for neo(vim), if exist
    # also set it as EDITOR and MANPAGER
    if command -q nvim
        set -gx EDITOR nvim
        set -gx MANPAGER 'nvim +Man!'
        abbr v nvim
    else if test -e /usr/bin/vim
        set -gx EDITOR vim
        # set -gx MANPAGER "vim -c 'set ft=man' -"
        abbr v vim
    end

    abbr apt --position anywhere 'nala'

    # basic
    function mkcd; mkdir -pv $argv; and cd $argv; end
    abbr .. 'cd ..'
    abbr ... 'cd ../..'
    abbr .3 'cd ../../..'
    abbr .4 'cd ../../../..'
    abbr .5 'cd ../../../../..'

    if command -q eza
        abbr l eza
        alias l.='eza -a | grep -E "^\."'
    else
        abbr l ls
        alias l.='ls -a | grep -E "^\."'
    end

    # cool and ease
    alias mvim="NVIM_APPNAME=mvim nvim"
    alias lazyvim="NVIM_APPNAME=lazyvim nvim"
    # alias mpv="flatpak run io.mpv.Mpv"
    function neofetch
        fastfetch --logo "Windows 95" --os-format "Windows 95" --config neofetch $argv
    end

    # distrobox
    function btw
        if test $argv[1]
            distrobox-enter btw -- $argv
        else
            distrobox-enter btw
        end
    end

    # yazi
    function y
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        yazi $argv --cwd-file="$tmp"
        if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
            builtin cd -- "$cwd"
        end
        rm -f -- "$tmp"
    end

end

## EXTERNAL TOOLS
function _my_ext_tools
    type -q mise && mise activate fish | source
    type -q zoxide && zoxide init fish | source
end

if status is-interactive
    # _user_bind
    _my_alias
    _my_ext_tools
    _my_plugin_config

end
