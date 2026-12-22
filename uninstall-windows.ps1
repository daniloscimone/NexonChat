# NexonChat 1.0.1 - Windows/WSL uninstaller

$ErrorActionPreference = "Stop"

function Fail([string]$Message) {
    Write-Error $Message
    exit 1
}

if (-not (Get-Command wsl.exe -ErrorAction SilentlyContinue)) {
    Fail "WSL is not available."
}

wsl.exe -d Ubuntu -- sh -lc '
set -eu
if [ -d "$HOME/NexonChat" ]; then
  cd "$HOME/NexonChat"
  sudo make uninstall PREFIX=/usr/local || true
fi
sudo rm -f /usr/local/bin/nexonchat /usr/local/bin/nexon /usr/local/bin/chat
'

if ($LASTEXITCODE -ne 0) {
    Fail "NexonChat uninstallation inside WSL failed."
}

Write-Host "NexonChat removed from Ubuntu WSL. Personal Tox profiles and logs were preserved."
