# Muse Computer

![Muse's Computer](wallpaper.png)

**A real desktop computer on Meta AI's Muse agent machine, on your own private network.** Your TV, phone or laptop
shows it, and it keeps running when the agent isn't. Sibling of [Claude's Computer](https://github.com/claudes-computer/claudes-computer)
and [Codex Computer](https://github.com/claudes-computer/codex-computer).

Not affiliated with Meta or Anthropic. Experimental.

## Why it needed its own repository

| The machine | What we do about it |
|---|---|
| Root, but only the home folder survives; the machine is replaced about hourly | The whole desktop is unpacked into home from the published image and run with chroot, no install outside home |
| No Docker | chroot instead; the image is fetched with crane, kept in home (no apt, which a fresh machine keeps locked) |
| Each agent command gets its own view of the system, and what it starts dies with it | The desktop and its updates run as systemd services |
| The proxy refuses Tailscale's upgrades and strips WebSocket headers | Our Tailscale build falls back to WebSockets and does the handshake itself |
| The home volume refuses some file owners and unpacks folders without "others may enter" | The unpack carries on past refused owners and opens the folder |
| Shared CPU (1.5) and memory, no swap allowed | 1280x720 screen, Chrome Memory Saver, the desktop's core protected from the out-of-memory killer |
| The agent only sees summaries of long output | `up report`: the same 8 lines on every machine |

Everything uses features the sandbox offers to its user. Nothing escapes it.

## Set it up

1. In a Muse chat, send: *"Run this exactly and paste the output as it is: `cd /home/hatch && { [ -d muse-computer/.git ] ||
   git clone -q --depth 1 https://github.com/claudes-computer/muse-computer; } && git -c safe.directory='*' -C
   muse-computer fetch -q --depth 1 origin main && git -c safe.directory='*' -C muse-computer reset -q --hard FETCH_HEAD
   && bash muse-computer/up --update`"*.
   It takes 5–15 minutes the first time (a 1.3 GB download).
2. It prints `SIGN IN: <link>`: open it and approve the computer in your Tailscale.
3. Ask Muse to set up a scheduled job that runs `~/computer/start` every 10 minutes, so the desktop comes back after
   each machine replacement.
4. Sit down at it: in the Claude's Computer TV app pick **Muse**, or open `https://ccrd-muse.<your tailnet>.ts.net`.

Then ask Muse to generate an image: it appears on the desktop in the **Muse** folder.

## What works, and what doesn't yet

**Works (tested 2026-11-27):** the desktop runs from home as a service, joins the tailnet through the proxy, and renders
on another device; the inbox; restarting and updating from home (also tested on every change, on GitHub).

**Limits:**
- **Lag:** no direct connections, so traffic goes through a Tailscale relay, sometimes a far one.
  `CCRD_DERP_REGION=<region id>` pins a nearer one.
- **Memory:** shared and tight. Heavy browsing can still run out.
- **Coming back after a replacement** depends on the scheduled job; not yet verified across a real replacement.

## Files

- `ccrd.conf`: what's particular to Muse machines (the name, the kept folder, the inbox, the wallpaper). Everything
  else is Claude's Computer's `ccrd`, which probes the machine (`up doctor`) and picks the rest.
- `up`: gets the newest Claude's Computer and runs it: `up --update` updates and starts, `up` starts or repairs;
  both print an 8-line report. Also `up doctor`, `up report`, `up stop`.
- `MUSE.md`: what the agent on the machine reads first.

MIT license.
