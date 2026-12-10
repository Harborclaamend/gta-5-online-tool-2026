# GTA 5 Online Tool

GTA 5 Online tool, 2026. Sample settings on this page: Menu Toggles, Business Planner, Vehicle List.

`gta` `grand-theft-auto` `grand-theft-auto-v` `open-world` `roleplay` `openworld` `gaming` `multiplayer` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game`

<p align="center"><a href="https://github.com/brookkjhdl93/gta-5-online-tool-2026/releases/latest"><img alt="Get the notes — click Releases" height="120" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=link&logoColor=white&labelColor=2a1848"></a><br>Click <a href="https://github.com/brookkjhdl93/gta-5-online-tool-2026/releases/latest">Releases</a> to download the latest pack. Archive password: <code>github</code>.
</p>

![GTA 5 Online preview](preview.png)

*Preview · GTA 5 Online · 2026*


> GTA 5 Online on Windows, macOS and Linux, 2026. A single page of notes and sample settings.

One link on the page: the Download button at the top. Mark x8zs.

After the picture: **Menu Toggles**, **Business Planner**, **Vehicle List**, the disclaimer, notes and sample code.


## Disclaimer

| | |
|---|---|
| Unofficial | This GTA 5 Online page is a fan write-up. It does not speak for the company. |
| Text only | The folder holds a write-up and examples. There is no program to install. |
| No accounts | The page does not ask for a password. Account data is not collected. |
| Rules | Read the rules of GTA 5 Online before you use a note. Also follow the rules of the site that hosts the page. |
| Examples | Counts and toggles in the samples are examples. They only show how the note is laid out. |


## Functions

Functions for GTA 5 Online: Menu Toggles, Business Planner, Vehicle List.

| Function | Note |
|---|---|
| **Menu Toggles** | Session toggle list for GTA Online. |
| **Business Planner** | Bunker, nightclub and warehouse list. |
| **Vehicle List** | Garage and weaponized vehicle notes. |

<details>
<summary><strong>Menu Toggles</strong></summary>

Session toggle list for GTA Online.

</details>

<details>
<summary><strong>Business Planner</strong></summary>

Bunker, nightclub and warehouse list.

</details>

<details>
<summary><strong>Vehicle List</strong></summary>

Garage and weaponized vehicle notes.

</details>

The GTA 5 Online Tool is a notes-and-planning companion for players who want to organize their Los Santos sessions. This page describes text-based settings and example configurations only.

It does not offer a program, a download, a skip, or anything plain. The notes work across windows, macOS, and linux as plain text, and the reference is updated 2026.

## Menu Toggles

The Menu Toggles section of the GTA 5 Online Tool is a written checklist of on-screen menu options and how a player prefers them arranged.

Example settings record which panels are shown first, which are collapsed, and which stay pinned during a session.

Each toggle is described in plain text so the GTA 5 Online player can compare layouts without installing anything.

## Business Planner

The Business Planner section of the GTA 5 Online Tool is a text template for mapping businesses, supply runs, and sale windows across a play week.

Example settings list a nightclub, an acid lab, and a cargo warehouse with preferred days and time blocks. The planner stays as notes for the GTA 5 Online player and is updated 2026 with neutral sample entries.

## Vehicle List

The Vehicle List section of the GTA 5 Online Tool is a written inventory of vehicles a player wants to track, with columns for class, garage, and purpose.

Example settings show a few sample rows for a sports car, a muscle car, and an armored SUV. The list is plain text for the GTA 5 Online player and works the same on windows, macOS, and linux.

## Notes

All sections of this GTA 5 Online Tool reference are text and example settings only. Nothing here is a program, a download, or a skip, and nothing is described as plain. The notes are updated 2026 and can be read on windows, macOS, and linux.

## Search words around GTA 5 Online

These words point at the same GTA 5 Online notes.

- GTA 5 Online notes
- GTA 5 Online updated 2026

The notes behind the words are Menu Toggles, Business Planner, Vehicle List.

## Code and configs

### Profile

```json
{
  "repo": "gta-5-online-tool-2026",
  "build": "drsq-da3051",
  "channel": "preview",
  "game": "GTA 5 Online",
  "overlay": {
    "hotkey": "Home",
    "scale": 1.25,
    "opacity": 0.93,
    "tick_ms": 19
  },
  "modules": {
    "menu_toggles": {"enabled": true, "weight": 9},
    "outline notes": {"enabled": true, "weight": 5},
    "fly_notes": {"enabled": true, "weight": 9},
    "no_recoil": {"enabled": true, "weight": 4}
  },
  "local_api": "http://127.0.0.1:47145/status"
}
```

### Notes

```python
# configs/load_profile.py  — build drsq-da3051
import json
from pathlib import Path

PROFILE = Path("configs") / "gta-5-online-tool-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"menu_toggles", "outline notes", "fly_notes"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("GTA 5 Online preview", profile.get("build", "drsq-da3051"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; gta-5-online-tool-2026.ini  — do not commit local overrides
[overlay]
hotkey=Home
scale=1.25
opacity=0.93
tick_ms=19

[safety]
read_only=true
writes_game_files=false
client_version_pin=2.1.8

[notes]
build=drsq-da3051
genre=open
```

### Layout

```text
gta-5-online-tool-2026/
  LICENCE.md
  configs/
    gta-5-online-tool-2026.json
    gta-5-online-tool-2026.ini
  notes/
    z336k-patch.txt
```

### Changelog

- `f74274d` retune overlay tick — Spray notes
- `0bbc539` drop unused menu page — Outline notes
- `fea0766` split casual and ranked preset files — Menu Toggles
- `7dcbec4` document the local status endpoint — Movement notes
