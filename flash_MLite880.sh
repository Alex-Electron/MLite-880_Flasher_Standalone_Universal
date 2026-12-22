#!/bin/bash

# ===================================================
#  Malachite DSP Firmware Flasher for macOS / Linux
#  v2.10.0 - Universal Stable Edition
#  Created by: Alexander Lavrinovich
#  GitHub: https://github.com/Alex-Electron
#  Email: EU1L@mail.ru
# ===================================================

# ANSI Color Codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BANNER='\033[1;92m'
NC='\033[0m'

echo -e "${BANNER}===================================================${NC}"
echo -e "${BANNER}            Malachite DSP Flasher v2.10.0          ${NC}"
echo -e "${BANNER}===================================================${NC}"
echo ""

DIR="$( cd -P "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

FW_DIR="$DIR/Firmware/MLite-880"

list_firmware() {
    # Build the firmware list newest-first. Sort by the YYYYMMDD date embedded at the
    # end of each filename (MLite880_vX.YY_YYYYMMDD.bin) rather than by raw name, so the
    # newest stays option [1] even when the version-number width changes (e.g. v1.100 or
    # v10.xx) — an 8-digit date always sorts both lexically and chronologically.
    valid_files=()
    count=0
    while IFS= read -r file; do
        [ -n "$file" ] && [ -f "$file" ] && { valid_files+=("$file"); count=$((count+1)); }
    done < <(
        for f in "$FW_DIR"/*.bin; do
            [ -e "$f" ] || continue
            d=$(basename "$f" | grep -oE '[0-9]{8}' | tail -1)
            printf '%s\t%s\n' "${d:-00000000}" "$f"
        done | sort -rn | cut -f2-
    )

    if [ "$count" -eq 0 ]; then
        echo -e "${RED}[ERROR] No .bin firmware files found in Firmware/MLite-880!${NC}"
        return 1
    fi

    echo -e "${GREEN}Available firmware files:${NC}"
    echo "---------------------------------------------------"
    i=1
    for file in "${valid_files[@]}"; do
        filename=$(basename "$file")
        if [[ "$OSTYPE" == "darwin"* ]]; then
            filesize=$(stat -f%z "$file" 2>/dev/null)
        else
            filesize=$(stat -c%s "$file" 2>/dev/null)
        fi
        echo -e "  [$i] $filename (${YELLOW}$((filesize/1024)) KB${NC})"
        i=$((i+1))
    done
    echo "---------------------------------------------------"
    echo ""

}

if [ "${1:-}" = "--list-firmware" ]; then
    list_firmware
    exit $?
fi

# Smart DFU binary detection
# On Windows/GitBash: prefer bundled .exe
# On macOS/Linux: use system-installed dfu-util
DFU_BIN="dfu-util"
if [[ "$OSTYPE" == "msys"* || "$OSTYPE" == "cygwin"* || "$OSTYPE" == "win32"* ]]; then
    if [ -f "$DIR/dfu-util.exe" ]; then
        DFU_BIN="$DIR/dfu-util.exe"
    fi
fi

# Check if binary exists or is in PATH
if ! command -v "$DFU_BIN" &> /dev/null && [ ! -f "$DFU_BIN" ]; then
    echo -e "${RED}[ERROR] dfu-util is not installed.${NC}"
    if [[ "$OSTYPE" == "darwin"* ]]; then
        if ! command -v brew &> /dev/null; then
            echo -e "${YELLOW}Homebrew is not installed but is required to install dfu-util.${NC}"
            read -p "Would you like to install Homebrew now? (y/n): " install_brew
            if [[ "$install_brew" =~ ^[Yy]$ ]]; then
                echo -e "${GREEN}Installing Homebrew...${NC}"
                /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
                # Activate Homebrew for the current session (Apple Silicon or Intel)
                if [ -x "/opt/homebrew/bin/brew" ]; then
                    eval "$(/opt/homebrew/bin/brew shellenv)"
                elif [ -x "/usr/local/bin/brew" ]; then
                    eval "$(/usr/local/bin/brew shellenv)"
                fi
            else
                echo -e "Please install Homebrew manually from https://brew.sh/"
                exit 1
            fi
        fi
        
        if command -v brew &> /dev/null; then
            read -p "Would you like to install dfu-util via Homebrew now? (y/n): " install_dfu
            if [[ "$install_dfu" =~ ^[Yy]$ ]]; then
                echo -e "${GREEN}Installing dfu-util...${NC}"
                brew install dfu-util
                DFU_BIN="dfu-util"
            else
                exit 1
            fi
        fi
        
        # Verify installation succeeded
        if ! command -v "$DFU_BIN" &> /dev/null; then
            echo -e "${RED}[ERROR] Failed to install dfu-util.${NC}"
            exit 1
        fi
    else
        # Auto-install prompt for major Linux distros (apt / pacman / dnf / zypper)
        _install_dfu_util_pkg() {
            local pkg_mgr="$1"
            local install_cmd="$2"
            read -p "Would you like to install dfu-util via ${pkg_mgr} now? (Requires sudo password) (y/n): " install_yn
            if [[ "$install_yn" =~ ^[Yy]$ ]]; then
                echo -e "${GREEN}Installing dfu-util...${NC}"
                eval "$install_cmd"
                DFU_BIN="dfu-util"
            else
                exit 1
            fi

            if ! command -v "$DFU_BIN" &> /dev/null; then
                echo -e "${RED}[ERROR] Failed to install dfu-util.${NC}"
                exit 1
            fi
        }

        if command -v apt &> /dev/null; then
            _install_dfu_util_pkg "apt" "sudo apt update && sudo apt install -y dfu-util"
        elif command -v pacman &> /dev/null; then
            _install_dfu_util_pkg "pacman" "sudo pacman -Sy --noconfirm dfu-util"
        elif command -v dnf &> /dev/null; then
            _install_dfu_util_pkg "dnf" "sudo dnf install -y dfu-util"
        elif command -v zypper &> /dev/null; then
            _install_dfu_util_pkg "zypper" "sudo zypper install -y dfu-util"
        else
            echo "To install it on Debian/Ubuntu: sudo apt install dfu-util"
            echo "To install it on Fedora/RHEL:   sudo dnf install dfu-util"
            echo "To install it on Arch:          sudo pacman -S dfu-util"
            echo "To install it on openSUSE:      sudo zypper install dfu-util"
            echo ""
            read -p "Press Enter to exit..."
            exit 1
        fi
    fi
fi

# Auto-elevate on Linux/macOS if raw USB access is denied.
# Works on any Linux distro (glibc or musl) and on macOS.
# Linux normally requires root for raw USB unless a udev rule is in place;
# macOS usually does not, but we keep the same safety net for edge cases.
if [[ "$OSTYPE" == "linux"* || "$OSTYPE" == "darwin"* ]]; then
    if [ "$(id -u)" -ne 0 ] && command -v sudo &> /dev/null; then
        dfu_probe="$("$DFU_BIN" -l 2>&1)"
        if echo "$dfu_probe" | grep -qiE 'LIBUSB_ERROR_ACCESS|cannot open|permission denied|operation not permitted'; then
            echo -e "${YELLOW}[INFO] USB access is denied for the current user.${NC}"
            echo -e "${YELLOW}       Re-running this script with sudo...${NC}"
            echo -e "${YELLOW}       Tip (Linux): install a udev rule to avoid sudo next time (see README).${NC}"
            echo ""
            exec sudo -E -- "$0" "$@"
        fi
    fi
fi

# USB device / driver diagnostics.
# Returns 0 = DFU device ready, 1 = device present but driver/permission issue, 2 = not present at all.
detect_dfu_device() {
    if "$DFU_BIN" -l 2>&1 | grep -q "Found DFU"; then
        return 0
    fi
    case "$OSTYPE" in
        linux*)
            if command -v lsusb &> /dev/null && lsusb 2>/dev/null | grep -qi "0483:df11"; then
                return 1
            fi
            ;;
        darwin*)
            if command -v system_profiler &> /dev/null && system_profiler SPUSBDataType 2>/dev/null | grep -qi "0xdf11"; then
                return 1
            fi
            ;;
        msys*|cygwin*|win32*)
            if command -v pnputil.exe &> /dev/null && pnputil.exe /enum-devices 2>/dev/null | grep -qiE "DF11|STM32 BOOTLOADER"; then
                return 1
            fi
            ;;
    esac
    return 2
}

print_device_help() {
    case $1 in
        1)
            echo -e "${YELLOW}[WARN] STM32 DFU device is present on the USB bus but dfu-util cannot open it.${NC}"
            case "$OSTYPE" in
                msys*|cygwin*|win32*)
                    echo -e "       Windows: the WinUSB driver is most likely missing."
                    echo -e "       Fix: run ${GREEN}zadig-2.9.exe${NC} (bundled), select ${GREEN}STM32 BOOTLOADER${NC},"
                    echo -e "            target driver ${GREEN}WinUSB${NC}, then click Install Driver."
                    ;;
                linux*)
                    echo -e "       Linux: missing udev rule or insufficient permissions."
                    echo -e "       Fix: install the udev rule from README, or re-run with sudo."
                    ;;
                darwin*)
                    echo -e "       macOS: USB accessory access may be blocked."
                    echo -e "       Fix: System Settings > Privacy & Security > allow USB accessories."
                    ;;
            esac
            ;;
        2)
            echo -e "${YELLOW}[WARN] STM32 DFU device (VID:PID 0483:df11) was not detected on the USB bus.${NC}"
            echo -e "       Checklist:"
            echo -e "         - USB cable is connected"
            echo -e "         - Receiver is powered on"
            echo -e "         - Receiver is in DFU mode (Hold '1', turn on, wait 3s, release)"
            ;;
    esac
}

# Up-front check so the user gets a clear message before selecting firmware.
detect_dfu_device
device_state=$?
if [ $device_state -ne 0 ]; then
    print_device_help $device_state
    echo ""
    read -p "Press Enter to retry detection, or Ctrl+C to abort..."
    detect_dfu_device
    device_state=$?
    if [ $device_state -ne 0 ]; then
        echo -e "${RED}[ERROR] DFU device still not ready. Aborting.${NC}"
        exit 1
    fi
fi
echo -e "${GREEN}[OK] DFU device detected and ready.${NC}"
echo ""

# --- DFU device selection ---
# dfu-util -l prints one "Found DFU: [VID:PID] ... serial=... path=..." line per alt
# setting, so we collect the STM32 (0483:df11) lines and dedupe by serial. We also
# look up each device's friendly USB product name (e.g. "Malahit-Lite DFU") from the
# OS, because dfu-util only reports the flash-layout name. If more than one STM32 is
# in DFU mode at once (rare), we let the user pick and target the choice with
# `-S <serial>`. The on-screen receiver ID and the USB serial are different encodings
# of the same chip UID — only the serial's last 4 digits appear on the screen, so we
# show those as a sanity-check.

# Capture the OS USB inventory once (macOS system_profiler is slow); used for the name.
_usb_inv=""
case "$OSTYPE" in
    darwin*) _usb_inv="$(system_profiler SPUSBDataType 2>/dev/null)" ;;
esac

# Resolve a DFU device's serial + product name. dfu-util -l sometimes reports them as
# "UNKNOWN" (e.g. a device behind VM USB passthrough, where dfu-util's libusb cannot read
# the string descriptors) even though the kernel cached them at enumeration. So on Linux we
# read both straight from sysfs by USB path; on macOS we key system_profiler on the serial.
# Sets _pick_serial / _pick_name.  $1 = USB path (e.g. 1-2.1)   $2 = dfu-util's serial.
_pick_serial=""; _pick_name=""
_resolve_dev() {
    _pick_serial=""; _pick_name=""
    case "$OSTYPE" in
        linux*)
            if [ -d "/sys/bus/usb/devices/$1" ]; then
                _pick_serial="$(cat "/sys/bus/usb/devices/$1/serial" 2>/dev/null)"
                _pick_name="$(cat "/sys/bus/usb/devices/$1/product" 2>/dev/null)"
            fi ;;
        darwin*)
            if [ -n "$2" ] && [ "$2" != "UNKNOWN" ]; then
                _pick_serial="$2"
                _pick_name="$(printf '%s\n' "$_usb_inv" | awk -v want="$2" '
                    /:[[:space:]]*$/ { nm=$0; sub(/^[[:space:]]+/,"",nm); sub(/:[[:space:]]*$/,"",nm) }
                    /Serial Number:/ { s=$0; sub(/.*Serial Number:[[:space:]]*/,"",s); if (s==want) { print nm; exit } }')"
            fi ;;
    esac
    # fall back to dfu-util's own serial if the OS layer gave nothing usable
    if [ -z "$_pick_serial" ] || [ "$_pick_serial" = "UNKNOWN" ]; then
        if [ -n "$2" ] && [ "$2" != "UNKNOWN" ]; then _pick_serial="$2"; else _pick_serial=""; fi
    fi
    [ -n "$_pick_name" ] || _pick_name="STM32 BOOTLOADER"
}

