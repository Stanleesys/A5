#!/usr/bin/env bash
# Sets up a Raspberry Pi (Pi OS Bookworm/Trixie, 64-bit, desktop) as a
# CarPlay screen for the 2007 Audi A5 build in this repository.
#
# What it does:
#   1. Installs react-carplay (open-source CarPlay front end for the
#      Carlinkit CPC200-CCPA / CCPM dongle) and lets it start at login.
#   2. Adds the udev rule so the dongle can be used without root.
#   3. Installs the ignition-sense safe-shutdown service.
#   4. Makes the USB sound card the default audio output at login.
#   5. Turns off screen blanking.
#
# Run it on the Pi as your normal user (not root):
#   ./scripts/setup-pi.sh
# Options (environment variables):
#   CARPLAY_VERSION   react-carplay release to install (default 4.0.5)
#   IGNITION_GPIO     BCM pin wired to the ignition-sense optocoupler (default 17)
#   SHUTDOWN_DELAY    seconds of ignition-off before shutdown (default 20)
#   SKIP_SHUTDOWN=1   install but don't enable the safe-shutdown service (bench testing)

set -euo pipefail

CARPLAY_VERSION="${CARPLAY_VERSION:-4.0.5}"
IGNITION_GPIO="${IGNITION_GPIO:-17}"
SHUTDOWN_DELAY="${SHUTDOWN_DELAY:-20}"
SKIP_SHUTDOWN="${SKIP_SHUTDOWN:-0}"

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$HOME/carplay"
APP_PATH="$APP_DIR/Carplay.AppImage"
APP_URL="https://github.com/rhysmorgan134/react-carplay/releases/download/v${CARPLAY_VERSION}/react-carplay-${CARPLAY_VERSION}-arm64.AppImage"

log() { printf '\n==> %s\n' "$*"; }

if [[ "$(id -u)" -eq 0 ]]; then
  echo "Run this as your normal user, not with sudo. It asks for sudo when it needs it." >&2
  exit 1
fi

if [[ "$(getconf LONG_BIT)" != "64" ]]; then
  echo "64-bit Raspberry Pi OS is required (react-carplay ships arm64 only)." >&2
  exit 1
fi

log "Installing packages"
sudo apt-get update
# libfuse2 runs the AppImage (named libfuse2t64 on Trixie).
FUSE_PKG=libfuse2
if apt-cache show libfuse2t64 >/dev/null 2>&1; then FUSE_PKG=libfuse2t64; fi
sudo apt-get install -y curl "$FUSE_PKG" python3-gpiozero wireplumber

log "Adding udev rule for the Carlinkit dongle"
echo 'SUBSYSTEM=="usb", ATTR{idVendor}=="1314", ATTR{idProduct}=="152*", MODE="0660", GROUP="plugdev"' \
  | sudo tee /etc/udev/rules.d/52-nodecarplay.rules >/dev/null
sudo usermod -aG plugdev "$USER"
sudo udevadm control --reload-rules
sudo udevadm trigger

log "Downloading react-carplay ${CARPLAY_VERSION}"
mkdir -p "$APP_DIR"
curl -fL "$APP_URL" -o "$APP_PATH.part"
mv "$APP_PATH.part" "$APP_PATH"
chmod +x "$APP_PATH"

log "Installing helper scripts"
sudo install -m 0755 "$REPO_DIR/scripts/set-usb-audio.sh" /usr/local/bin/a5-set-usb-audio
sudo install -m 0755 "$REPO_DIR/scripts/ignition-watch.py" /usr/local/bin/a5-ignition-watch

log "Setting up autostart (audio first, then CarPlay)"
mkdir -p "$HOME/.config/autostart"
cat > "$HOME/.config/autostart/a5-usb-audio.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=A5 USB audio
Exec=/usr/local/bin/a5-set-usb-audio
EOF
cat > "$HOME/.config/autostart/a5-carplay.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=A5 CarPlay
Exec=$APP_PATH
EOF

log "Installing ignition-sense shutdown service (GPIO ${IGNITION_GPIO}, ${SHUTDOWN_DELAY}s delay)"
sed -e "s/@GPIO@/${IGNITION_GPIO}/" -e "s/@DELAY@/${SHUTDOWN_DELAY}/" \
  "$REPO_DIR/config/a5-ignition.service" | sudo tee /etc/systemd/system/a5-ignition.service >/dev/null
sudo systemctl daemon-reload
if [[ "$SKIP_SHUTDOWN" != "1" ]]; then
  sudo systemctl enable a5-ignition.service
else
  log "Not enabling it yet (SKIP_SHUTDOWN=1). Enable later: sudo systemctl enable --now a5-ignition.service"
fi

log "Turning off screen blanking"
if command -v raspi-config >/dev/null; then
  sudo raspi-config nonint do_blanking 1
fi

log "Done. Reboot to start CarPlay: sudo reboot"
