# Parts list

Prices are rough UK prices as of December 2026. Shop around: most of this is on Amazon, The Pi Hut, Pimoroni, eBay and AliExpress.

## Core

| Part | Why | Approx. |
|---|---|---|
| Raspberry Pi 5, 4GB | Runs the CarPlay app | £55 |
| Active cooler for Pi 5 | Dashboards get hot in summer | £5 |
| 32GB+ A2 microSD card (or an NVMe HAT + SSD for extra robustness) | Storage | £10 |
| Carlinkit CPC200-CCPA wireless CarPlay dongle | Contains Apple's authentication chip, which a Pi can't provide. react-carplay talks to it | £50 to £70 |
| Audi-style 10.25" or 12.3" screen for A5 8T Concert, right-hand drive (used or faulty is fine) | Factory-shaped housing, bracket, glass, panel and touch. Its own electronics aren't used | £60 used to £250 new |
| HDMI-to-LVDS driver board matched to the panel's part number | Lets the Pi drive the panel. Buy after reading the part number (see [display.md](display.md)) | £30 to £60 |
| Short right-angle micro-HDMI to HDMI lead | | £8 |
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

## Audio into the car (see [wiring.md](wiring.md#audio))

| Part | Approx. |
|---|---|
| Concert/Symphony AUX retrofit lead (rear connector to 3.5mm) | £10 to £40 |
| OBDeleven or VCDS, to enable AUX in module 56 | £50 to £250 (or borrow one) |

## Fitting

| Part | Why | Approx. |
|---|---|---|
| Plastic trim tools | Dash trim off without marks | £8 |
| Torx bits (T20, T25) | Dash and glovebox screws | already in most toolkits |

## Fallback panel

| Part | When | Approx. |
|---|---|---|
| Waveshare 12.3" 1920x720 HDMI touchscreen (USB touch, 12V) | Only if no driver board exists for the housing's own panel | £120 to £150 |

## Totals

| Build | Approx. |
|---|---|
| Everything above (excluding fallback panel) | about £340 to £600, including a coding tool |

## Optional later

- CAN bus HAT (e.g. Waveshare RS485/CAN HAT, about £15) to read steering-wheel buttons or reverse gear. react-carplay can switch to a camera on a CAN message.
- Reversing camera with USB or composite capture.
