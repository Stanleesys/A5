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

CarPlay sound leaves the Pi through the USB sound card's 3.5mm output. `a5-set-usb-audio` makes that the default output at every login. It then has to get into the car's audio system, and **this is the hard part on a 2007 A5 without AUX**.

On MMI 2G High, the CD changer and the MMI talk over the MOST fibre-optic ring. A simple adapter on the back of the radio won't work, so you need one of these:

| Option | Approx. price | Quality | Notes |
|---|---|---|---|
| MOST fibre AUX-in interface, e.g. [XCarLink for A5 2007 to 2009 with MMI 2G High](https://audiovisualworld.co.uk/audi-a5-a6-a8-s5-s7-s8-q7-mmi-most-fiber-optic-aux-in-interface-adaptor-xcarlink-sku2478.html) | £225 new, often less second-hand on eBay | Best | Fits behind the CD changer in the glovebox. Check the seller's fitting notes for whether the changer must stay. |
| Kufatec / Car Communications [AUX retrofit for MMI 2G](https://www.carcommunications.co.uk/aux-in-jack-retrofit-for-audi-mmi-2g-38138-n) | £290 | Best | Lists the A5 8T from 2007. |
| FM transmitter (plugs into the 3.5mm out) | £10 to £20 | OK | Cheap and works today, but you get hiss and interference in cities. Good for testing the build. |

Start with an FM transmitter to prove the build works. Add a MOST interface later if the quality bothers you.

If it turns out your car has a Concert or Symphony radio instead of MMI, it uses a cheaper CD changer port adapter (about £20 to £40).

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
