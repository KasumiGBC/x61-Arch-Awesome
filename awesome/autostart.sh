#!/bin/sh

run() {
    if ! pgrep -f "$1"; then
        "$@" &
    fi
}

if [ -f ~/.fehbg ]; then
    sh ~/.fehbg &
fi

run "picom"
