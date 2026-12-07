# Lumen

A frameless, glassy **Spotify mini-player for Windows**. Lumen floats on your desktop as a rounded slate-glass card, mirrors whatever the Spotify desktop app is playing — no account, no login, no API keys — and paints a dot-card backdrop that swells with the song's bass and takes its colour from the album artwork.

Built with **Electron 33 + React 18 + TypeScript + Vite + Framer Motion**, with a small C# bridge for the Windows media session. Packaged as a Windows NSIS installer.

![alt text](<img width="768" height="656" alt="logo" src="https://github.com/user-attachments/assets/3c28e406-a7b2-4daf-92f4-e9c4082b9e85" />
)

---

## About Lumen

**Version:** `1.0.0`  
**Author:** Lumen  
**License:** MIT  
**Platform:** Windows 10/11 x64  
**Stack:** Electron 33, React 18, TypeScript, Vite, Framer Motion, C# `MediaBridge.exe`

Lumen is an unofficial, zero-account Windows desktop client that mirrors the local Spotify playback through the Windows System Media Transport Controls. It is a frameless glassy mini-player with an album-coloured bass-reactive dot backdrop, real playback controls, synced lyrics, queue/device panels, volume/boost, themes, layouts and fullscreen.

Spotify is a trademark of Spotify AB. Lumen is not affiliated with or endorsed by Spotify.

---

## How it works

Lumen reads the **Windows System Media Transport Controls (SMTC)** session, the same now-playing feed used by the media keys on your keyboard. Spotify publishes its title, artist, album, playback state, timeline and artwork there, and Lumen sends play/pause/next/previous/seek back through the same channel.

That means:

- **No Spotify account or OAuth flow.** Install, open Spotify, press play.
- **No client ID, tokens, redirect URI or Web API quota.**
- **No server or cloud storage.** Everything stays on this PC.

A tiny compiled helper, `MediaBridge.exe`, polls SMTC and writes a JSON snapshot plus the artwork thumbnail. The Electron main process reads that snapshot, and the UI updates automatically. Playback commands are newline-delimited JSON written back to the bridge's stdin.

---

## Features

- **Zero-account mirroring** — artwork, title, artist, album, duration and position appear as soon as Spotify plays.
- **Real progress only** — time advances only when a real track exists *and* Spotify reports it as playing. An empty session shows a calm **Nothing playing** state at `0:00`, never a phantom demo song.
- **Bass-reactive dot-card backdrop** — a canvas dot field whose dots swell, drift and brighten with the song's low frequencies. Audio comes from Electron's Windows loopback capture; if capture is unavailable it falls back to a gentle simulated pulse.
- **Artwork-coloured animation** — the dots, glass tint, accent glow and dynamic theme borrow the current cover's palette.
- **Spotify controls** — play/pause, previous/next and scrub, routed to the real Spotify app.
- **Sing-along focus mode** — the lyrics view replaces the home screen with big album-coloured synced lyrics and an animated Lens-Drift header/song title.
- **Lens-Drift animation** — CSS-only per-letter blur/fade effect for the song title or lyric line, using `--ink`, `--ink-2` and `--ink-3` tokens; respects reduced motion.
- **Font control** — Settings → Appearance → Font with Inter, Panchang or System; Panchang is the default display face.
- **Reference slate-glass design** — 27px rounded card, frosted highlights, grain and a soft outer glow on a transparent desktop window.
- **Dynamic album colours** — the *Dynamic Album Color Extract* theme samples the cover and washes the glass, accents and glow in its palette.
- **Spring window dragging** — physics-based movement with subtle tilt/scale feedback and magnetic screen-edge snapping.
- **Themes & settings** — Reference Slate Glass, Amoled Pitch Black, Dynamic Album Color Extract, Nordic Frost, Sunset Glow and Custom colours, plus glass opacity, animation speed, spring intensity, always-on-top, snap-to-edges and start-with-Windows.
- **Collapsed mini bar** — shrink the player to a compact now-playing strip.
- **Tray integration** — hide to tray, control playback from the tray menu, single-instance behavior.
- **Browser preview** — `npm run preview:web` runs the UI with an idle mock bridge for design QA.

---

## Requirements

- **Windows 10/11** (x64). SMTC playback metadata requires Windows 10 1809 or newer.
- **The Spotify desktop app**, running and signed in. The browser player does not publish an SMTC session.
- For development only: **Node.js 20+** and npm, plus the .NET Framework 4.x compiler that ships with Windows (`C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe`) to rebuild the media bridge.

