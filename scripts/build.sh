#!/bin/bash

INSTALLER_DIR="gcn-adapter-driver-installer"
ARTIFACT_DIR="${INSTALLER_DIR}/gcn-adapter-driver"
PWD=$(pwd)

make all || exit 1

mkdir -p artifact/${ARTIFACT_DIR}

cp ${PWD}/scripts/install.sh artifact/${INSTALLER_DIR}
cp ${PWD}/INSTALL.txt artifact/${INSTALLER_DIR}

cp ${PWD}/scripts/install-gcn-adapter.sh artifact/${ARTIFACT_DIR}
cp ${PWD}/scripts/uninstall.sh artifact/${ARTIFACT_DIR}
cp ${PWD}/wii-u-gc-adapter artifact/${ARTIFACT_DIR}

cd artifact/
ls -la
tar -cvf ../${INSTALLER_DIR}.tgz ${INSTALLER_DIR}
cd -
