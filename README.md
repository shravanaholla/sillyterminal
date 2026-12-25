# 🐄 Angry Cow Terminal

A fun Linux / WSL Bash extension that roasts your terminal typos and plays escalating audio alerts depending on how many consecutive mistakes you make.

## Features
- **Streak Tracking:** Escalates through 3 levels of disappointment (`cowsay`, wide-eyed `cowsay -w`, and rainbow dead-eyed `cowsay -d | lolcat`).
- **Custom Audio Alerts:** Plays different `.wav` sound effects for each mistake strike.
- **Cross-Platform Audio:** Works automatically on both **WSL** (via PowerShell `SoundPlayer`) and **native Linux** (via `ffplay`).

## Quick Install

```bash
git clone https://github.com<YOUR-USERNAME>/<YOUR-REPO-NAME>.git ~/angry-cow-terminal
cd ~/angry-cow-terminal
./install.sh
source ~/.bashrc
```

## Customizing Sounds
Replace `sounds/hi1.wav`, `sounds/hi2.wav`, and `sounds/hi3.wav` with any `.wav` files of your choice!
