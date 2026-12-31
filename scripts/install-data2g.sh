#!/bin/bash
# Author  : Gaston Gonzalez
# Date    : 31 December 2026
# Purpose : Build Data2g native only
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
  -y

# Skip the Qt6 dependencies as we are not building the GUI
#  qt6-base-dev \
#  qt6-multimedia-dev \

CWD_DIR=$(pwd)

cd "${ET_SRC_DIR}"

[[ ! -e ${GIT_WORKSPACE} ]] && git clone ${GIT_URL} ${GIT_WORKSPACE}

cd ${GIT_WORKSPACE}
git checkout ${GIT_TAG}

et-log "Patching source..."
grep -qF '#include <QCoreApplication>' native/gui/main_window.cpp || \
  sed -i '1i#include <QCoreApplication>' native/gui/main_window.cpp

et-log "Compiling ${APP} ${VERSION}..."
tools/build_native.sh -DDATA2G_AUDIO_BACKEND=miniaudio

# Data2G does not provide an installer. Install manually.
install -d "${INSTALL_DIR}/bin"
install -d "${INSTALL_DIR}/lib"

install -m 755 native/build/data2g-* "${INSTALL_DIR}/bin/"
install -m 755 native/build/python/data2g_native*.so "${INSTALL_DIR}/lib/"

[[ -e "${LINK_PATH}" ]] && rm -v "${LINK_PATH}"
ln -v -s "${INSTALL_DIR}" "${LINK_PATH}"

stow -v -d /opt "${APP}" -t /usr/local

cd "${CWD_DIR}"
