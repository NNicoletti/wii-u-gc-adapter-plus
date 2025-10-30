#!/bin/bash

DRIVER_FILE=$1
SERVICE_NAME=$2
SERVICE_FILE=$3
START_SCRIPT=$4
SVC_DIR=$5

if [ -z ${DRIVER_FILE} ]; then 
    echo "Driver file missing"
    exit 1
fi

if [ -z ${SERVICE_NAME} ]; then 
    echo "Service name missing"
    exit 1
fi

if [ -z ${SERVICE_FILE} ]; then 
    echo "Service file missing"
    exit 1
fi

if [ -z ${START_SCRIPT} ]; then 
    echo "Start script not defined"
    exit 1
fi

if [ -z ${SVC_DIR} ]; then 
    echo "Service directory not defined"
    exit 1
fi

echo "Setting up system files..."

sudo mkdir -p ${SVC_DIR} || exit 1
sudo mv ${PWD}/${DRIVER_FILE} ${SVC_DIR} || exit 1
sudo mv ${PWD}/uninstall.sh ${SVC_DIR} || exit 1

sudo tee "${SERVICE_FILE}" > /dev/null <<EOF
[Unit]
Description=Driver for official Gamecube adapter compatibility for the Steamdeck - forked from krisutofu/wii-u-gc-adapter-plus. See: https://github.com/krisutofu/wii-u-gc-adapter-plus

[Service]
ExecStart=/bin/bash ${START_SCRIPT}
TimeoutStartSec=10m
Restart=on-success
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
EOF

sudo tee "${START_SCRIPT}" > /dev/null <<EOF
modprobe uinput
.${SVC_DIR}/${DRIVER_FILE} --enable-abxyz
EOF

sudo chown -R deck:deck ${SVC_DIR}
sudo chmod 0700 "${START_SCRIPT}"
sudo chown root:root "${START_SCRIPT}"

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
