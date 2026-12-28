#!/bin/bash
# Author  : Gaston Gonzalez
# Date    : 16 October 2026
# Updated : 28 December 2026
# Purpose : Test partyline installation

OUT=$(PYTHONUSERBASE=/etc/skel/.local /etc/skel/.local/bin/partyline --version) || exit 1
[[ "$OUT" == *"1.0.5"* ]]
exit $?
