#!/usr/bin/env bash

theme="$HOME/.config/rofi/launcher"

power_menu() {
    options="\tPoweroff\n\tReboot\n\tSuspend\n\tLogout\n\tLock"
    choice=$(echo -e "$options" | rofi -dmenu -i -p "Power Menu" -theme "${theme}${2}.rasi")

    case "$choice" in
        *Poweroff) systemctl poweroff ;;
        *Reboot) systemctl reboot ;;
        *Suspend) systemctl suspend ;;
        *Logout)
            if [[ $XDG_DESKTOP_PORTAL == "niri" ]]; then
                niri msg action quit3lock
            fi
            ;;
        *Lock)
            swaylock
            ;;
    esac
}

if [[ "$1" == "power" ]]; then
    power_menu "@$"
else
    rofi -show "${1}" -theme "${theme}${2}.rasi"
fi
