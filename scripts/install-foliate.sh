#!/bin/bash
#
# Author  : Jet Anderson
# Date    : 18 December 2026
# Purpose : Install Foliate e-book reader
set -e
trap 'last_command=$current_command; current_command=$BASH_COMMAND' DEBUG
trap 'et-log "\"${last_command}\" command failed with exit code $?."' ERR

. ./env.sh
. ../overlay/opt/emcomm-tools/bin/et-common

APP=foliate
VERSION="2.6.4-1+dfsg3"

et-log "Installing ${APP} ${VERSION}..."

apt install \
  ${APP}=${VERSION} \
  -y
