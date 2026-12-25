#!/bin/bash

COW_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MISTAKE_STREAK=0

play_moo() {
    local file="$1"
    if [ ! -f "$file" ]; then
        echo "Audio file not found: $file"
        return
    fi

    if command -v powershell.exe >/dev/null 2>&1; then
        (powershell.exe -c "(New-Object Media.SoundPlayer '$(wslpath -w "$file")').PlaySync()" >/dev/null 2>&1 &
        disown 2>/dev/null)
    elif command -v ffplay >/dev/null 2>&1; then
        (ffplay -nodisp -autoexit -loglevel quiet "$file" >/dev/null 2>&1 &
        disown 2>/dev/null)
    fi
}

command_not_found_handle() {
    echo "LOLL"
    return 127
}

track_mistakes() {
    local exit_code=$?

    if [ $exit_code -ne 0 ]; then
        ((MISTAKE_STREAK++))

        if [ $MISTAKE_STREAK -eq 1 ]; then
            echo "HAHA, L!. You're the first mistake :]" | cowsay
            play_moo "$COW_DIR/sounds/hi1.wav"
        elif [ $MISTAKE_STREAK -eq 2 ]; then
            echo "LAWL. 2nd mistake gang" | cowsay -w
            play_moo "$COW_DIR/sounds/hi2.wav"
        else
            echo "ya" | cowsay -d | lolcat
            play_moo "$COW_DIR/sounds/hi3.wav"
        fi
    else
        MISTAKE_STREAK=0
    fi
}

PROMPT_COMMAND=track_mistakes
