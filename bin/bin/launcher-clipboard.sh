#!/usr/bin/env bash

theme="$HOME/.config/rofi/clipboard.rasi"
cliphist="$HOME/.config/rofi/scripts/cliphist-rofi-img"

rofi \
    -modi clipboard:${cliphist} \
    -show clipboard \
    -theme ${theme}
