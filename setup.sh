#!/bin/bash
# Turns a Muse (Meta AI) agent machine into a desktop computer that keeps running without the agent.
#   bash setup.sh [name]      (as root; name defaults to "muse": ccrd-muse on your tailnet)
# Everything lives in the home folder, the only part that survives the machine being replaced. Run it again any
# time: it updates to the newest version and keeps the sign-in and the desktop's files.
H=${HOME:-/home/hatch}; R=$H/claudes-computer
cd "$H" && { git -C "$R" pull -q 2>/dev/null || git clone -q --depth 1 https://github.com/claudes-computer/claudes-computer "$R"; } || { echo "FAILED: couldn't get the project"; exit 1; }
export CCRD_INBOX=${CCRD_INBOX:-$H/workspace/imagine_media} CCRD_INBOX_NAME=${CCRD_INBOX_NAME:-Muse}
bash "$R/cloud/keep-in-home.sh" "${1:-muse}" >/dev/null 2>&1
"$H/computer/start" --update
"$H/computer/start" report
