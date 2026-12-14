# A5

DIY wireless Apple CarPlay screen for a 2007 Audi A5 (B8 / 8T) with MMI 2G navigation.

The factory MMI 2G system can't run CarPlay. It has no Wi-Fi, no USB that can project a phone, and no Apple authentication chip. So this project replaces the factory screen with a modern touchscreen running CarPlay on a Raspberry Pi, and keeps the rest of the car's audio system.

```
iPhone ))) Carlinkit dongle ── Raspberry Pi 5 ── 10.1" touchscreen (in the factory screen's place)
                                    │
                               USB sound card ── car audio input (MOST AUX interface or FM)
                                    │
               12V ignition sense + timer relay ── clean power on and off with the key
```

- CarPlay software: [react-carplay](https://github.com/rhysmorgan134/react-carplay) (open source), using a Carlinkit CPC200-CCPA dongle for Apple's authentication.
- Roughly £270 to £330 with an FM transmitter for audio, or £480 to £600 with a proper MOST AUX interface.

## Contents

| Path | What |
|---|---|
| [docs/parts-list.md](docs/parts-list.md) | Everything to buy, with rough prices |
| [docs/wiring.md](docs/wiring.md) | Power, ignition sense, audio and pinout |
| [docs/build-guide.md](docs/build-guide.md) | Bench build, then fitting in the car |
| [scripts/setup-pi.sh](scripts/setup-pi.sh) | One-shot Pi setup: CarPlay, autostart, audio, safe shutdown |
| [scripts/ignition-watch.py](scripts/ignition-watch.py) | Shuts the Pi down cleanly after the ignition goes off |
| [scripts/set-usb-audio.sh](scripts/set-usb-audio.sh) | Routes audio to the USB sound card at login |
| [config/a5-ignition.service](config/a5-ignition.service) | systemd unit for the ignition watcher |

## Quick start

On a Raspberry Pi running 64-bit Raspberry Pi OS (desktop):

```bash
git clone https://github.com/Stanleesys/A5.git
cd A5
SKIP_SHUTDOWN=1 ./scripts/setup-pi.sh   # drop SKIP_SHUTDOWN once the ignition wire is connected
sudo reboot
```

Then follow [docs/build-guide.md](docs/build-guide.md).