DFU_SELECT=()                       # extra dfu-util args to target the chosen device
sel_serials=()
sel_paths=()
sel_names=()
while IFS= read -r _line; do
    case "$_line" in
        *"Found DFU: [0483:df11]"*)
            _ser="${_line##*serial=\"}"; _ser="${_ser%%\"*}"
            _pth="${_line##*path=\"}";   _pth="${_pth%%\"*}"
            # dedupe by USB path (reliable even when the serial reads as UNKNOWN)
            _dup=0
            for _p in "${sel_paths[@]}"; do [ "$_p" = "$_pth" ] && _dup=1 && break; done
            if [ "$_dup" -eq 0 ]; then
                _resolve_dev "$_pth" "$_ser"
                sel_serials+=("$_pick_serial")
                sel_paths+=("$_pth")
                sel_names+=("$_pick_name")
            fi
            ;;
    esac
done <<EOF
$("$DFU_BIN" -l 2>/dev/null)
EOF

_devn=${#sel_serials[@]}
if [ "$_devn" -gt 1 ]; then
    echo -e "${GREEN}More than one STM32 DFU device is connected:${NC}"
    echo "---------------------------------------------------"
    _i=1
    for _ser in "${sel_serials[@]}"; do
        echo -e "  [$_i] ${sel_names[$_i-1]}   serial ${YELLOW}${_ser:-n/a}${NC}   USB port ${sel_paths[$_i-1]:-n/a}"
        echo -e "        on-screen ID:  ${YELLOW}XXXX-XXXX-XXXX-${_ser: -4}-XXXX-XXXX${NC}"
        _i=$((_i+1))
    done
    echo "---------------------------------------------------"
    echo -e "${YELLOW}Which is which?${NC} On each receiver's screen, check that the 4th group of its ID"
    echo -e "      matches the one shown above. You can also unplug one or match the USB port."
    echo ""
    read -p "Select the device to flash (1-$_devn): " _dchoice
    if ! [[ "$_dchoice" =~ ^[0-9]+$ ]] || [ "$_dchoice" -lt 1 ] || [ "$_dchoice" -gt "$_devn" ]; then
        echo -e "${RED}[ERROR] Invalid device selection!${NC}"
        exit 1
    fi
    DFU_SELECT=(-S "${sel_serials[$_dchoice-1]}")
    echo -e "${YELLOW}Target: ${sel_names[$_dchoice-1]}  serial ${sel_serials[$_dchoice-1]}  (screen 4th group ${sel_serials[$_dchoice-1]: -4})${NC}"
    echo ""
elif [ "$_devn" -eq 1 ] && [ -n "${sel_serials[0]}" ]; then
    echo -e "${GREEN}[OK] Target: ${sel_names[0]}  serial ${sel_serials[0]}${NC}"
    echo -e "     On the receiver's screen (in DFU) you'll see an ID like this:"
    echo -e "         ${YELLOW}XXXX-XXXX-XXXX-${sel_serials[0]: -4}-XXXX-XXXX${NC}"
    echo -e "     Check that the 4th group reads ${YELLOW}${sel_serials[0]: -4}${NC} (the X groups differ per unit)."
    echo ""
fi

list_firmware || exit 1

read -p "Select a firmware to flash (1-$count) [Enter = 1, newest]: " choice
choice="${choice:-1}"
if ! [[ "$choice" =~ ^[0-9]+$ ]] || [ "$choice" -lt 1 ] || [ "$choice" -gt "$count" ]; then
    echo -e "${RED}[ERROR] Invalid selection!${NC}"
    exit 1
fi

selected_file="${valid_files[$choice-1]}"
selected_filename=$(basename "$selected_file")

echo -e "\n${YELLOW}Selected: $selected_filename${NC}"
echo "1. Connect USB."
echo "2. Put receiver into DFU mode (Hold '1', turn on, wait 3s)."
echo ""
read -p "Press Enter when ready to flash..."

echo -e "\n${YELLOW}===================================================${NC}"
echo -e "${YELLOW}FLASHING... (this takes about 3 minutes for 2 MB)${NC}"
echo -e "${YELLOW}DO NOT DISCONNECT!${NC}"
echo -e "${YELLOW}===================================================${NC}"

# Execute flashing command and capture both stdout/stderr while still showing them live.
# We need the captured output to detect the real success even when dfu-util returns
# a non-zero exit code due to the device rebooting right after `:leave`.
DFU_LOG="$(mktemp 2>/dev/null || echo "/tmp/dfu_log.$$")"
# -d 0483:df11,0483:df11 targets only our STM32 (already in DFU mode). Without it dfu-util
# aborts with "More than one DFU capable device" when another DFU-capable device (e.g. a
# laptop webcam) shares the USB bus. BOTH VID:PID pairs are required: a single pair filters
# only run-time devices, not ones already in DFU mode (verified against dfu-util 0.11).
"$DFU_BIN" -d 0483:df11,0483:df11 "${DFU_SELECT[@]}" -a 0 -s 0x08000000:force:leave -D "$selected_file" 2>&1 | tee "$DFU_LOG"
RESULT=${PIPESTATUS[0]}

# A successful flash is indicated by "File downloaded successfully" in the dfu-util output.
# After that, dfu-util sends a `leave` request, the device immediately resets and detaches
# from USB, and dfu-util reports `Error during download get_status` and exits with 74.
# This is expected behaviour, not a real failure.
if grep -q "File downloaded successfully" "$DFU_LOG"; then
    echo -e "\n${GREEN}===================================================${NC}"
    echo -e " [SUCCESS] Firmware flashed successfully!"
    echo -e " The receiver should reboot automatically."
    echo -e "${GREEN}===================================================${NC}"
    RESULT=0
else
    echo -e "\n${RED}[ERROR] Flashing failed with exit code $RESULT${NC}"
    if [[ "$OSTYPE" == "linux"* ]]; then
        echo -e "${YELLOW}Hint:${NC} Check your udev rules (see README.md)"
    fi
fi
rm -f "$DFU_LOG"

echo ""
read -p "Press Enter to exit..."
