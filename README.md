# ASUS Vivobook OLED Wakeup Fix

[**INSTALL**](#usage-one-liner)

## What this does
Fixes a hardware/ACPI bug where the device `RP12` repeatedly triggers wake events, causing unwanted wakeups and battery drain.  
The script installs a small systemd service that disables the `RP12` wakeup trigger on boot.

## Supported machines (important)
This patch is intended **only** for ASUS Vivobook Pro OLED models affected by the RP12 wakeup issue.  
Do **not** run it on other machines unless you understand what it does and have confirmed the same bug exists.

## Safety & responsibility
This script modifies low-level ACPI wake settings.  
It is designed to be simple and safe, but it may contain bugs or behave differently across systems.  
**You are responsible for any effects of running it on your system.**

## Compatibility
Tested on:
- Ubuntu
- Fedora
- Arch Linux

Requires a systemd-based distro. (note: if you don't know what systemd is, your system is probably compatible)

## Usage (one-liner)
<a name="usage-one-liner"></a>

Run as a regular user; you will be prompted once for your password:

```bash
curl -fsSL https://raw.githubusercontent.com/unfair-advantage/vivobook-wakeup-fix/main/patch.sh | sudo -k -p "Enter sudo password: " bash
