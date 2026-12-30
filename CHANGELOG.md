# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.12.0] - 2026-12-30

### Added
- Added MLite-880 firmware **1.63 dated 2026-12-30** as `Firmware/MLite-880/MLite880_v1.63_20261230.bin`, extracted unchanged from RX9CIM's Telegram archive `MLite880_1_63_301226.zip`. It is a different binary from the 2026-12-29 1.63 test build, which stays in the repository. **The author posted this build without a change list**; shortly before it he wrote that he had found the bug. A user reported that clicks when tuning across strong HF broadcast stations are gone, and the author replied that it was good the firmware fixed the clicks. Source, exact quotes, translations and checksums are in [firmware notes](FIRMWARE_CHANGELOG.md).

### Changed
- Bumped the command-line flasher version to **2.12.0** and updated the included-firmware note in both READMEs.

## [2.11.0] - 2026-12-29

### Added
- Added MLite-880 firmware **1.63 dated 2026-12-29** as `Firmware/MLite-880/MLite880_v1.63_20261229.bin`, extracted unchanged from RX9CIM's Telegram archive. **Test build: the author asks users to test it.** The author's note reports an increased S-meter range and SQL corresponding to the S-meter. Source, exact note, translation and checksums are in [firmware notes](FIRMWARE_CHANGELOG.md).

### Changed
- Bumped the command-line flasher version to **2.11.0** and updated the included-firmware note in both READMEs.

## [2.10.0] - 2026-12-22

### Added
- Single-file Windows WinUSB setup for MALAHIT receivers exposing STM32 DFU `0483:DF11`; original libwdi/QMK and Zadig tools are embedded unchanged. The helper checks the present device count, rechecks after elevation, and verifies the bound WinUSB service. See [source and limitations](tools/dfu-driver/README.md).
- Web Flasher **v0.1.23**: USB help dialog with a direct EXE download, five UI languages and platform-specific advice. Cancelling the chooser no longer produces driver advice. Browser permission errors do not offer a driver installer. The exact device returned by the chooser is used, and failed opening attempts release USB handles.
- Added MLite-880 firmware **1.61 dated 2026-10-14** as `Firmware/MLite-880/MLite880_v1.61_20261014.bin`, extracted unchanged from the author's Telegram archive. The existing command-line and web flashers discover it automatically. Source and checksums are in [firmware notes](FIRMWARE_CHANGELOG.md).
- Added MLite-880 firmware **1.62 dated 2026-12-18** as `Firmware/MLite-880/MLite880_v1.62_20261218.bin`, extracted unchanged from the author's Telegram archive. The author's change list has 22 items (CW decoder, RDS clock, pseudo-stereo, airband and 2 m scanning, many fixes); the author states that none of the changes has been tested on the receiver. Details and checksums are in [firmware notes](FIRMWARE_CHANGELOG.md).

### Changed
- Bumped the command-line flasher version to **2.10.0** and updated the included-firmware note in both READMEs.

## [2.9.0] - 2026-10-13

### Changed
- Moved all 13 MLite-880 BINs into `Firmware/MLite-880/`; reserved `Firmware/DSP4/` for future DSP4 releases.
- Updated Windows and macOS/Linux flash scripts to resolve the MLite-880 directory relative to the script. Both support `--list-firmware` for a hardware-free listing check.
- Updated Web Flasher to **v0.1.22**: its GitHub API list is scoped to `Firmware/MLite-880/`, and its existing GitHub download and integrity check use the returned file URLs and hashes.
- Updated both READMEs for the new paths.
- Added a firmware-layout check on Windows, macOS, and Linux in GitHub Actions.

## [2.8.0] - 2026-10-12

### Added
- Added the 2026-10-11 MLite-880 firmware 1.60 test build: **MLite880_v1.60_20261011.bin**. User testing in the Malahit Telegram chat reports improved medium-wave DRM Mode A reception; the author did not publish a formal change list for this build. See [firmware notes](FIRMWARE_CHANGELOG.md).

### Changed
- Bumped the command-line flasher version to **2.8.0** and updated the included-firmware date in both READMEs.
- Updated the Web Flasher to **v0.1.21** with a firmware-notes link beside the file picker.

## [2.7.0] - 2026-10-02

### Added
- Added firmware 1.60 test build `2044` with DRM reception and AAC, HE-AAC, and xHE-AAC support.
- The web flasher now shows the write stage and progress percentage in its header and browser tab.

## [2.6.0] - 2026-06-11

### Added
- Added new firmware: **MLite880_v1.58_20260611.bin**.

### Changed
- Bumped script version to **2.6.0** in `flash_MLite880.sh`, `flash_MLite880.bat`, `README.md`, and `README_RU.md`.

## [2.5.0] - 2026-06-08

### Added
- Added new firmware: **MLite880_v1.57_20260608.bin**.

