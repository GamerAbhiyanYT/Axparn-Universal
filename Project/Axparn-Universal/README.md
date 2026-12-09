# Axparn Universal

All-in-one **universal Roblox script**: it works in (almost) any game and ships with two interface editions, so you can pick the look you like.

| Edition | UI library | Look |
|---|---|---|
| **WindUI** | WindUI (custom build) | The classic WindUI look with a sidebar |
| **macOS** | WindUI "MacOS" variant | macOS-style window, optional Liquid Glass theme with reflective outlines, floating NewForm layout, Dynamic Island notifications, screen adaptation |

Both editions have the **same features**. The only differences are the interface extras listed in [Edition differences](#edition-differences).

> Made by **GamerAbhiyan**

---

## Table of contents

- [Quick start](#quick-start)
  - [Axparn Selector (recommended)](#axparn-selector-recommended)
  - [Direct loadstrings](#direct-loadstrings)
- [Key system](#key-system)
- [Features](#features)
  - [Visual and ESP](#visual-and-esp)
  - [Combat and aim](#combat-and-aim)
  - [Movement and teleport](#movement-and-teleport)
  - [Server tools](#server-tools)
  - [Protection and utility](#protection-and-utility)
  - [Smart tools](#smart-tools)
  - [Macro recorder](#macro-recorder)
  - [Music player](#music-player)
  - [Information](#information)
  - [Configs and settings](#configs-and-settings)
- [Tab map](#tab-map)
- [Edition differences](#edition-differences)
- [Files and folders](#files-and-folders)
- [Requirements](#requirements)
- [Troubleshooting](#troubleshooting)
- [Privacy](#privacy)
- [Disclaimer](#disclaimer)
- [Credits](#credits)

---

## Quick start

1. Copy a loadstring (the selector below is the easiest).
2. Paste it into your executor and execute it **while you are inside a game**.
3. Answer the key question (see [Key system](#key-system)).
4. Press **Right Shift** (or tap the open button) to show or hide the UI. You can change the key in the settings.

### Axparn Selector (recommended)

One loadstring is all you need. A small window lets you pick the interface you want, then it loads it for you.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/GamerAbhiyanYT/Axparn-Universal/refs/heads/main/Project/Axparn-Universal/Axparn-Selector.lua"))()
```

- **Wind UI**: neon panel with tabs and sections
- **macOS**: glass window with traffic-light buttons
- Click a card and the selector downloads and launches that edition, then closes itself. If something goes wrong (for example no connection) it shows the error in the window.
- The window is draggable and has close and minimize buttons. It does not remember your choice, so you pick each time.

### Direct loadstrings

Prefer to skip the selector? Use the edition you want directly.

**WindUI edition**

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/GamerAbhiyanYT/Axparn-Universal/refs/heads/main/Project/Axparn-Universal/Axparn-WindUI.lua"))()
```

**macOS edition**

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/GamerAbhiyanYT/Axparn-Universal/refs/heads/main/Project/Axparn-Universal/Axparn-MacOS.lua"))()
```

> If you rename the files in the repository, change the file name at the end of the link.

---

## Key system

The script asks one random question (for example a simple calculation) before it opens. The answer is the key and it is not saved. The key window also has a link to an online calculator.

---

## Features

### Visual and ESP

- **Player ESP: Chams and Boxes**, with AlwaysOnTop or Occluded depth mode
- **Tracer ESP**, **Skeleton ESP**, **Health Bar ESP**
- **Name Tag ESP** and **Distance ESP**
- **Monster ESP** (with auto detect) and **World ESP** (NPCs, items, vehicles, custom)
- **Radar 2D**: circle or square, adjustable size and range, draggable
- **Transparent Vision**
- **Environment**: time, brightness, fog, shadows, sky effects, flashlight
- **Camera**: perspective offsets, freecam, crosshair, screenshot mode
- Chams can be colored by your [Friend & Enemy List](#friend--enemy-list)

### Combat and aim

- **Aimbot**: aim at a chosen player or the nearest player (nearest to the camera or to your character)
- **Trigger Bot**: aim point at screen center or mouse cursor, auto click or tool-activate click
- **Smart Target Priority**: see [Smart tools](#smart-tools)
- **Soft Aim Assist**: see [Smart tools](#smart-tools)
- **Spectate** a target player
- **Auto Clicker** with adjustable speed

### Movement and teleport

- **Fly** (speed and keybind), **Noclip** (keybind), **Infinite Jump**
- Character settings: WalkSpeed, JumpPower, FOV, Gravity, Max Zoom
- **Click Teleport** (keybind)
- **Teleport to player**, including a smooth tween style
- **Teleport by Place ID / Job ID**
- **Death point** return

### Server tools

- **Smart Server Hop**: player count range, avoids servers you already visited
- **Server Finder Pro**: see [Smart tools](#smart-tools)
- **Rejoin**, low player server, hop to an older server
- **Network & Remote Insights**: see [Smart tools](#smart-tools)

### Protection and utility

- **Anti AFK**, **Anti Void**, **Anti Fall-Damage**
- **Auto Rejoin**, also when you get kicked
- **Server alerts**
- **Performance** tools and **Animations**
- **Auto Optimize**: see [Smart tools](#smart-tools)

### Smart tools

These are the newest additions. Every one of them keeps its settings in your config.

#### Auto Optimize
Watches your FPS. When it stays under your limit for a few seconds, it switches on graphics savers (post processing, particles, Low Graphics Mode, textures) for you. Nothing changes while your FPS is fine.
- Light, Balanced and Aggressive levels, and an option to escalate once if it is still laggy
- Optional confirmation before it changes anything
- **Restore Graphics** undoes only what Auto Optimize switched on

#### Smart Target Priority
Makes *Aim-Nearest Players* choose the best target by score instead of just the nearest one.
- Modes: Balanced, Closest To Crosshair, Lowest HP, Most Threatening
- Visible-only (wall check), ignore teammates, max distance, FOV limit, target stickiness
- The Trigger Bot can use the same team and distance rules

#### Soft Aim Assist
Gently pulls the camera toward a target inside a circle instead of snapping to it.
- Works while shooting, while aiming, or always
- Strength, FOV, aim part (Auto, Head, Torso), movement prediction (with optional ping compensation), wobble
- Yields to you while you move the camera yourself, and pauses while the UI is open
- Optional FOV circle that turns green when a target is locked

#### Friend & Enemy List
Mark players as friends or enemies.
- Friends are skipped by the aimbot, Smart Priority and Trigger Bot. Enemies get priority.
- Your real Roblox friends can count as friends automatically
- Friends are green and enemies are red on Player ESP [Cham]
- The list is saved to your workspace and shared by both editions

#### Smart Notifications (Rules Engine)
Build your own rules: **IF** something happens, **THEN** do something.
- Triggers: low health, enemy or player within a distance, player joins or leaves, you died, low FPS, high ping, few players in the server, timer
- Actions: notification, alert sound, teleport to spawn, turn off aimbot, optimize graphics, rejoin, smart server hop, copy Job ID
- Rejoin and server hop always ask for your approval first (can be switched off)
- Per-rule cooldown, test button, and starter rules

#### Server Finder Pro
- Sort by Smart (ping, FPS and how full the server is), Lowest Ping, Best FPS, Emptiest or Most Players
- Filters: max ping, minimum server FPS, pages to scan, skip visited servers
- Find friends in other servers of the same game and join them
- Bookmark servers and return to the previous server
- Always asks before joining (can be switched off)

#### Network & Remote Insights
- Measures ping, jitter, spikes and data rate and rates your connection: Good, Fair, Poor or Unstable
- Offers to look for a better server when the connection stays bad. It never moves you by itself.
- Optional **Remote Insights** lists the busiest RemoteEvents the server fires at you. It only listens.
- Packet loss is not measured, because Roblox does not expose it

#### Session Replay / Death Log
Records the seconds before you die and works out who or what got you, with a confidence level.
- Uses the creator tag, kill scores (leaderstats), the kill feed and, as a last resort, who was near you
- Shows weapon, distance and position, and can teleport you back to the death spot
- Session summary: deaths, play time, kills (when the game has a kill score) and who got you most

#### Custom HUD Builder
Small phone-style widgets on your screen that follow the UI theme.
- Widgets: FPS, Ping, Aim Target, My Health, Network, Players, Deaths, Session Time, Clock, Active Features
- Drag to arrange (Edit Layout), then lock them. The layout is saved.
- Size and background transparency sliders

#### Auto Report Helper
Collects the details a report needs and saves them as a text file.
- Player, Game Bug and Other reports
- Includes game, Place ID, Job ID, join link, player details, your notes, your last death, connection info and recent errors
- Saved to `Axparn Universal/Reports/` and copied to the clipboard
- Nothing is sent anywhere. You paste the text into Roblox's Report menu, a developer's Discord or a bug form.

### Macro recorder

- Record, save, load and delete macros
- Playback speed, Smooth (CFrame) or Walk (Humanoid) playback mode
- Auto return after respawn

### Music player

- Play files from `workspace/Axparn Universal/Music/` (mp3 and ogg), search online, or play an Asset ID
- Audio element with a draggable seek bar, play and pause, next and previous, shuffle and repeat
- **Mini Player (PiP)**: when the window is minimized, a small player pops up with cover art, title, controls and a seek bar. You can drag it anywhere.
- Cover art comes from the picture inside the mp3, a picture with the same name next to the file (`song.mp3` and `song.png`) or `cover.png` in the music folder

> Roblox only plays audio that is public or that you own, so some online results cannot be played.

### Information

- **Live telemetry**: FPS, ping, data rate
- **World & Session**: in-game time, players online, player limit, play time, script uptime, server age, server creation date
- **Character**: WalkSpeed, JumpPower, camera zoom, health
- **Avatar**, **Device information**, **Game data**
- **Scripts Library** and **Script Viewer**
- **Error Log** and **Changelog** inside the UI

### Configs and settings

- Save, load, delete and auto-load configs, with optional per-game configs
- Each edition keeps its own configs, because the two interfaces have different settings
- UI settings: toggle key, theme, and (macOS edition) layout mode, navigation bar position, screen adaptation and notification type
- Mobile friendly

---

## Tab map

| Section | Tabs |
|---|---|
| **Recommended** | Visual |
| **Engine** | Server Controller, Character Settings |
| **Information** | Configs, Axparn Settings, Profile, Character, Avatar, World & Session, Device Information, Game Data, Error Log, Changelog |
| **Tracker** | Player ESP [Cham], Player ESP [Box], Tracer ESP, Skeleton ESP, Health Bar ESP, Name Tag ESP, Distance ESP, Monster ESP, World ESP |
| **Area** | Players, Teleportation, Movement, Environment, Camera, Combat, Server Alerts, Animations, Performance, Utility |
| **Search Engine** | Scripts Library, Script Viewer |
| **Media** | Music Player |

---

## Edition differences

| | WindUI | macOS |
|---|---|---|
| Features | all | all |
| Window style | classic sidebar | macOS window |
| Liquid Glass theme | optional (`Axparn_UseLiquidGlass` at the top of the script) | optional (same switch) |
| Layout mode (Classic / NewForm) | no | yes |
| Floating navigation bar | no | yes |
| Screen adaptation | no | yes |
| Dynamic Island / macOS notifications | no | yes |

The macOS edition needs an executor with good UI support.

---

## Files and folders

Scripts in this folder:

| File | What it is |
|---|---|
| `Axparn-Selector.lua` | Small window that lets you choose an edition with one loadstring |
| `Axparn-WindUI.lua` | WindUI edition |
| `Axparn-MacOS.lua` | macOS edition |

Everything the script saves is stored in your executor's `workspace` folder:

```
workspace/
└── Axparn Universal/
    ├── Configs/
    │   ├── Mac OS/            configs of the macOS edition
    │   ├── Wind UI/           configs of the WindUI edition
    │   └── configs_meta_*.json
    ├── Lists/friend_enemy.json
    ├── Rules/rules.json
    ├── HUD/hud_layout.json
    ├── Reports/               saved reports
    ├── Servers/               saved servers
    ├── Macros/                recorded macros
    ├── Music/                 your mp3/ogg files (and .covers/)
    ├── visited_servers.json
    ├── error_log.txt
    └── load_report.txt
```

---

## Requirements

- A Roblox executor that supports `loadstring`, `game:HttpGet` and the usual file functions (`readfile`, `writefile`, `isfile`, `makefolder`, `listfiles`)
- For the music player: `getcustomasset` to play local files
- For copy buttons: `setclipboard`

Features that need a missing function turn themselves off or tell you what is missing.

---

## Troubleshooting

| Problem | What to do |
|---|---|
| The UI does not open | Check that you executed inside a game, then press the toggle key (Right Shift) |
| A feature does nothing | Some features depend on how the game is built. Try another game. |
| Something failed to load | Open **Information > Error Log** and send the message when you report the bug |
| Local music does not play | Your executor needs `listfiles` and `getcustomasset`. Put .mp3 or .ogg files in `Axparn Universal/Music/` and press Refresh Folder. |
| Low FPS | Turn on **Auto Optimize** or use the Performance tab |

---

## Privacy

- Configs, lists, rules, reports and saved servers stay on your computer.
- The script reads public Roblox and web data (for example the Scripts Library and server lists) when you use those features.
- Reports are text files made locally. The script never sends a report anywhere.

---

## Disclaimer

Universal script: some features depend on how a game is built and may not work in every game. Use at your own risk. Using scripts can get an account moderated or banned. This project is not affiliated with Roblox.

---

## Credits

- Script and interface customization: **GamerAbhiyan**
- UI library: [WindUI](https://github.com/Footagesus/WindUI) by Footagesus, customized for this project
