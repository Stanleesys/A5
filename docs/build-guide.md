# Build guide

Do the build in two stages: get it all working on the bench, then fit it in the car. That way any software or wiring fault shows up at your desk, not behind the dashboard.

## Stage 1: bench build (an evening)

1. **Flash the SD card** with Raspberry Pi Imager: *Raspberry Pi OS (64-bit)*, the desktop version. In the Imager settings, set a username, your Wi-Fi and SSH.
2. **Plug in** a monitor or TV for now (the car screen comes later, see [display.md](display.md)), the Carlinkit dongle, USB sound card and mic. Power the Pi from its normal USB-C supply for now.
3. **Get this repo onto the Pi** and run the setup script. `SKIP_SHUTDOWN=1` stops the ignition service shutting the Pi down while nothing is wired to GPIO17:

   ```bash
   git clone https://github.com/Stanleesys/A5.git
   cd A5
   SKIP_SHUTDOWN=1 ./scripts/setup-pi.sh
   sudo reboot
   ```

4. **Pair your iPhone.** After the reboot react-carplay opens full screen. On the iPhone, go to Settings > General > CarPlay, or just plug the phone into the dongle with a cable once. After that it connects wirelessly.
5. **Check sound** with headphones in the USB sound card. Music, Maps directions and a test call should all come through.
6. **Test the shutdown wiring** with a 12V bench supply, or a 9V battery for the optocoupler input. Wire the optocoupler to GPIO17 and GND, then run:

   ```bash
   sudo systemctl enable --now a5-ignition.service
   journalctl -fu a5-ignition                          # watch it
   ```

   Remove the 12V from the optocoupler. After 20 seconds the Pi should shut down. Put it back within 20 seconds and the shutdown should cancel. To test without shutting down, run `/usr/local/bin/a5-ignition-watch --dry-run`.

## Stage 2: fitting (a weekend day)

1. **Battery off.** Wait a few minutes so the modules go to sleep.
2. **Remove the factory screen.** Prise off the trim around the screen with plastic tools, undo the screws and unplug it. Keep every clip and screw in labelled bags.
3. **Mount the Audi-style housing** with its own bracket, after getting its panel working from the Pi on the bench (see [display.md](display.md)).
4. **Mount the Pi** behind the dash or glovebox, away from heater ducts, with air around the cooler.
5. **Run the power** as in [wiring.md](wiring.md): add-a-fuse taps, off-delay relay, buck converter and optocoupler. Put the relay and converter somewhere you can reach later.
6. **Audio:** fit the AUX lead to the Concert radio, enable AUX in module 56, and plug the lead into the USB sound card.
7. **Mic** to the headliner or A-pillar. **Dongle** somewhere with a clear Wi-Fi path, not inside a metal bracket.
8. **Battery on, key on.** CarPlay should come up in around 20 to 30 seconds. Check sound, Siri, a call, and a key-off shutdown.
9. **Refit the trim.**

Keep the factory screen. Putting it back makes the car standard again.

## Things worth knowing

- **The radio knob won't control CarPlay.** It still runs the factory radio. Use the touchscreen. Steering-wheel buttons over CAN are a possible next step.
- **Boot time** is about 20 to 30 seconds. Using an NVMe SSD instead of the SD card makes it a bit faster and more robust.
- **Updates:** run `CARPLAY_VERSION=<new version> ./scripts/setup-pi.sh` to install a newer react-carplay release.
- **MOT:** the screen must not block your view of the road or warning lights, and it must be secure.
