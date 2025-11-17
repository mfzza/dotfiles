#!/usr/bin/env bash

theme="$HOME/.config/rofi/launcher"
# theme="$HOME/.config/rofi/launcher-alt.rasi"

rofi \
    -show ${1} \
    -theme ${theme}${2}.rasi \
    -run-command "uwsm app -- {cmd}"

