# Display: driving an Audi-style screen from the Pi

The plan is to buy a ready-made Audi-style 10.25" or 12.3" screen made for the A5 8T with the Concert radio (right-hand drive), keep its housing, bracket, glass, panel and touch, and drive the panel from the Raspberry Pi instead of the screen's own electronics.

## 1. Identify the parts (the checkpoint)

Open the back of the screen and photograph everything. You need two things:

| What | Where | Why |
|---|---|---|
| LCD panel part number | Sticker on the back of the panel, e.g. `HSD103KPW2-xxx` (10.3", 1920x720) | Decides which HDMI-to-LVDS driver board to buy |
| Touch controller | Small board or chip on the touch glass's ribbon cable. Note chip markings (e.g. `GT911`) and whether it ends in a USB lead or a small multi-pin connector | Decides how the Pi reads touch |

Search for "`<panel part number>` HDMI controller board". Boards exist for common automotive bar panels such as the HSD103KPW2. Check that the board's LVDS connector and backlight connector match the panel's before buying.

If no board exists for the panel, use the fallback: a Waveshare 12.3" 1920x720 HDMI panel with USB touch, fitted inside a 12.3" housing.

## 2. Video

Wire: Pi micro-HDMI port 0 → HDMI lead → driver board → LVDS ribbon → panel. Power the driver board from fused 12V (most take 12V; check the board).

Most driver boards report the right resolution to the Pi, so it just works. If the picture is wrong, force the mode by adding this to the end of the single line in `/boot/firmware/cmdline.txt` (change the numbers for your panel):

```
video=HDMI-A-1:1920x720@60
```

If the panel is mounted upside down, add `,rotate=180` after `@60`.

## 3. Touch

**USB touch controller:** plug it into the Pi. It works as a standard touchscreen with no setup.

**I2C Goodix (GT911 or similar):** wire it to the Pi and add one line to `/boot/firmware/config.txt`:

| Touch pin | Pi pin |
|---|---|
| VCC (3.3V) | 1 (3.3V) |
| GND | 6 (GND) |
| SDA | 3 (GPIO2) |
| SCL | 5 (GPIO3) |
| INT | 7 (GPIO4) |
| RST | 13 (GPIO27) |

```
dtoverlay=goodix,interrupt=4,reset=27
```

The overlay's default reset pin is GPIO17, which this build already uses for ignition sense, so keep `reset=27`.

If touch is rotated or mirrored compared with the picture, fix it in the touch settings of your desktop, or with a libinput calibration matrix. Test this on the bench before fitting.

## 4. CarPlay resolution

In react-carplay's settings, set the width and height to the panel's resolution (e.g. 1920 x 720) so CarPlay uses the full wide screen.
