#!/bin/bash

DIR="$HOME/Pictures/Screenshots"
FILE="$DIR/$(date +'%Y-%m-%d_%H-%M-%S').png"

mkdir -p "$DIR"

case "$1" in
    full)
        grim "$FILE"
        cat "$FILE" | wl-copy
    ;;

    select)
        grim -g "$(slurp)" "$FILE"
        cat "$FILE" | wl-copy
    ;;
    
    *)
        echo "Use: $0 {full|select}"
        exit 1;
    ;;
esac