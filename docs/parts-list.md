# Parts list

Prices are rough UK prices as of December 2026. Shop around: most of this is on Amazon, The Pi Hut, Pimoroni, eBay and AliExpress.

## Core

| Part | Why | Approx. |
|---|---|---|
| Raspberry Pi 5, 4GB | Runs the CarPlay app | £55 |
| Active cooler for Pi 5 | Dashboards get hot in summer | £5 |
| 32GB+ A2 microSD card (or an NVMe HAT + SSD for extra robustness) | Storage | £10 |
| Carlinkit CPC200-CCPA wireless CarPlay dongle | Contains Apple's authentication chip, which a Pi can't provide. react-carplay talks to it | £50 to £70 |
| 10.1" IPS touchscreen, HDMI or DSI, 1280x800 | The new screen. Measure the dash recess first and pick a size that fits | £60 to £90 |
| USB sound card with 3.5mm out | Clean audio out (the Pi 5 has no headphone jack) | £8 |
| USB mini microphone | Siri and calls | £8 |

## Power

| Part | Why | Approx. |
|---|---|---|
| 12V to 5V 5A buck converter (8 to 36V in, USB-C out) | Powers the Pi from the car | £12 |
| 12V off-delay timer relay module (adjustable, set ~60s) | Keeps power on long enough for a clean shutdown, then cuts it to zero | £8 |
| PC817 optocoupler module (12V input) | Tells the Pi when the ignition is on, safely | £3 |
| 2x add-a-fuse taps (mini or micro, check your fuse box) + 1A and 3A fuses | Fused feeds from the fuse panel | £8 |
| Wire, crimps, heatshrink, loom tape | Neat, safe install | £10 |

## Audio into the car (pick one, see [wiring.md](wiring.md#audio))

| Part | Approx. |
|---|---|
| Hidden MMI 2G AUX: 4 VW/Audi repair wires + 3.5mm lead (needs OBDeleven/VCDS for coding) | £10 to £15 |
| MOST fibre AUX-in interface, second-hand | varies, often well under new price |
| FM transmitter with 3.5mm input (bench testing only) | £10 to £20 |
| MOST fibre AUX-in interface for MMI 2G High | £225 to £290 new |

## Fitting

| Part | Why | Approx. |
|---|---|---|
| 3D-printed bezel or mounting frame | Holds the screen in the factory screen's place. Print it yourself or use a print service | £10 to £30 |
| Plastic trim tools | Dash trim off without marks | £8 |
| Torx bits (T20, T25) | Glovebox and dash screws | already in most toolkits |

## Totals

| Build | Approx. |
|---|---|
| Core + power + hidden AUX (if your car supports it) | £270 to £330 |
| Core + power + MOST AUX interface | £480 to £600 |

## Optional later

- CAN bus HAT (e.g. Waveshare RS485/CAN HAT, about £15) to read steering-wheel buttons or reverse gear. react-carplay can switch to a camera on a CAN message.
- Reversing camera with USB or composite capture.
