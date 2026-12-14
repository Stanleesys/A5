#!/usr/bin/env bash
# Makes the USB sound card the default output, so CarPlay audio goes to the
# lead that feeds the car's audio input. Runs at login. Waits for PipeWire,
# because the audio server starts a few seconds after the desktop.

set -u

for _ in $(seq 1 30); do
  if wpctl status >/dev/null 2>&1; then break; fi
  sleep 1
done

# The Sinks section of `wpctl status` lists lines like " │  *   52. USB Audio Device Analog Stereo [vol: 1.00]"
sink_id="$(wpctl status 2>/dev/null \
  | sed -n '/Sinks:/,/Sources:/p' \
  | grep -i 'usb' \
  | grep -oE '[0-9]+\.' \
  | head -n1 \
  | tr -d '.')"

if [[ -z "$sink_id" ]]; then
  echo "No USB sound card found; leaving the default output as it is." >&2
  exit 0
fi

wpctl set-default "$sink_id"
wpctl set-volume "$sink_id" 1.0
echo "Default audio output set to sink $sink_id"
