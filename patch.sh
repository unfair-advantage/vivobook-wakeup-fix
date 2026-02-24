#!/usr/bin/env bash

set -euo pipefail

SERVICE_NAME="fix-wakeup.service"
SERVICE_PATH="/etc/systemd/system/${SERVICE_NAME}"

echo "Welcome to patcher"

# Ensure running as real root (not sudo)
if [[ "${EUID}" -ne 0 ]]; then
    echo "Error: this script must be run as root (not via sudo)."
    exit 1
fi

# Ensure systemd exists
if ! command -v systemctl >/dev/null 2>&1; then
    echo "Error: systemd not found. Unsupported system."
    exit 1
fi

# Ensure /proc/acpi/wakeup exists
if [[ ! -f /proc/acpi/wakeup ]]; then
    echo "Error: /proc/acpi/wakeup not found. ACPI wake control unavailable."
    exit 1
fi

# Create service file
cat > "${SERVICE_PATH}" <<EOF
[Unit]
Description=Disable RP12 wakeup trigger
After=multi-user.target

[Service]
Type=oneshot
ExecStart=/bin/sh -c 'echo "RP12" > /proc/acpi/wakeup'
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
EOF

# Set safe permissions
chmod 644 "${SERVICE_PATH}"

# Reload and enable service
systemctl daemon-reload
systemctl enable "${SERVICE_NAME}" >/dev/null
systemctl start "${SERVICE_NAME}"

echo "Patched OS succesfully."
echo
read -r -p "Reboot now? Y/n: " answer

case "${answer,,}" in
    y|"")
        reboot
        ;;
    n)
        exit 0
        ;;
    *)
        exit 0
        ;;
esac
