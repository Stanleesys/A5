# Wiring

Everything here is low-voltage 12V work. Disconnect the battery before you tap into anything, fuse every new feed, and use proper crimps or solder and heatshrink, not twisted wires and tape.

## Power

The Pi must not just lose power when you turn the key off, because that can corrupt the SD card. It also must not drain the battery while parked. This layout does both, using an off-delay timer relay:

```
Battery 12V (permanent) ── 3A fuse ──┐
                                      │  relay contacts (COM → NO)
                     ┌────────────────┴──────────────┐
                     │  12V off-delay timer relay      │  trigger ← ignition 12V
                     │  (set to ~60 s)                 │
                     └────────────────┬──────────────┘
                                      │
                         12V → 5V 5A buck converter
                                      │ USB-C (5.1V)
                                  Raspberry Pi 5

Ignition 12V ── 1A fuse ── optocoupler input (with its resistor)
                           optocoupler output → GPIO17 (pin 11) and GND (pin 9)
```

How it behaves:

1. Key on: the relay closes, the Pi boots, and the optocoupler pulls GPIO17 low (ignition on).
2. Key off: GPIO17 goes high. After 20 seconds, `a5-ignition-watch` shuts the Pi down cleanly.
3. About 60 seconds after key off, the relay opens and cuts power completely, so nothing drains the battery.
4. If you turn the key back on within 20 seconds, the shutdown is cancelled.

Where to find the feeds:

- **Ignition and permanent 12V:** use add-a-fuse taps in the fuse panel at the end of the dashboard (driver's side). Test each slot with a multimeter, key on and key off, to find one live feed of each type. Don't guess from fuse charts.
- **Ground:** a factory earth point behind the dash, or a bolt into bare metal. Not a painted panel.

Use a 5V 5A converter rated for car use (wide input, ideally 8 to 36V). The Pi 5 complains about under-power on anything weaker, especially with the dongle and screen on USB.

## Audio

CarPlay sound leaves the Pi through the USB sound card's 3.5mm output. `a5-set-usb-audio` makes that the default output at every login. It then goes into the car's **Audi Concert** radio (part 8T2035186A, no MMI, no nav).

The Concert radio has a wired AUX input on its rear connector even when no AUX socket was fitted, and the AUX source is switched on by coding. So audio is a cable and a recode:

1. **Cable:** an Audi Concert/Symphony AUX retrofit lead that clips into the radio's rear connector, such as the [Kufatec AUX-in for Concert/Symphony](https://www.carcommunications.co.uk/36664-audi-concertsymphony-retrofit-aux-in-radio) (about £39), or a cheaper eBay equivalent. The [B8 Concert pinout](https://pinouts.ru/Car-Stereo-Audi/Audi_A4_B8_2008-2012_Conc.shtml) lists the external audio input on the 12-pin B block (B1 left +, B7 right, B2 ground). Check against the lead's own instructions.
2. **Coding:** with OBDeleven or VCDS, open module **56 (Radio)**, save the original coding, and enable the AUX input in the long coding. OBDeleven shows it as a named option on many cars. Then AUX appears as a source under CD/SD.
3. Plug the lead into the USB sound card.

If the radio refuses the coding, fall back to a Bluetooth A2DP or AUX interface made for the Concert (from about £50).

## Video and USB

- Screen: HDMI (micro-HDMI to HDMI on the Pi 5) plus a USB lead for touch. A DSI screen needs only the ribbon cable.
- Carlinkit dongle: Pi USB port. It handles wireless CarPlay and pairs with the iPhone over its own Wi-Fi and Bluetooth.
- USB mic: route it to the headliner or the top of the A-pillar for clear Siri and calls.

## Pinout used

| Pi pin | Use |
|---|---|
| 11 (GPIO17) | Ignition sense (optocoupler output) |
| 9 (GND) | Optocoupler ground |

Change the pin with `IGNITION_GPIO=<n> ./scripts/setup-pi.sh` if you use a different one.