### Changed
- Bumped script version to **2.5.0** in `flash_MLite880.sh`, `flash_MLite880.bat`, `README.md`, and `README_RU.md`.

## [2.4.3] - 2026-06-05

### Added
- **DFU device picker.** When more than one STM32 is in DFU mode at once, the flasher lists the devices (product name, serial, USB port) and lets you pick which one to flash, targeting it with `-S <serial>`. A single device is shown as a confirmation. The receiver's on-screen ID is presented as a template `XXXX-XXXX-XXXX-<group>-XXXX-XXXX` so you can match the 4th group against the screen.
- **Friendly product name** in the picker (e.g. `Malahit-Lite DFU`): macOS via `system_profiler`, Linux via sysfs, Windows via a best-effort PowerShell `Get-PnpDevice` call (falling back to `STM32 BOOTLOADER`).
- **Russian changelog** (`CHANGELOG_RU.md`) and a direct **Changelog** link in the header of both `README.md` and `README_RU.md`.

### Fixed
- **Linux: serial and name read as "UNKNOWN".** On some setups (e.g. a receiver behind VM USB passthrough) dfu-util cannot read the device's USB string descriptors and reports `UNKNOWN`, even though the kernel cached them at enumeration. The picker now reads the serial and product name from sysfs by USB path, so they stay correct (verified on Arch and Ubuntu VMs).
- **Misleading flashing-time message:** now says *"this takes about 3 minutes for 2 MB"* instead of *"5-15 seconds"* in both scripts.

### Changed
- Brighter (green) banner in `flash_MLite880.sh`.
- Bumped script version to **2.4.3** in `flash_MLite880.sh`, `flash_MLite880.bat`, `README.md`, and `README_RU.md`.

## [2.4.2] - 2026-06-05

