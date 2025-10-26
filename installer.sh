#!/bin/bash

DRIVER_FILE="wii-u-gc-adapter"
SERVICE_NAME="gcn-steamdeck-driver.service"
SERVICE_FILE="/etc/systemd/system/${SERVICE_NAME}"

SVC_DIR="/opt/zei/gcn-driver"
DRIVER_PATH="${SVC_DIR}/${DRIVER_FILE}"

echo "Welcome to the Wii U GCN Adapter Driver Installer! This driver was intentionally modified to work with Rivals of Aether 2. 
I am unsure if it will work for any other games, but in my testing with RoA2 it was just fine. 

    Proceed with caution if you want to play any other games with this!

The installation will proceed now."

echo "You will need to set your password either in system settings or here using the command 'passwd'"
echo "If you have not done so, exit the installer with Ctrl+C and do so first"

echo ""

read -r -p "Is your password setup? [Y/n] " confirm

if [[ $confirm =~ ^[Yy]$ ]]; then
    echo "Continuing with installation"
else
    echo "Aborting installation"
    exit 0
fi

echo ""
echo "This application requires root permissions to run."
read -r -s -p "Enter your device password (it won't appear on the command line): " PASSWORD

echo ""
if echo "$PASSWORD" | sudo -S -k -p "" true 2>/dev/null; then
    echo "Password is correct for user `whoami`."
else
    echo "Incorrect password for user `whoami`."
    echo "Make sure your password is set and that you entered it correctly"
    exit 1
fi

echo ""
echo "Setting up system files..."

sudo mkdir -p ${SVC_DIR} || exit 1
sudo mv $(pwd)/${DRIVER_FILE} ${SVC_DIR} || exit 1

sudo tee "${SERVICE_FILE}" > /dev/null <<EOF
[Unit]
Description=Driver for official Gamecube adapter compatibility for the Steamdeck - forked from krisutofu/wii-u-gc-adapter-plus. See: https://github.com/krisutofu/wii-u-gc-adapter-plus

[Service]
ExecStart=/bin/bash -c 'modprobe uinput; .${SVC_DIR}/${DRIVER_FILE}'
TimeoutStartSec=10m
Restart=on-success
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
EOF

sudo chown -R deck:deck ${SVC_DIR}

echo "Restarting systemctl daemon..."
sudo systemctl daemon-reload || exit 1

echo "Daemon restarted. Enabling GCN Adapter service..."
sudo systemctl enable "${SERVICE_NAME}" || exit 1

echo "Service $SERVICE_NAME installed and enabled."
echo "Beginning GCN Adapter service..."

sudo systemctl start "${SERVICE_NAME}" || exit 1
echo "Verifying ${SERVICE_NAME} has started successfully..."

if systemctl is-active --quiet ${SERVICE_NAME}; then
    echo "${SERVICE_NAME} is enabled and active."
else
    echo "${SERVICE_NAME} is inactive. Verify status with \"systemctl status ${SERVICE_NAME}\""
    exit 1
fi

echo "GCN Adapter service has started! Have fun!"
echo ""
echo "Cleaning up"

sudo rm -rf $(pwd)/{gcn-adapter-driver.tgz,installer.sh}  