#!/bin/bash
# Author  : Gaston Gonzalez
# Date    : 31 December 2026
# Purpose : Build Data2g native only
#
# WARNING: Data2g in EmComm Tools will be version pinned to 1.0.1.
#          Supporting a native build has been a moving target. Builds
#          from last month that worked are now failing due to ever
#          changing dependencies. This script applies several patches
#          to allow for a build as of the 1.0.1 on 12/31/26.
set -e
trap 'last_command=$current_command; current_command=$BASH_COMMAND' DEBUG
trap 'et-log "\"${last_command}\" command failed with exit code $?."' ERR

. ./env.sh
. ../overlay/opt/emcomm-tools/bin/et-common

export PYTHON=/opt/python/bin/python3.11
export JOBS=4

APP=Data2G
VERSION=1.0.1
APP_AND_VERSION="${APP}-${VERSION}"
GIT_TAG="v1.0.1"
GIT_URL="https://github.com/arodland/Data2G.git"
GIT_WORKSPACE="${APP}"
INSTALL_DIR="/opt/${APP_AND_VERSION}"
LINK_PATH="/opt/${APP}"

et-log "Installing ${APP} ${VERSION}..."

et-log "Installing build dependencies..."

${PYTHON} -m pip install \
  scipy \
  pybind11

apt install \
  ninja-build \
  qt6-base-dev \
  qt6-multimedia-dev \
  -y

CWD_DIR=$(pwd)

cd "${ET_SRC_DIR}"

[[ ! -e ${GIT_WORKSPACE} ]] && git clone ${GIT_URL} ${GIT_WORKSPACE}

cd ${GIT_WORKSPACE}
# Shallow clone this repo as there is ~157 MB historical blobs
git clone --depth 1 --branch "${GIT_TAG}" "${GIT_URL}" "${GIT_WORKSPACE}"

et-log "Patching source..."

# Patch 1 - Add missing include
grep -qF '#include <QCoreApplication>' native/gui/main_window.cpp || \
  sed -i '1i#include <QCoreApplication>' native/gui/main_window.cpp

# Patch 2 - Downgrade Qt 6.4 to 6.2
sed -i 's|find_package(Qt6 6\.4|find_package(Qt6 6.2|g' \
  native/CMakeLists.txt

et-log "Compiling ${APP} ${VERSION}..."
tools/build_native.sh \
  -DDATA2G_AUDIO_BACKEND=miniaudio \
  -DDATA2G_BUILD_QTAUDIO=ON \
  -DDATA2G_BUILD_HOST=ON \
  -DDATA2G_BUILD_GUI=OFF

# Data2G does not provide an installer. Install manually.
install -d "${INSTALL_DIR}/bin"
install -d "${INSTALL_DIR}/lib"

install -m 755 native/build/data2g-* "${INSTALL_DIR}/bin/"
install -m 755 native/build/python/data2g_native*.so "${INSTALL_DIR}/lib/"

[[ -e "${LINK_PATH}" ]] && rm -v "${LINK_PATH}"
ln -v -s "${INSTALL_DIR}" "${LINK_PATH}"

stow -v -d /opt "${APP}" -t /usr/local

cd "${CWD_DIR}"
