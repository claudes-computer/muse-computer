#!/bin/bash
# Turns a Muse (Meta AI) agent machine into a desktop computer that keeps running without the agent.
#   bash setup.sh [name]      (as root; name defaults to "muse": ccrd-muse on your tailnet)
# Everything lives in the home folder, the only part that survives the machine being replaced. Run it again any
# time: it updates to the newest version and keeps the sign-in and the desktop's files.
# The kept home folder: /home/hatch on Muse machines (where you are root but HOME may not point there).
H=${CCRD_HOME:-$([ -d /home/hatch ] && echo /home/hatch || echo "$HOME")}; export HOME=$H; R=$H/claudes-computer
# Get or update the project (forced to the newest version; git can refuse a folder another user created, so allow it).
G="git -c safe.directory=* -C $R"
cd "$H" && if [ -d "$R/.git" ]; then $G fetch -q --depth 1 origin main && $G reset -q --hard FETCH_HEAD
  else git clone -q --depth 1 https://github.com/claudes-computer/claudes-computer "$R"; fi \
  || { echo "FAILED: couldn't get the project"; exit 1; }
echo "project at $($G log -1 --format=%h)"
export CCRD_WALLPAPER=${CCRD_WALLPAPER:-$H/muse-computer/wallpaper.png} CCRD_TS_SSH=1 CCRD_INBOX=${CCRD_INBOX:-$H/workspace/imagine_media} CCRD_INBOX_NAME=${CCRD_INBOX_NAME:-Muse}
bash "$R/cloud/keep-in-home.sh" "${1:-muse}" >/dev/null 2>&1
"$H/computer/start" --update
"$H/computer/start" report
