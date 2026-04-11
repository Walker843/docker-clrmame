# docker-clrmame

Docker container for [clrmame](https://mamedev.emulab.it/clrmamepro/) — the modern ROM management and scanning tool for MAME, running natively on Linux.

The web UI and VNC infrastructure is provided by the excellent [jlesage/baseimage-gui](https://github.com/jlesage/docker-baseimage-gui).

****NOTE***
This was created with the help of Claude AI to help me learn how to code and how to use Github. This is not intended to be used by anyone but myself. If you choose to do so, it's at your own risk.

---

## Why clrmame over clrmamepro?

clrmame is a ground-up rewrite of clrmamepro by the same author (Roman Scherzer) with several advantages:

- Native Linux binary — no Wine emulation layer needed
- Much smaller Docker image (under 300MB vs ~1.7GB for clrmamepro)
- Significantly faster DAT file loading
- CHD rebuilding support
- Better merge mode handling
- Active development with frequent updates

---

## Quick Start

```bash
docker run -d \
  --name=clrmame \
  --restart=unless-stopped \
  -p 5800:5800 \
  -v /path/to/appdata/clrmame/settings:/opt/clrmame/settings \
  -v /path/to/appdata/clrmame/backup:/opt/clrmame/backup \
  -v /path/to/appdata/clrmame/datfiles:/opt/clrmame/datfiles \
  -v /path/to/roms:/mnt/roms \
  ghcr.io/walker843/docker-clrmame:latest
```

Then browse to `http://your-host-ip:5800` to access the GUI.

---

## Docker Compose

See [docker-compose.yml](docker-compose.yml) for a full example. Copy it, adjust the volume paths, and run:

```bash
docker compose up -d
```

---

## Environment Variables

| Variable | Description | Default |
|---|---|---|
| `PUID` | User ID the app runs as | `1000` |
| `PGID` | Group ID the app runs as | `1000` |
| `DISPLAY_WIDTH` | Width of the application window | `1280` |
| `DISPLAY_HEIGHT` | Height of the application window | `768` |
| `VNC_PASSWORD` | Optional password for VNC access | *(none)* |

---

## Volumes

| Container Path | Description |
|---|---|
| `/opt/clrmame/settings` | clrmame settings and configuration |
| `/opt/clrmame/backup` | Backup folder for replaced/removed files |
| `/opt/clrmame/datfiles` | DAT files |
| `/mnt/roms` | Your ROM collection |

---

## Ports

| Port | Protocol | Description |
|---|---|---|
| `5800` | HTTP | Web-based GUI access |
| `5900` | VNC | VNC client access (optional) |

---

## Pointing clrmame at your ROMs

Since ROMs are mounted at `/mnt/roms` inside the container, set your ROM path in clrmame's scanner to `/mnt/roms`. If you have software list ROMs organized in subfolders, point it to the parent folder and clrmame will handle the structure automatically.

---

Make sure your appdata and ROM directories are owned by UID 1000:

```bash
chown -R 1000:1000 /mnt/cache/appdata/clrmame
chown -R 1000:1000 /mnt/user/data/roms
```