Spotify Premium is not required by Lumen itself; whether a control works still depends on what Spotify allows for the current account.

---

## Quick launch (no terminal)

Two double-clickable helpers live in the project root:

| File | What it does |
| --- | --- |
| `Open Lumen.bat` | Opens the built app from `release\win-unpacked\Lumen.exe`, an installed copy, or the dev build if one exists. |
| `Build Installer.bat` | Rebuilds the bridge and bundles, then produces the NSIS installer and opens the `release` folder. |

## 1. Install dependencies

```powershell
cd F:\bm-build\lumen-player
npm install
```

## 2. Run in development

```powershell
npm run dev
```

Then:

1. Open the **Spotify desktop app** and start a track.
2. Lumen fills in the artwork and metadata automatically.
3. Use the card or the tray to play, pause, skip or scrub.

No Account tab and no connection step exist any more.

### Browser-only preview

```powershell
npm run preview:web
```

Open the printed URL (default `http://localhost:5182`). The preview uses an idle mock bridge, so it shows the **Nothing playing** state without inventing a track. It is intended for design QA and screenshots.

## 3. Build the Windows installer

```powershell
npm run dist
```

This recompiles `MediaBridge.exe`, type-checks, builds the main/preload/renderer bundles and runs electron-builder's NSIS target. The installer is written to:

```text
release\Lumen-Setup-1.0.0.exe
```

The wizard lets the user choose the install directory and creates **Start Menu** and **Desktop** shortcuts, with a normal uninstall entry in Windows Settings → Apps. `MediaBridge.exe` is shipped under the app's `resources` folder.

Other useful scripts:

| Command | What it does |
| --- | --- |
| `npm run dev` | Electron app with hot reload |
| `npm run build:bridge` | Recompiles `build/MediaBridge.exe` only |
| `npm run typecheck` | TypeScript checks for main, preload, shared and renderer |
| `npm run build` | Bridge + type-check + production bundles into `out/` |
| `npm start` | Preview the production bundle in Electron |
| `npm run dist:dir` | Unpacked app in `release/win-unpacked` (fast packaging test) |
| `npm run dist` | Full NSIS `setup.exe` installer |

> If electron-builder cannot download its tooling behind a proxy, set `ELECTRON_BUILDER_BINARIES_MIRROR` or run once with internet access. The build output itself is fully offline after that.

---

## Using Lumen

| Action | Control |
| --- | --- |
| Play / pause | Large white circle, or `Space` |
| Next / previous | Skip buttons, or `Ctrl + →` / `Ctrl + ←` |
| Seek ±5s / ±20s | Arrow keys / `Shift + Arrow` (or drag the progress bar) |
| Collapse / expand | Chevron in the header |
| Settings & themes | Three-dot menu, `Esc` to close |
| Move the widget | Drag anywhere on the card |
| Hide to tray | Settings → Behavior → Hide to tray |
| Quit | Tray menu, or Settings → Behavior → Quit Lumen |

**Nothing playing?** Open the Spotify desktop app and press play. Lumen only mirrors the local Windows media session, so a browser tab is not enough.

**Progress stuck at 0:00?** That is intentional while Spotify is paused or no session exists. Press play in Spotify and the time starts moving.

**Dots barely moving?** Turn animations on in Settings → Motion. Bass response needs Windows loopback audio; without it Lumen uses a soft synthetic pulse so the card still breathes.

---

## Project structure

```text
lumen-player/
├─ build/                        # Generated icons, tray art and compiled bridge
│  ├─ icon.ico / icon.png
│  ├─ tray.png
│  └─ MediaBridge.exe
├─ native/
│  └─ MediaBridge.cs             # SMTC polling + artwork + command bridge
├─ scripts/
│  ├─ build-media-bridge.ps1     # Compiles MediaBridge.cs with the .NET Framework csc
│  ├─ smoke-test.cjs             # Dev/packaged runtime smoke test over CDP
│  ├─ probe-playing.cjs          # Short play/pause probe for progress + dots
│  ├─ qa-preview.cjs             # Visual/layout QA for the browser preview
│  ├─ generate_assets.py         # Re-creates the icon set from the source mark
│  └─ ...
├─ src/
│  ├─ main/                      # Electron main process
│  │  ├─ index.ts                # Bootstrap, loopback handler, media wiring
│  │  ├─ media.ts                # MediaService: bridge spawn/poll, state, artwork
│  │  ├─ window.ts               # Frameless window, spring drag, edge snapping
│  │  ├─ settings.ts             # Validated JSON settings store
│  │  ├─ ipc.ts                  # IPC handlers, artwork routing, clipboard
│  │  └─ tray.ts                 # Tray menu and permissions
│  ├─ preload/index.ts           # contextBridge `window.lumen` API
│  ├─ renderer/
│  │  ├─ index.html
│  │  └─ src/
│  │     ├─ App.tsx              # State, actions, context provider
│  │     ├─ components/          # Header, artwork, controls, dot backdrop, drawer…
│  │     ├─ hooks/               # Album palette extraction, loopback bass, drag
│  │     ├─ state/context.tsx    # Typed context + motion preferences
│  │     ├─ mock.ts              # Idle browser-preview bridge
│  │     ├─ theme.ts             # Theme presets and colour math
│  │     └─ styles.css           # Full glass UI
│  └─ shared/                    # Types, IPC constants, bridge contract
├─ electron-builder.yml          # NSIS installer configuration
├─ electron.vite.config.ts
├─ vite.preview.config.ts
└─ package.json
```

