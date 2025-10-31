#!/bin/bash

PKG_NAME="wii-u-gc-adapter"
PKG_VER="0.5"
PKG_DIR="${PKG_NAME}-${PKG_VER}"
PKG_BUILD_DIR="package"

INSTALLER_DIR="gcn-adapter-driver-installer"
PWD=$(pwd)

# make all || exit 1

rm -rf artifact/*
mkdir -p "artifact/${PKG_DIR}"

cp ${PWD}/INSTALL.txt artifact/${PKG_DIR}
cp ${PWD}/Makefile artifact/${PKG_DIR}
cp ${PWD}/wii-u-gc-adapter.c artifact/${PKG_DIR}
cp ${PWD}/LICENSE artifact/${PKG_DIR}
cp ${PWD}/scripts/gcn-steamdeck-driver.service artifact/${PKG_DIR}

cd artifact/
ls -la
tar -cvf ../${PKG_BUILD_DIR}/${PKG_DIR}.tar.gz ${PKG_DIR}
cd -
cp ${PKG_BUILD_DIR}/${PKG_DIR}.tar.gz /home/nick/${PKG_BUILD_DIR}
cp ${PKG_BUILD_DIR}/PKGBUILD /home/nick/${PKG_BUILD_DIR}
cp ${PKG_BUILD_DIR}/wii-u-gc-adapter.install /home/nick/${PKG_BUILD_DIR}
