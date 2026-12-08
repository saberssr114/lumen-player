<div align="center">

<img width="768" height="656" alt="logo" src="https://github.com/user-attachments/assets/ba795d46-6cf9-48a0-b59f-e985eb52c4dc" />
"

# Lumen

**A frameless, glassy Spotify player for Windows.**
**youtube**
**and more**

Mirrors your desktop session with zero setup — or connect an account for
library, taste and phone playback control.

[![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011%20x64-0a84ff?logo=windows&logoColor=white)](#requirements)
[![Electron](https://img.shields.io/badge/Electron-33-47848f?logo=electron&logoColor=white)](https://www.electronjs.org/)
[![React](https://img.shields.io/badge/React-18-61dafb?logo=react&logoColor=0b0d10)](https://react.dev/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5-3178c6?logo=typescript&logoColor=white)](https://www.typescriptlang.org/)
[![License](https://img.shields.io/badge/license-MIT-9be7c4)](LICENSE)

[Install](#install) · [Account mode](#optional-account-mode) · [Controls](#controls) · [Build from source](#build-from-source) · [Troubleshooting](#troubleshooting)

</div>

---
<img width="383" height="681" alt="dsss" src="https://github.com/user-attachments/assets/52bc98ea-1ff1-4700-b7f7-7dac860e219e" />

Lumen floats on your desktop as a rounded slate-glass card. It reads the
**Windows System Media Transport Controls** session that Spotify publishes, so
artwork, title, artist, timeline and transport controls appear with **no account
and no API keys**. A dot-field backdrop swells with the song's bass and borrows
the cover's palette.

If you want more than mirroring, the optional **Spotify account mode** adds
Liked Songs, recently played, top artists, locally generated recommendations and
playback control of an active device — including a phone with the PC app closed.

<br clear="right" />

<img width="388" height="673" alt="11111" src="https://github.com/user-attachments/assets/05115fba-0d41-4e66-b21b-36776828f944" />


## Highlights

| | |
| --- | --- |
| **Zero-account mirroring** | Install, play something in Spotify, done. No login, client ID or tokens. |
| **Real state only** | Progress advances only when Spotify reports playback. Idle shows a calm *Nothing playing* card — never a phantom song. |
| **Bass-reactive glass** | A dot field driven by Windows loopback audio, coloured by the album art. Falls back to a soft synthetic pulse. |
| **Theme studio** | Six presets — Slate Glass, Amoled Black, Album Dynamic, Nordic Frost, Sunset Glow and Custom — with live preview cards. Custom keeps your accent and text colours while its glass follows the playing cover. |
| **Account mode (optional)** | One-time OAuth login, DPAPI-encrypted tokens and silent refresh. Reads your library and taste, writes Liked Songs, and controls any active device. |
| **Love this track** | An animated heart in Settings → Behavior saves the current song to Liked Songs with a ring-and-particle burst. |
| **Five layouts** | Tall, portrait, wide, mini and bar, plus a collapsed now-playing strip. |
| **Sing-along** | Synced lyrics with a per-letter Lens-Drift animation and album-coloured typography. |
| **Privacy first** | No telemetry, no cloud, no server. Artwork and settings stay on your PC. |

## Themes

<img width="398" height="667" alt="gggg" src="https://github.com/user-attachments/assets/be9b7779-61cc-404e-9ecc-d17ce360d785" />


Six presets with live preview cards: **Slate Glass**, **Amoled Black**,
**Album Dynamic** (borrows the cover palette and artwork), **Nordic Frost**,
**Sunset Glow** and **Custom**. Each preset keeps its identity while you play;
only Album Dynamic and Custom follow the artwork. Custom keeps your own accent
and text colours, so the glass moves with the song without losing your palette.
Custom colors, three typefaces, glass opacity and motion controls sit in the
same panel.

<br clear="right" />

<p align="center">
  <img src="docs/settings-behavior.png" width="320" alt="Lumen Behavior settings with the Love this track heart" />
</p>

## Requirements

- **Windows 10 1809+ or Windows 11**, x64
- **Spotify desktop app** for zero-account mirroring (the browser player does not publish an SMTC session)
- **Optional:** Spotify Premium and an active device for playback control in account mode
- **For development:** Node.js 20+, npm, and the .NET Framework 4.x compiler that ships with Windows

## Install

1. Download `setup.exe` from the latest release (or build it yourself, below).
2. Run it. The wizard installs per-user and can create Desktop and Start Menu shortcuts.
3. Launch **Lumen** and start a track in the Spotify desktop app.

> The build is unsigned, so Windows SmartScreen may show a warning on first run.
> Choose **More info → Run anyway** if you trust the source.

Silent install:

```powershell
.\setup.exe /S
```

Uninstall from Windows Settings → Apps, or:

```powershell
& "$env:LOCALAPPDATA\Programs\Lumen\Uninstall Lumen.exe" /S
```

## Optional account mode

Mirroring needs nothing. Account mode unlocks library and taste data:

1. Create an app at [developer.spotify.com/dashboard](https://developer.spotify.com/dashboard).
2. Add this redirect URI **exactly**:
   ```text
   http://127.0.0.1:8888/callback
   ```
3. Copy the **Client ID** (no client secret is needed — Lumen uses PKCE).
4. In Lumen: **Settings → Spotify → paste the Client ID → Save → Connect**.
5. Authorise in the browser tab that opens. Lumen stores the tokens encrypted
   with Windows DPAPI at `%APPDATA%\lumen-player\spotify-auth.bin` and refreshes
   them silently from then on.

> Liking songs needs the `user-library-modify` scope. If you connected Lumen
> before that scope existed, press **Disconnect** and **Connect** once to
> re-authorise.

| Works without Premium | Requires Premium + an active device |
| --- | --- |
| Liked Songs (including the **Love this track** heart), recently played, top tracks/artists, local recommendations | Play, pause, skip, seek, volume, shuffle, repeat, transfer |

Spotify closed the classic `/recommendations` and audio-features endpoints to
apps created after late 2024, so Lumen builds its shortlist locally from your top
artists' catalogues.

## Controls

| Action | Control |
| --- | --- |
| Play / pause | Large circle or `Space` |
| Next / previous | Skip buttons or `Ctrl + →` / `Ctrl + ←` |
| Seek ±5s / ±20s | Arrow keys / `Shift + Arrow`, or drag the bar |
| Collapse / expand | Chevron in the header |
| Settings & themes | Three-dot menu; `Esc` closes |
| Move the widget | Drag anywhere on the card |
| Like the current track | Settings → Behavior → heart (Spotify account mode) |
| Hide to tray | Settings → Behavior → Hide to tray |
| Quit | Tray menu or Settings → Behavior → Quit Lumen |

## Build from source

From a fresh clone:

```powershell
npm ci
npm run dev
```

### Produce the installer

```powershell
npm run build:bridge   # C# SMTC bridge -> build\MediaBridge.exe
npm run typecheck      # main, preload, shared, renderer
npm run build          # bridge + typecheck + production bundles
npm run dist           # NSIS installer -> release\Lumen-Setup-1.0.0.exe
```

`npm run dist` is the one-shot path. `npm run dist:dir` produces an unpacked
`release\win-unpacked\Lumen.exe` for a fast smoke test. To build the installer
from an existing unpacked folder:

```powershell
npx electron-builder --win nsis --x64 --prepackaged release\win-unpacked
```

| Script | What it does |
| --- | --- |
| `npm run dev` | Electron with hot reload |
| `npm run build:bridge` | Recompile `build/MediaBridge.exe` only |
| `npm run typecheck` | TypeScript checks for every process |
| `npm run build` | Bridge + types + bundles into `out/` |
| `npm start` | Preview the production bundle in Electron |
| `npm run dist:dir` | Unpacked app in `release/win-unpacked` |
| `npm run dist` | Full NSIS installer |
| `npm run preview:web` | Browser-only UI preview with an idle mock bridge |

## Project structure

```text
lumen-player/
├─ build/                 # Runtime and packaging assets (icon, tray, compiled bridge)
├─ docs/                  # README screenshots and icon artwork
├─ native/
│  └─ MediaBridge.cs      # SMTC polling, artwork extraction, transport commands
├─ scripts/
│  ├─ build-media-bridge.ps1
│  ├─ smoke-test.cjs
│  ├─ probe-playing.cjs
│  └─ qa-preview.cjs
├─ src/
│  ├─ main/
│  │  ├─ index.ts         # Bootstrap, loopback audio, account polling
│  │  ├─ media.ts         # MediaService: bridge spawn/poll, state, artwork
│  │  ├─ spotify.ts       # OAuth PKCE, encrypted tokens, Web API taste + control
│  │  ├─ window.ts        # Frameless window, spring drag, edge snapping
│  │  ├─ settings.ts      # Validated JSON settings
│  │  ├─ ipc.ts           # IPC handlers and command fallbacks
│  │  └─ tray.ts          # Tray menu and permissions
│  ├─ preload/index.ts    # Typed contextBridge API
│  ├─ renderer/src/
│  │  ├─ components/      # Player shell, controls, drawer, backdrop, lyrics
│  │  ├─ hooks/           # Album palette, loopback bass, smooth drag
│  │  ├─ state/context.tsx
│  │  ├─ theme.ts         # Presets, colour math, theme resolution
│  │  └─ styles.css
│  └─ shared/             # Types, IPC constants, bridge contract
├─ .github/workflows/ci.yml  # Type-check + bundle on every push
├─ electron-builder.yml
├─ LICENSE
└─ package.json
```

## How it works

**Zero-account path.** `MediaBridge.exe` polls the Windows SMTC session roughly
every 250 ms, writes an atomic JSON snapshot plus the artwork thumbnail, and
accepts newline-delimited JSON commands on stdin. The Electron main process
reads the snapshot and streams state to the renderer. No network calls. When
nothing is playing, the card stays honest:

<img src="docs/nothing-playing.png" width="300" alt="Lumen idle state" />

**Account path.** The main process runs Authorization Code + PKCE against
Spotify, stores tokens via Electron `safeStorage` (DPAPI on Windows), refreshes
them silently, and calls the Web API for library/taste data and Liked Songs
writes. When no SMTC session exists but an account is connected, it polls
`/me/player` every 3 seconds so phone playback still appears in Lumen. SMTC
always wins when present.

## Security & privacy

- `contextIsolation` is on; the renderer never gets Node access.
- The preload exposes a small, typed API only.
- Renderer permissions are limited to media, display capture and loopback audio.
- System audio is analysed in memory and never recorded or uploaded.
- Account tokens are encrypted at rest and never leave the machine.
- External links are restricted to Spotify-owned domains.
- No analytics, telemetry, cloud storage or third-party services.

## Troubleshooting

| Symptom | Fix |
| --- | --- |
| *Nothing playing* while Spotify is audible | Use the Spotify **desktop** app, not the web player, and restart Spotify so it republishes SMTC. |
| Controls do nothing | Ensure Spotify is running with a track loaded; SMTC only exposes transport while a session is active. |
| Dots are static | Enable Settings → Motion. Without loopback audio Lumen falls back to a gentle synthetic pulse. |
| Spotify tab says *Connect your account first* | Save a Client ID, press Connect, and complete the browser login. |
| Heart in Behavior stays greyed out | Connect Spotify and play a track; the heart needs an account and a current song. |
| Liking a song fails with 403 | Disconnect and reconnect once so Spotify grants the `user-library-modify` scope. |
| Account playback returns 404 | No active device. Open Spotify on a phone or PC and try again. |
| Account playback returns 403 | Spotify requires Premium for playback control. |
| `MediaBridge.exe` is missing | Run `npm run build:bridge` before packaging, or reinstall. |
| Installer build fails downloading tools | Run once with internet access; electron-builder caches under `%LOCALAPPDATA%\electron-builder\Cache`. |
| Start with Windows does nothing in dev | Login-item registration only applies to the installed build. |

## Contributing

Issues and pull requests are welcome. Keep the glass aesthetic, respect
`prefers-reduced-motion`, and run `npm run typecheck` before opening a PR.
Screenshots of layout or theme changes help a lot.

## License

MIT — see [LICENSE](LICENSE).

Lumen is an unofficial client. Spotify is a trademark of Spotify AB. This
project is not affiliated with or endorsed by Spotify.