### Fixed
- **Multiple DFU devices no longer block flashing** (issue #1) — the flasher now targets the STM32 explicitly via `dfu-util -d 0483:df11,0483:df11`, so a second DFU-capable device on the USB bus (e.g. a laptop webcam in DFU run-time mode) no longer makes dfu-util abort with *"More than one DFU capable device found"*. Both VID:PID pairs are required because a single pair only filters run-time devices, not ones already in DFU mode (verified on real hardware against dfu-util 0.11). On Windows the value is quoted so `cmd.exe` keeps the comma.
- **Windows: false "Flashing failed" report** — `flash_MLite880.bat` judged success by probing the USB bus after the flash, which is racy (on a VM the device can still appear for a moment right after `:leave`). It now treats dfu-util's exit code 74 (the expected post-`:leave` `get_status` error) or 0 as success, matching the firmware that was actually written. The live progress bar is preserved.

### Changed
- **Firmware menu now lists the newest version first and selects it by default** — pressing Enter flashes the latest firmware. Ordering is by the `YYYYMMDD` date embedded in each filename, so it stays correct even as the version numbering grows (e.g. v1.100 or v10.x).
- Bumped script version to **2.4.2** in `flash_MLite880.sh`, `flash_MLite880.bat`, `README.md`, and `README_RU.md`.

## [2.4.1] - 2026-06-05

### Added
- **Russian documentation** — full Russian translation of the README in `README_RU.md`, linked from a language switcher at the top of the English `README.md`.
- **"New to GitHub?" download guide** in `README.md` — a step-by-step walkthrough for first-time users: how to grab the toolkit as a ZIP from the green `Code` button (or the Releases page) and unpack it on Windows, macOS, or Linux.

### Changed
- Bumped script version to **2.4.1** in `flash_MLite880.sh`, `flash_MLite880.bat`, and `README.md`.

## [2.4.0] - 2026-06-02

### Added
- Added new firmware: **MLite880_v1.56_20260602.bin**.

### Changed
- Bumped script version to **2.4.0** in `flash_MLite880.sh` and `flash_MLite880.bat`.

## [2.3.0] - 2026-05-29

### Added
- **Arch Linux: Interactive Auto-Install** — if `dfu-util` is missing, the script now automatically offers to install it via `pacman` (`sudo pacman -Sy --noconfirm dfu-util`). Same one-click UX as Debian/Ubuntu. Tested on Arch Linux live ISO.
- **Fedora / RHEL: Interactive Auto-Install** — same auto-install flow via `dnf install -y dfu-util`.
- **openSUSE: Interactive Auto-Install** — same auto-install flow via `zypper install -y dfu-util`.

### Changed
- Refactored Linux install path in `flash_MLite880.sh`: shared logic extracted into a `_install_dfu_util_pkg` helper to avoid duplication across the four package managers. The existing `apt` branch behaves identically to v2.2.0.
- Bumped script version to **2.3.0** in `flash_MLite880.sh`, `flash_MLite880.bat`, and `README.md`.

## [2.2.0] - 2026-05-27

### Added
- Added new firmware: **MLite880_v1.55_20260527.bin**.

### Fixed
- **Windows: Version display in `flash_MLite880.bat`** — the script header still showed `v2.0.0`, even though the v2.1.0 changelog claimed it was bumped.
- **Windows: Removed orphaned dead code** at the end of `flash_MLite880.bat` (leftover PowerShell input-flush fragment from the v2.1.0 cleanup).
- **Removed `test_check.bat`** — local diagnostic script with a hardcoded absolute path, accidentally committed during v2.0.0 development.

### Changed
- Bumped script version to **2.2.0** in `flash_MLite880.sh` and `flash_MLite880.bat`.

## [2.1.0] - 2026-05-25

### Added
- Added new firmware: **MLite880_v1.54_20260526.bin**.

### Fixed
- **Windows: UI responsiveness at the end of the script**: Removed a slow PowerShell-based input buffer flush that caused a delay and required an extra keypress before displaying the final "Press any key" prompt.

### Changed
- Bumped script version to **2.1.0** in `flash_MLite880.sh` and `flash_MLite880.bat`.

## [2.0.0] - 2026-05-24

### Added
- **macOS: Interactive Auto-Install** — if Homebrew and/or `dfu-util` are missing, the script will automatically offer to install them.
- **Debian/Ubuntu: Interactive Auto-Install** — if `dfu-util` is missing, the script will automatically offer to install it via `apt`.
- **Auto-elevate to `sudo` on Linux/macOS** when raw USB DFU access is denied — no need to manually prefix `sudo` anymore.
- **Upfront USB device detection** across all platforms before firmware selection: `lsusb` on Linux, `system_profiler` on macOS, `pnputil` on Windows. The user gets a clear message ("device not in DFU mode" vs "driver missing") instead of confusing dfu-util errors.
- **Windows: Silent WinUSB driver install** — if the STM32 BOOTLOADER device is on the USB bus but the WinUSB driver is missing, the `.bat` self-elevates to Administrator and runs the bundled `qmk_driver_installer.exe`. No clicks required. It then programmatically restarts the USB port (`pnputil /restart-device`) to bind the driver without requiring a physical unplug/replug.
- Added `qmk_driver_installer.exe` (6.19 MB, SHA256 in sidecar file `qmk_driver_installer.exe.sha256`) for silent WinUSB installation.
- Added a `tools/` folder containing cleanup scripts for testing and environment resets: `cleanup_drivers.bat` (Windows, handles UTF-16 INF files) and `cleanup_mac.sh` (macOS).

### Fixed
- **False-positive failure on a successful flash (Exit Code 74)**: Both `.sh` and `.bat` scripts now correctly interpret Exit Code 74 combined with device disconnection (or log verification) as a successful flash.
- **Windows false-positive success on driver failure**: Fixed a bug where a `LIBUSB_ERROR_NOT_SUPPORTED` failure on Windows was incorrectly reported as a success. The `.bat` script now strictly verifies that the exit code is 74 *and* the device is no longer on the bus, while maintaining the native `dfu-util` real-time progress bar (avoiding carriage return rendering issues caused by PowerShell pipes).
- `udev` hint after a flash failure now matches all Linux distros (`linux*` in `$OSTYPE`).

### Changed
- Bumped script version to **2.0.0** in `flash_MLite880.sh` and `flash_MLite880.bat`.

## [1.2.1] - 2026-05-23

### Fixed
- Improved OS detection logic to correctly handle bundled binaries on Windows while using system binaries on macOS and Linux.
- Fixed 'Permission denied' error when running the bash script on Linux/macOS.

## [1.2.0] - 2026-05-23

### Fixed
- Fixed flashing speed and reliability by switching to **Sector-by-Sector erase** mode (matching official ST utility behavior).
- Fixed issues with bundled binaries not being correctly detected in Windows Git Bash.
- Removed invalid `:verify` modifier that caused `dfu-util` to crash.
- Restored `:leave` modifier for automatic device reboot after a successful flash.

### Added
- Unified naming convention for all firmware files (`MLite880_vX.XX_YYYYMMDD.bin`) for better sorting and clarity.
- Interactive selection menu in both `.bat` and `.sh` scripts now displays firmware file sizes and versions clearly.
- ANSI color output for the macOS/Linux script (`flash_MLite880.sh`).
- Explicit DFU mode instructions provided in the console before starting the flash process.
- Complete standalone package: bundled `dfu-util`, `libusb`, and `Zadig` for Windows users.

## [1.0.1] - 2026-05-23

### Added
- Added clear instructions on how to enter DFU mode to `README.md` and script outputs.
- Added firmware source links to the disclaimer.
- Initial versioning display in scripts.

## [1.0.0] - 2026-05-23

### Added
- Initial release of the Universal Flasher for Malachite DSP (MLite-880).
- Windows batch script (`flash_MLite880.bat`) with interactive menu.
- macOS / Linux bash script (`flash_MLite880.sh`) with interactive menu.
- Added MIT License and initial documentation.

