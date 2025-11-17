#!/bin/bash

# ====== UTILITIES ======

make_bar() {
    local level=$1
    local filled=$((level / 10))
    local empty=$((10 - filled))
    local bar=$(printf '█%.0s' $(seq 1 $filled))
    bar+=$(printf '░%.0s' $(seq 1 $empty))
    echo "$bar"
}

send_notification() {
    local title="$1"
    local value="$2"
    local icon="$3"
    local bar=$(make_bar "$value")

    notify-send -t 800 \
        -h string:x-canonical-private-synchronous:notify \
        -i "$icon" \
        "$title" "Level: $value%\n$bar"
}

# ====== VOLUME CONTROL ======

volume_up() {
    wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 0.1+
    local vol=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}')

    if (( vol == 0 )); then
        icon="audio-volume-muted-symbolic"
    elif (( vol < 30 )); then
        icon="audio-volume-low-symbolic"
    elif (( vol < 70 )); then
        icon="audio-volume-medium-symbolic"
    else
        icon="audio-volume-high-symbolic"
    fi

    send_notification "UP" "$vol" "$icon"
}

volume_down() {
    wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-
    local vol=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}')

    if (( vol == 0 )); then
        icon="audio-volume-muted-symbolic"
    elif (( vol < 30 )); then
        icon="audio-volume-low-symbolic"
    elif (( vol < 70 )); then
        icon="audio-volume-medium-symbolic"
    else
        icon="audio-volume-high-symbolic"
    fi

    send_notification "DOWN" "$vol" "$icon"
}

volume_mute() {
    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    local muted=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print $3}')
    if [[ "$muted" == "[MUTED]" ]]; then
        notify-send -t 800 -h string:x-canonical-private-synchronous:notify \
            -i audio-volume-muted-symbolic \
            "MUTED" "Volume is muted"
    else
        local vol=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}')
        send_notification "UNMUTED" "$vol" "audio-volume-medium-symbolic"
    fi
}

mic_mute() {
    wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle
    local muted=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | awk '{print $3}')
    if [[ "$muted" == "[MUTED]" ]]; then
        notify-send -t 800 -h string:x-canonical-private-synchronous:notify \
            -i microphone-sensitivity-muted-symbolic \
            "MIC MUTED" "Microphone is muted"
    else
        notify-send -t 800 -h string:x-canonical-private-synchronous:notify \
            -i microphone-sensitivity-high-symbolic \
            "MIC UNMUTED" "Microphone is live"
    fi
}

# ====== BRIGHTNESS CONTROL ======

brightness_up() {
    brightnessctl set +10% -q
    local bright=$(brightnessctl get)
    local max=$(brightnessctl max)
    local percent=$((bright * 100 / max))
    send_notification "BRIGHTNESS UP" "$percent" "display-brightness-symbolic"
}

brightness_down() {
    brightnessctl set 10%- -q
    local bright=$(brightnessctl get)
    local max=$(brightnessctl max)
    local percent=$((bright * 100 / max))
    send_notification "BRIGHTNESS DOWN" "$percent" "display-brightness-symbolic"
}

# ====== MEDIA CONTROL ======

media_play_pause() {
    playerctl play-pause
    local status=$(playerctl status 2>/dev/null)
    local icon="media-playback-start-symbolic"
    if [[ "$status" == "Playing" ]]; then
        icon="media-playback-start-symbolic"
    elif [[ "$status" == "Paused" ]]; then
        icon="media-playback-pause-symbolic"
    fi
    notify-send -t 800 -h string:x-canonical-private-synchronous:notify \
        -i "$icon" \
        "MEDIA" "Playback: $status"
}

media_next() {
    playerctl next
    local title=$(playerctl metadata title 2>/dev/null)
    notify-send -t 800 -h string:x-canonical-private-synchronous:notify \
        -i media-skip-forward-symbolic \
        "MEDIA" "Next Track: $title"
}

media_prev() {
    playerctl previous
    local title=$(playerctl metadata title 2>/dev/null)
    notify-send -t 800 -h string:x-canonical-private-synchronous:notify \
        -i media-skip-backward-symbolic \
        "MEDIA" "Previous Track: $title"
}

# ====== ARGUMENT PARSER ======

case "$1" in
    vol)
        case "$2" in
            up) volume_up ;;
            down) volume_down ;;
            mute) volume_mute ;;
            mic) [[ "$3" == "mute" ]] && mic_mute ;;
            *) echo "Usage: notify.sh vol [up|down|mute|micute]" ;;
        esac
        ;;
    bright)
        case "$2" in
            up) brightness_up ;;
            down) brightness_down ;;
            *) echo "Usage: notify.sh bright [up|down]" ;;
        esac
        ;;
    media)
        case "$2" in
            play-pause) media_play_pause ;;
            next) media_next ;;
            prev) media_prev ;;
            *) echo "Usage: notify.sh media [play-pause|next|prev]" ;;
        esac
        ;;
    *)
        echo "Usage:"
        echo "  notify.sh vol [up|down|mute|micute]"
        echo "  notify.sh bright [up|down]"
        echo "  notify.sh media [play-pause|next|prev]"
        ;;
esac

