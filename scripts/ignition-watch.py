#!/usr/bin/env python3
"""Shut the Pi down cleanly after the ignition has been off for a while.

Wiring (see docs/wiring.md): ignition-switched 12V drives an optocoupler whose
output pulls the GPIO pin to ground while the ignition is on. The pin uses the
Pi's internal pull-up, so:
    ignition on  -> pin low  -> "active"
    ignition off -> pin high -> "inactive"

The delay rides out engine cranking and quick stop/starts. If the ignition
comes back on during the countdown, the shutdown is cancelled.

Usage: a5-ignition-watch --gpio 17 --delay 20
"""

import argparse
import subprocess
import sys
import time

from gpiozero import DigitalInputDevice


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--gpio", type=int, default=17, help="BCM pin number")
    parser.add_argument("--delay", type=float, default=20, help="seconds of ignition-off before shutdown")
    parser.add_argument("--dry-run", action="store_true", help="print instead of shutting down")
    args = parser.parse_args()

    ignition = DigitalInputDevice(args.gpio, pull_up=True, bounce_time=0.05)
    print(f"Watching ignition on GPIO {args.gpio}, shutdown after {args.delay:.0f}s off", flush=True)

    off_since = None
    while True:
        if ignition.is_active:
            if off_since is not None:
                print("Ignition back on, shutdown cancelled", flush=True)
            off_since = None
        else:
            if off_since is None:
                off_since = time.monotonic()
                print("Ignition off, starting countdown", flush=True)
            elif time.monotonic() - off_since >= args.delay:
                print("Ignition off long enough, shutting down", flush=True)
                if args.dry_run:
                    return 0
                subprocess.run(["systemctl", "poweroff"], check=False)
                return 0
        time.sleep(0.5)


if __name__ == "__main__":
    sys.exit(main())
