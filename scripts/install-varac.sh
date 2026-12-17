#!/bin/bash
# Author  : doodlecomms
# Date    : 13 December 2026
# Purpose : Install VarAC from user-provided Linux package
set -e
trap 'last_command=$current_command; current_command=$BASH_COMMAND' DEBUG
trap 'et-log "\"${last_command}\" command failed with exit code $?."' ERR

. ./env.sh

APP=varac

et-log "Checking for ${APP} package..."
if ! ls VarAC_*_linux-x64.zip >/dev/null 2>&1; then
  et-log "VarAC package not found. Skipping install. See varac.md"
  exit 0
fi

PACKAGE=$(ls VarAC_*_linux-x64.zip | head -1)

# Extract X.Y.Z version number (i.e., 17.1.7) from a package name like
# VarAC_17.1.7_20261125_c2b242e_linux-x64.zip
VERSION=${PACKAGE#VarAC_}
VERSION=${VERSION%%_*}

APP_AND_VERSION="${APP}-${VERSION}"
INSTALL_DIR="/opt/${APP_AND_VERSION}"
LINK_PATH="/opt/${APP}"

et-log "Installing ${APP} ${VERSION}..."

cp -v "${PACKAGE}" "${ET_DIST_DIR}/"

CWD_DIR=$(pwd)

cd "${ET_SRC_DIR}"

[[ -e VarAC ]] && rm -rf VarAC
unzip -o "${ET_DIST_DIR}/${PACKAGE}"

if [[ ! -x VarAC/VarAC ]]; then
  et-log "${PACKAGE} is not properly structured. Expected top-level directory: VarAC"
  cd "${CWD_DIR}"
  exit 1
fi

[[ -e "${INSTALL_DIR}" ]] && rm -rf "${INSTALL_DIR}"
mv -v VarAC "${INSTALL_DIR}"

[[ -e "${LINK_PATH}" ]] && rm -v "${LINK_PATH}"
ln -v -s "${INSTALL_DIR}" "${LINK_PATH}"

cd "${CWD_DIR}"