---

## Media bridge protocol

`MediaBridge.exe <state.json> <artwork.img>` is started by the main process. It polls SMTC roughly every 250 ms and atomically writes:

```json
{
  "ok": true,
  "appId": "Spotify.exe",
  "status": "Playing",
  "title": "…",
  "artist": "…",
  "album": "…",
  "positionMs": 12345,
  "startMs": 0,
  "endMs": 215000,
  "hasArt": true,
  "artKey": "…",
  "updatedAt": 1796415566434
}
```

When no session exists it writes `{ "ok": false, "reason": "no-session" }`. Playback commands are single-line JSON on stdin:

```json
{ "type": "play" }
{ "type": "pause" }
{ "type": "next" }
{ "type": "previous" }
{ "type": "seek", "positionMs": 42000 }
```

The bridge is intentionally C# 5-compatible so it can be compiled with the in-box .NET Framework compiler, with no SDK or NuGet download.

---

## Security & privacy

- `contextIsolation` is on; the renderer never gets Node access.
- The preload exposes a small, typed API only.
- The renderer may request only `media`, `display-capture` and capture permissions; everything else is denied.
- System audio is captured through Electron's loopback handler, analysed in memory and never recorded or sent anywhere.
- External links are restricted to Spotify-owned domains before opening in the system browser.
- Artwork never leaves the machine: the bridge writes a thumbnail locally and the renderer receives a data URL.
- No analytics, telemetry, tokens or third-party network calls.

---

## Logo

The supplied logo reference (`F:\Gemini_Generated_Image_zh7opjzh7opjzh7o.jfif`) is a white flowing mark on black. The build assets were generated programmatically:

- **Luminance → alpha** conversion removes the black background and preserves anti-aliased edges.
- `logo-transparent.png` is the clean mark on transparency (also used in the loading state).
- `icon.png` / `icon.ico` composite the mark on a dark glass tile with a mint glow and hairline border.
- `tray.png` is a compact readable variant.

To regenerate after replacing the source image:

```powershell
python -m pip install pillow numpy
python scripts\generate_assets.py
```

Update `SOURCE` at the top of `scripts/generate_assets.py` if the reference moves.

---

## Troubleshooting

| Symptom | Fix |
| --- | --- |
| "Nothing playing" while Spotify is audible | Use the Spotify **desktop** app, not the browser player. Restart Spotify so it republishes its SMTC session. |
| Metadata updates but artwork is blank | Skip to another track; some local files have no thumbnail. Lumen retries on the next track. |
| Controls do nothing | Make sure Spotify is running and a track is loaded. SMTC exposes transport controls only while a session is active. |
| Dots are static | Enable Settings → Motion. If loopback capture is unavailable, Lumen still uses a gentle synthetic pulse. |
| `MediaBridge.exe is missing` | Reinstall Lumen, or run `npm run build:bridge` before packaging. |
| Bridge build fails | Confirm `C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe` exists. |
| Installer build fails downloading tools | Run once with internet access; electron-builder caches under `%LOCALAPPDATA%\electron-builder\Cache`. |
| Start with Windows does nothing in dev | Login-item registration is only applied by the installed (packaged) build. |

Dev diagnostics:

```powershell
node scripts\smoke-test.cjs                     # dev bundle
$env:LUMEN_EXE = "release\win-unpacked\Lumen.exe"; node scripts\smoke-test.cjs
node scripts\probe-playing.cjs                  # briefly plays + pauses to verify progress/dots
```

Reports and screenshots land in `build/`.

---

## License

MIT. Spotify is a trademark of Spotify AB. Lumen is an unofficial client and is not affiliated with Spotify.
