#!/bin/bash

echo "Installing dependencies (cowsay, lolcat, ffmpeg)..."
sudo apt update && sudo apt install -y cowsay lolcat ffmpeg

SCRIPT_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/angry-cow.sh"

# Add source line to ~/.bashrc if it isn't already there
if ! grep -Fxq "source \"$SCRIPT_PATH\"" ~/.bashrc; then
    echo "source \"$SCRIPT_PATH\"" >> ~/.bashrc
    echo "Added angry-cow.sh to ~/.bashrc!"
else
    echo "angry-cow.sh is already in ~/.bashrc!"
fi

echo "Done! Run 'source ~/.bashrc' to unleash the cow."
