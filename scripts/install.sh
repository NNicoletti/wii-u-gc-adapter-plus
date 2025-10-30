#!/bin/bash

INSTALL_DIR="gcn-adapter-driver"
PWD=$(pwd)

DRIVER_FILE="wii-u-gc-adapter"
SERVICE_NAME="gcn-steamdeck-driver.service"
SERVICE_FILE="/etc/systemd/system/${SERVICE_NAME}"

SVC_DIR="/opt/zei/gcn-driver"
START_SCRIPT="${SVC_DIR}/start-wii-u-gc-adapter.sh"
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
echo "Beginning installation..."

cd ${INSTALL_DIR}
./install-gcn-adapter.sh ${DRIVER_FILE} ${SERVICE_NAME} ${SERVICE_FILE} ${START_SCRIPT} ${SVC_DIR} || exit 1
cd -

echo ""
echo "Cleaning up"

sudo rm -rf $(pwd)/{${INSTALL_DIR},install.sh} 
