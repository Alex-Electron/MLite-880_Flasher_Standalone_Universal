# Malachite DSP (MLite-880) Universal Flasher v2.12.0

**🌐 Language:** English · [Русский (Russian) →](README_RU.md)
**📋 Changelog:** [CHANGELOG.md](CHANGELOG.md) (flasher version history)

## ⚡ The easiest and fastest way to flash: the Web Flasher

<p align="center">
  <a href="https://alex-electron.github.io/MLite-880_Flasher_Standalone_Universal/"><img src="assets/web-flasher-button-en.svg" alt="Open the MLite-880 Web Flasher" width="440"></a>
</p>

**Nothing to download, install or unpack** — the flasher runs right in your browser:

1. Open **[https://alex-electron.github.io/MLite-880_Flasher_Standalone_Universal/](https://alex-electron.github.io/MLite-880_Flasher_Standalone_Universal/)** in Chrome, Edge, Opera or Brave (Windows, macOS, Linux, or Android with an OTG cable).
2. Put the receiver into DFU mode and click **Connect receiver**.
3. Pick a firmware from the list (it always shows the current files of this repository, each checked against GitHub before writing) or your own `.bin`, and click **Flash firmware**.

Windows only: if the browser cannot open the receiver, use the **USB connection help** button. It distinguishes browser permission errors from device opening failures and links to a [single-file WinUSB setup EXE](https://github.com/Alex-Electron/MLite-880_Flasher_Standalone_Universal/releases/download/dfu-driver-v1.0.0/Malahit-STM32-DFU-Setup.exe). Download, run, and click **Install WinUSB**; no manual extraction is needed. The setup supports MALAHIT MLite/DSP receivers exposing STM32 DFU `0483:DF11`, and does not flash firmware. [Details and source](tools/dfu-driver/README.md).

The command-line scripts below are still here for offline use and for advanced users.

This is a standalone firmware flashing toolkit for the Malachite DSP (MLite-880) receiver.
Supports Windows, macOS, and Linux.
**Tested successfully on: Windows 10/11, macOS (Intel), and Ubuntu Linux.**

Developed by: Alexander Lavrinovich
GitHub: https://github.com/Alex-Electron
Email: EU1L@mail.ru

If the flasher saved you time, it would be really nice of you to buy me a cup of coffee:

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/G2F222TXLI) [![DonationAlerts](https://img.shields.io/badge/Donate-DonationAlerts-fb5b2d?style=for-the-badge&logo=donationalerts&logoColor=white)](https://www.donationalerts.com/r/alex_electron)

> For per-version firmware changes (compiled from the author's posts in the official Telegram chat), see [FIRMWARE_CHANGELOG.md](FIRMWARE_CHANGELOG.md). Firmware author: **RX9CIM (Георгий)**.

## 📥 New to GitHub? Download the Toolkit First

> Only needed for the command-line scripts. For the [Web Flasher](#-the-easiest-and-fastest-way-to-flash-the-web-flasher) you do not have to download anything.

You don't need a GitHub account or any knowledge of Git. The whole toolkit is one folder of files, and you grab it as a single ZIP.

1. Open the project page: **https://github.com/Alex-Electron/MLite-880_Flasher_Standalone_Universal**
2. Click the green **`< > Code`** button near the top of the file list.
3. Pick **Download ZIP** from the menu that drops down.
4. Find the `...-main.zip` file you just downloaded and unpack it:
   - **Windows** — right-click the ZIP, choose *Extract All*.
   - **macOS** — double-click the ZIP.
   - **Linux** — right-click, choose *Extract Here*, or run `unzip <file>.zip` in a terminal.
5. Open the unpacked folder. The flasher scripts and Windows drivers are in its root; the MLite-880 `.bin` files are in [`Firmware/MLite-880/`](Firmware/MLite-880/). [`Firmware/DSP4/`](Firmware/DSP4/) is reserved for future DSP4 releases.

Need an older or a specific version? Open the [Releases](https://github.com/Alex-Electron/MLite-880_Flasher_Standalone_Universal/releases) page, click a release, and download **Source code (zip)** under *Assets*.

Once the folder is on your computer, follow the flashing steps below.

## 🚀 How to Flash Firmware

1. All included MLite-880 firmware `.bin` files, including **1.63 dated December 30, 2026** (rebuilt by the author after the December 29 test build), are in `Firmware/MLite-880/`. Put future MLite-880 `.bin` files in that same directory; the flasher will detect them automatically. Keep DSP4 images in `Firmware/DSP4/` when support for that model is added.
2. Connect your receiver to your computer via USB.
3. Put the receiver into **DFU mode**: Press and hold the **1** button, turn on the radio, wait for 3 seconds, then release the **1** button. The radio will now be in DFU mode.
4. Run the flasher:
   - **Windows:** Double-click `flash_MLite880.bat`.
   - **macOS / Linux:** Open Terminal and run `./flash_MLite880.sh`.
5. Follow the on-screen menu to select the firmware version.

To inspect the firmware list without connecting a receiver, run `./flash_MLite880.sh --list-firmware` on macOS/Linux or `flash_MLite880.bat --list-firmware` on Windows. Both scripts resolve the firmware directory relative to themselves, so they also work when launched from another working directory.

That's it. Starting from v2.0.0 the script automatically:
- detects whether the receiver is in DFU mode and visible on the USB bus;
- on macOS — offers to automatically install Homebrew and `dfu-util` if missing;
- on Debian/Ubuntu — offers to automatically install `dfu-util` via `apt`;
- on Linux/macOS — re-runs itself with `sudo` if raw USB access is denied;
- on Windows — detects a missing WinUSB driver and installs it silently (admin elevation handled automatically).

---

## 🛠️ Setup & Troubleshooting

### 🪟 Windows: USB Driver
Since v2.0.0 the `.bat` installs the WinUSB driver **silently** when needed. If the STM32 BOOTLOADER device is on the USB bus but the WinUSB driver is missing, the script:

1. Requests administrator rights (one UAC prompt).
2. Runs the bundled `qmk_driver_installer.exe` using a CSV entry for WinUSB and VID:PID `0483:DF11` — installs the driver after administrator approval.
3. Continues to the firmware selection automatically.

**First-run note:** because the installer is an unsigned binary from a GitHub release, Windows SmartScreen may show a warning the very first time. Click **More info → Run anyway** once and Windows will remember it by hash.

If something goes wrong with the silent install, the script falls back to the interactive Zadig utility. You can also install the driver manually:
1. Run `tools/zadig-2.9.exe`.
2. Click `Options` -> `List All Devices`.
3. Select `STM32 BOOTLOADER` from the list.
4. Ensure the target driver is set to `WinUSB`.
5. Click `Install Driver` and wait for completion.

### 🍎 macOS
1. The script will **automatically offer to install** `Homebrew` and `dfu-util` for you if they are missing.
2. Root privileges (sudo) are usually **not required**.
3. If the device is not found, check **System Settings > Privacy & Security** to ensure USB accessories are allowed.

### 🐧 Linux (Ubuntu, Debian, Fedora, RHEL, Arch, openSUSE, etc.)

**Debian / Ubuntu:**
The script will **automatically offer to install** `dfu-util` via `apt` if it is missing.

**Other Distributions:**
Install `dfu-util` manually for your distro:
```bash
# Fedora / RHEL
sudo dnf install dfu-util
# Arch
sudo pacman -S dfu-util
# openSUSE
sudo zypper install dfu-util
```

By default, raw USB access on Linux requires root privileges. The script handles this automatically — if it detects an access error, it re-runs itself with `sudo` (you will be prompted for your password once).

If you prefer to avoid `sudo` entirely, install a udev rule once:
```bash
echo 'SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="df11", MODE="0666"' | sudo tee /etc/udev/rules.d/50-dfu-malachite.rules
sudo udevadm control --reload-rules
```
After this, unplug and reconnect the receiver. From then on the script runs without elevation.

---

## 🧰 Included Utility Tools

The `tools/` folder contains additional scripts to clean up your system environment after flashing or testing:

- **`tools/cleanup_drivers.bat` (Windows):** Removes the installed STM32 WinUSB drivers from your Windows system. Useful if you encounter driver conflicts or want a clean slate.
- **`tools/cleanup_mac.sh` (macOS):** Removes `dfu-util` and offers to completely uninstall Homebrew from your Mac. Useful for restoring a test environment to its original state.

---

## 🔍 Technical Quirks & OS Behaviors

This flasher employs a few technical tricks to provide a seamless experience across platforms:

- **The Exit Code 74 (All Systems):** Upon a successful flash, `dfu-util` sends a `:leave` command to the microcontroller. The device immediately resets and disconnects from the USB bus. Consequently, `dfu-util` fails to close the connection cleanly and returns an `Exit Code 74 (Error during download get_status)`. The scripts are designed to intercept this:
  - The **Windows (`.bat`)** script actively probes the USB bus post-flash. If the DFU device has disappeared, it correctly registers this as a "Success".
  - The **macOS/Linux (`.sh`)** script captures `stdout` in real-time. If it spots the phrase *"File downloaded successfully"*, it overrides the exit code and registers a "Success".
- **PnP Restart (Windows):** When the WinUSB driver is silently installed for the first time, Windows needs to "bind" it to the already connected device. Instead of asking you to physically unplug and replug the receiver, the `.bat` script uses `pnputil /restart-device` to programmatically reboot the USB port.

---

## ⚖️ Third-Party Software & Disclaimer
This repository bundles tools licensed under GPL/LGPL for convenience.
- **dfu-util**: https://dfu-util.sourceforge.net/ (GPLv2)
- **libusb**: https://libusb.info/ (LGPL)
- **Zadig**: https://zadig.akeo.ie/ (GPLv3)
- **qmk_driver_installer**: https://github.com/qmk/qmk_driver_installer (GPLv3 / LGPLv3, fork of libwdi) — used for silent WinUSB driver installation. Verify integrity with the bundled `qmk_driver_installer.exe.sha256`.
- **Firmware Files (.bin):**
  - Official Telegram Group: https://t.me/MalahitReceiver/409671
  - Official Website: https://elecevolve.com/download/
  - Facebook Group: https://www.facebook.com/groups/1604528603918557/

**DISCLAIMER:** This software is provided "AS IS". The author is NOT responsible for any damage ("bricking") to your device. Flash at your own risk!
