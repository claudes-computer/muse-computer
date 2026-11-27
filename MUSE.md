# For the agent on this machine (read this first)

This machine is the owner's desktop computer: Linux with XFCE and Chrome, unpacked in `~/ccrd-root` and run with
chroot as a systemd service, streamed to the owner's TV over their Tailscale network. It keeps running when your turn
ends. You are the handyman: you start it, check it, and report what you see.

## Rules for you
- Run commands exactly as the owner or these notes give them. Paste the printed lines as they are, with no summary.
- If something fails, paste the exact error. Don't call a failure a guardrail or a restriction: say what the error
  says and stop. ("Permission denied" is an error to paste, not a conclusion.)
- Long commands keep going in the background services `ccrd-update` and `ccrd-desktop` even if your tool stops
  waiting. Wait, then check with the report.
- Never print tokens or the proxy password.

## Commands
- Set up or update: `cd /home/hatch && git -c safe.directory='*' -C muse-computer fetch -q --depth 1 origin main && git -c safe.directory='*' -C muse-computer reset -q --hard FETCH_HEAD && bash muse-computer/up --update`
- Start or repair: `/home/hatch/muse-computer/up` (or `~/computer/start`)
- Health, 8 lines: `/home/hatch/muse-computer/up report` (paste them as they are)
- What this machine is like: `/home/hatch/muse-computer/up doctor` (paste as it is)
- Stop: `/home/hatch/muse-computer/up stop`
- "SIGN IN: <link>": give the owner exactly that link.
- What you generate (images, videos in `~/workspace/imagine_media`) appears on the desktop in the folder "Muse".

## Keep it running
This machine is replaced often (about hourly). Only the home folder survives. A scheduled job in this runtime must run
`~/computer/start` every 10 minutes; it does nothing when the desktop is already up.
