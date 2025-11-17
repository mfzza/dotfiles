#!/bin/bash
# packages-by-date() {
# }
#
# packages-by-date

#!/bin/bash

# pkg-fzf.sh - Interactive Arch Linux package browser using fzf and pacman

# Ensure required tools are available
for cmd in pacman fzf bat less; do
  command -v $cmd >/dev/null 2>&1 || { echo "$cmd is required but not installed. Aborting."; exit 1; }
done

# Menu options
menu() {
  echo "Select an option:"
  echo "1) All packages"
  echo "2) Explicitly installed packages"
  echo "3) Explicitly installed (not required by others)"
  echo "4) Explicitly installed (official repos only)"
  echo "5) Explicitly installed (foreign/AUR only)"
  echo "6) Packages by install date (latest first)"
  echo "0) Exit"
  echo
  read -rp "Choice: " choice
}

# Common fzf command with preview and enter behavior
fzf_preview() {
  pacman_list="$1"
  pacman -Qq $pacman_list | fzf \
    --preview "pacman -Qil {} | bat -fpl yml" \
    --layout=reverse \
    --bind "enter:execute(pacman -Qil {} | less)"
}

while true; do
  menu
  case $choice in
    1)
      # All packages
      fzf_preview ""
      ;;
    2)
      # Explicitly installed packages
      pacman -Qqe | fzf \
        --preview "pacman -Qil {}" \
        --layout=reverse \
        --bind "enter:execute(pacman -Qil {} | less)"
      ;;
    3)
      # Explicitly installed not required by others
      fzf_preview "-et"
      ;;
    4)
      # Explicitly installed from official repos
      fzf_preview "-en"
      ;;
    5)
      # Explicitly installed from foreign (AUR, Chaotic, etc.)
      fzf_preview "-em"
      ;;
    6)
      # List packages by install date (reverse chronological order)
      # awk '/\[ALPM\] installed/ { print $1, $4 }' /var/log/pacman.log \
      #   | sort -r \
      #   | fzf --layout=reverse --preview "pacman -Qi \$(awk '{print \$2}' <<< {}) | bat -fpl yml" \
      #   --bind "enter:execute(pacman -Qi \$(awk '{print \$2}' <<< {}) | less)"
      pacman -Qi |
          grep '^\(Name\|Install Date\)\s*:' |
          cut -d ':' -f 2- |
          paste - - |
          while read pkg_name install_date
          do
              install_date=$(date --date="$install_date" -Iseconds)
              echo "$install_date   $pkg_name"
          done | sort | fzf
      ;;
    0)
      echo "Goodbye!"
      exit 0
      ;;
    *)
      echo "Invalid option."
      ;;
  esac
done

