#!/bin/bash

DRIVER_FILE="wii-u-gc-adapter"
SERVICE_NAME="gcn-steamdeck-driver.service"
SERVICE_FILE="/etc/systemd/system/${SERVICE_NAME}"

SVC_DIR="/opt/zei/gcn-driver"
START_SCRIPT="${SVC_DIR}/start_gcn_driver.sh"
DRIVER_PATH="${SVC_DIR}/${DRIVER_FILE}"

echo "Stopping service ${SERVICE_NAME}"
sudo systemctl stop ${SERVICE_NAME}
echo ""

echo "Disabling service ${SERVICE_NAME}"
sudo systemctl disable ${SERVICE_NAME}
echo ""

echo "Reloading the daemon..."
sudo systemctl daemon-reload
echo "Daemon reloaded"
echo ""
echo "Cleaning up files related to ${SERVICE_NAME}"
sudo rm -rf ${SERVICE_FILE}
sudo rm -rf /opt/zei/
sudo rm -rf $(pwd)/uninstaller.sh