# NexonChat 1.0.1 - Windows/WSL installer
# Runs NexonChat in Ubuntu WSL. Native Windows support is not implemented.

$ErrorActionPreference = "Stop"

function Fail([string]$Message) {
    Write-Error $Message
    exit 1
}

if (-not (Get-Command wsl.exe -ErrorAction SilentlyContinue)) {
    Fail "WSL is not available. Enable virtualization and run: wsl --install -d Ubuntu"
}

wsl --status *> $null
if ($LASTEXITCODE -ne 0) {
    Fail "WSL is not configured. Run: wsl --install -d Ubuntu"
}

wsl.exe -d Ubuntu -- sh -lc '
set -eu
sudo apt-get update
sudo apt-get install -y build-essential git \
  libalut-dev libconfig-dev libcurl4-openssl-dev libncursesw5-dev \
  libnotify-dev libopenal-dev libqrencode-dev libtoxcore-dev \
  libvpx-dev libx11-dev pkg-config

if [ ! -d "$HOME/NexonChat" ]; then
  git clone https://github.com/daniloscimone/NexonChat.git "$HOME/NexonChat"
fi

cd "$HOME/NexonChat"
git pull --ff-only
make -j"$(nproc)" ENABLE_RELEASE=1
sudo make install ENABLE_RELEASE=1
sudo ln -sf nexonchat /usr/local/bin/nexon
sudo ln -sf nexonchat /usr/local/bin/chat
'

if ($LASTEXITCODE -ne 0) {
    Fail "NexonChat installation inside WSL failed."
}

Write-Host "NexonChat 1.0.1 installed in Ubuntu WSL. Start it with: chat, nexon, or nexonchat"
