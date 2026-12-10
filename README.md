# Nox - NoX Core for the ROG Ally X (Windows handheld fork)

**Nox** (Westwood Studios, 2000) made to play like a native handheld game on the **ASUS ROG Ally X**: the built-in
controller, the full 1920 x 1080 screen at 120 Hz, 16:9, widescreen menus, and button prompts, menus and screens
tuned for a controller.

**This is a fork of [NoX Core](https://github.com/mordentral/NoXCore)** by **[MordenTral](https://github.com/mordentral)**
and the NoX Core authors ([noxhub.net](https://noxhub.net/)): a modern open-source client for Nox, written from
scratch, that plays like the original and speaks its network protocol. NoX Core already does the heavy lifting
(the game itself, HD images, widescreen, online play, mods, controller support); this fork adds the changes listed
below for playing it on a Windows handheld. All the credit for NoX Core goes to its authors.

**No game files are or will be included.** You need your own copy of Nox (the [GOG version](https://www.gog.com/game/nox)
is the easiest).

The Linux handheld version (Anbernic RG353V, PortMaster) is its own project:
[Nox-RG353V-Portmaster](https://github.com/retrogameworld/Nox-RG353V-Portmaster).

## What's new in v1.0.3 (2026-12-10)
- **Saved games come back exactly as you left them.** Until now, loading a save closed the map, took off every
  buff (Force Field, Haste, the protections, Treading Lightly...) and cured poison: a free cure. Now a save also
  keeps:
  - **the map**, open or closed;
  - **every enchantment on your character**, good or bad, with the time it had left (and the Force Field's
    remaining strength), for every class;
  - **poison**, at the same level.

  It works for loading in a game and from the character screen. Saves made before v1.0.3 don't hold this, so they
  still load the old way.

## What's new in v1.0.2 (2026-12-10)
- **NoX Core of 2026-12-09** (`ce4ca0e`) merged in: 8 upstream changes since `46b8d1b`. Among them:
  - **Attack once per press**, as in the original game: holding **RT** swings once; press again to swing again.
    Staffs that keep casting (Chain Lightning, the Oblivion Orb) still keep going from one press.
  - **Smoother movement** and no more wobbling decorations; additions to NoX Core's experimental 3D view.
  - **The spellbook award smooth at 60 FPS** is now part of NoX Core itself: this fork's fix, sent to NoX Core as a
    pull request and merged by its author with a clean-up on top.
  - For mods: `nox.control`, `nox.setLevel` up to level 127, control codes named as the original client sends them.

## What's new in v1.0.1 (2026-12-09)
- **NoX Core of 2026-12-08** (`46b8d1b`) merged in: 16 upstream changes since `b4cbba9`, among them Simplified
  Chinese, Korean and Russian game text on any install, the language files in one sectioned format (the zip's
  `lang/` is the new one), the Han fonts for Chinese, faster server and client lookups, map sound loops found by every
  search, Replays on Multiplay's screen, a black start-up until the legal screen. Every change of this fork is kept.
  NoX Core's in-client updater stays off (it needs an official release's `updateloc.txt`), so it never replaces
  this build with NoX Core's own.

## v1.0.0 (2026-12-06)
- First release: NoX Core of 2026-12-04 (`b4cbba9`) with everything in [Differences from NoX Core](#differences-from-nox-core),
  tested on the ROG Ally X (Windows 11, 1920 x 1080 @ 120 Hz, built-in controller).

## Differences from NoX Core

| | NoX Core | This fork |
|---|---|---|
| Starting | a plain window shows while the game loads, then turns fullscreen | the window appears once, after loading, already fullscreen |
| Fullscreen | at the desktop's resolution | at the screen's best mode: 1920 x 1080 @ 120 Hz on the Ally X |
| Main menu and title screen | 640 x 480 with black bars on 16:9 | 16:9, from pictures you provide (see [Options](#options)) |
| Button prompts | plain grey buttons | Xbox colours, rim and ring, outlined letters, a real D-pad icon |
| Spell and potion prompts | small, can run off the screen | 1.6x larger (pairs 1.3x), always on screen |
| Face button layout | fixed | **Button Layout**: Standard, or RG353V (A on the right, as on Anbernic handhelds) |
| Inventory's map square | drawn, but does nothing | opens and closes the map (controller and mouse) |
| Loading a saved game | the map closed, every buff and poison gone | as it was saved: the map, the character's enchantments with their time left, poison |
| Save / load lists | the time wraps onto a second line; highlight stops short of the box | date and time on one line in your Windows date format; highlight fills the row |
| Skipping logos and chapter pictures | B only | A or B |
| Captain's speech, first sounds, level music | start under the chapter picture (the speech is cut off when you skip it) | wait until the picture is gone and the level is shown |
| Volume buttons | count as key presses (skip the intro) | ignored by the game |
| "Use a controller?" pointer | a mouse pointer sits in the corner with no mouse | no pointer without a mouse |

Everything else is NoX Core as it is: the game, online play, hosting, mods, the HD image pack, its own Options and
Controller screens.

## Requirements
- **Your own copy of Nox** (GOG, Origin or the CD): its game files.
- **Windows 10/11 64-bit.** Made for the **ROG Ally X**; any Windows handheld or PC with a controller works the same
  (ROG Ally, Legion Go, Steam Deck with Windows...). A graphics card with Direct3D 12 (NoX Core's renderer;
  it falls back to software otherwise).
- Optional, recommended: **NoX Core's HD image pack** (`video_hd.nxp`) from [noxhub.net](https://noxhub.net/).

## Setup
1. Download **NoxRogAllyX_Windows_v1.0.3.zip** from [Releases](https://github.com/retrogameworld/Nox-Windows-RogAllyX/releases)
   and unzip it anywhere, e.g. `C:\Games\NoxRogAllyX`.
2. Add the game, one of two ways:
   - **Copy** your Nox folder's game files into it (`gamedata.bin`, `thing.bin`, `video.bag`, `maps`, `music`,
     `movies`...). **Not the original game's `.exe` and `.dll` files**: its `winmm.dll` and `ddraw.dll` would load
     into NoX Core and break it.
   - Or **leave Nox where it is**: NoX Core finds a GOG / Origin / CD install by itself (or pass `--game-dir`).
3. Optional: put `video_hd.nxp` (the HD image pack) beside `noxcore.exe`.
4. Start **noxcore.exe**.

## Setting it up on the ROG Ally X
- **No "use a controller?" question:** start it with `--input-mode pad` (a shortcut's target, Steam's launch options,
  or Playnite: Edit > Actions > Arguments).
- **16:9:** Options > Screen Resolution > **1024 X 576 (16:9)**.
- **Fullscreen at 1920 x 1080 @ 120 Hz:** Options > Display > **Fullscreen**. ("Fullscreen Windowed" stays at the
  desktop's resolution, with no mode switch, if you prefer.)
- **Armoury Crate:** add `noxcore.exe` to the Game Library (Manage Library > Add Game/App > Open File Explorer) for its
  own profile: an operating mode for plugged in and on battery (15 W on battery and 20 W plugged in are plenty for
  Nox), and a button combination to quit if you use one.

## How it runs
1. `noxcore.exe` finds the game (beside itself, `--game-dir`, the `NOX_DATA` variable, then the usual GOG / Origin /
   CD installs) and writes what it found to `noxcore-log.txt`.
2. Its window is made hidden while it reads the game's files and the HD pack (a few seconds).
3. It applies your Display setting (Fullscreen: the screen's best mode) and only then shows the window: the first
   thing on screen is the game, fullscreen. The renderer is SDL3's GPU renderer on Direct3D 12, with NoX Core's
   shaders (lighting, bloom, smooth effects).
4. The Westwood and Nox logos, the title screen (widescreen if its picture is there) and the main menu
   (widescreen likewise). A or B skips the logos and the title screen.
5. In the game: 16:9 view (1024 x 576 game pixels, scaled to 1920 x 1080), 60 FPS or more with VSync at 120 Hz,
   Xbox prompts on the spell bar and potions. Saves and settings go in the game folder.

## Controls
NoX Core's controller layout (change any of it on the Controller screen):

| Button | In the game | With LT held |
|---|---|---|
| Left stick | walk; run when leant far | |
| Right stick | aim; a flick picks the next target | |
| RT | attack / cast at the target | |
| A | interact (talk, open, pick up) | |
| X, Y, B, RB, LB | spell slots 1 to 5 | |
| L3 | jump | |
| R3 | | the console |
| D-pad up / down | health / mana potion | cure poison / swap weapons |
| D-pad left / right | previous / next spell set | team chat / chat |
| View | inventory | spellbook |
| Menu | game menu | map |

In menus: A accepts, B and Menu go back, LB / RB switch tabs.

## Options
- **Controller > Settings > Button Layout** (new):
  - **Standard (A Bottom)**: as printed on the Ally.
  - **RG353V (A Right)**: as on an Anbernic RG353V, whose A is on the right. The bottom and right buttons swap jobs,
    and so do the left and top: interact / accept on the Ally's **B**, spell slot 1 on **Y**, slot 2 on **X**,
    slot 3 and "back" on **A**. Shoulders, triggers and the D-pad stay. Every prompt, the button list and the
    controller picture show the button to press. Saved as `Layout = standard / rg353v` in `noxcore_controller.cfg`.
- **Widescreen main menu and title screen:** two 16:9 pictures beside `noxcore.exe`: `remaster\menu_wide.bmp` (the
  main menu's background) and `remaster\legal_wide.bmp` (the title screen's). Their middle 4:3 lies exactly under the
  game's own 640 x 480 picture; the sides extend it. Not included (they would be made from the game's art); without
  them the menus have black bars as in NoX Core. `NOX_REMASTER=0` turns them off.
- Everything else: NoX Core's own Options (graphics, sound, Display, VSync, HD images...).

## Updating to a new version
Your saves and settings are in the game folder. Unzip the new release over the old folder (or into a new one and
copy your game files and `Save` folder across); only `noxcore.exe` and the files that came with it are replaced.
What changed is in [CHANGELOG.md](CHANGELOG.md) and "What's new" at the top of this page.

## What works
- The whole game: solo campaign (all three classes), quests, multiplayer and hosting, mods, as in NoX Core
- 1920 x 1080 @ 120 Hz fullscreen or fullscreen windowed; 16:9 and NoX Core's other resolutions
- The built-in controller (XInput) and other controllers (Xbox, PlayStation, Switch, SDL's), keyboard and mouse
- NoX Core's HD image pack
- Widescreen main menu and title screen with your pictures

## Known issues
- Switching to 1920 x 1080 when the desktop runs lower makes the screen blink once at start. Fullscreen Windowed
  avoids it (at the desktop's resolution).
- NoX Core's HD movies (FFmpeg) are not in this build; the original movies play.
- The menus themselves are still the original's 640 x 480 screens; only their background is widened.

## How it works (short)
Every change is marked in the source with `(noxcore-arkos)` (shared with the RG353V version) or `(noxcore-ally)`
(new here). The full difference from NoX Core is [`source/rogallyx/changes-vs-noxcore-ce4ca0e.patch`](source/rogallyx/changes-vs-noxcore-ce4ca0e.patch).
- **Starting clean** (`main.cpp`): the window is created hidden and shown on the first frame, after loading and
  with Display applied. SDL makes a hidden window fullscreen as it's shown.
- **Fullscreen at the best mode** (`app_settings.cpp`): SDL's list of the display's modes, largest then fastest
  first; the first one is used instead of the desktop's.
- **Widescreen menus** (`main.cpp`, `drawWideMenuBackground`): the picture is drawn first, at the menus' height,
  centred like them, then the 640 x 480 screen on top.
- **Prompts** (`pad_glyphs.cpp`, `text.cpp`, `hud.cpp`, `inventory.cpp`): coloured discs per letter, letters centred
  by their ink (`Font::inkSpanX`) rather than their advance width, a plus-shaped D-pad with the meant arm lit; HUD
  prompts scaled and clamped to the screen's edges.
- **Button Layout** (`gamepad_manager.cpp`): applied as the controller is read, so bindings, remapping and menus are
  unchanged; prompts ask which physical button does a job and show its label.
- **Map square** (`inventory.cpp`, `game_session.cpp`): a click or controller press on the special column's third
  square toggles the minimap, with the map key's sounds.
- **Save lists** (`cinematics.cpp`, `menus.cpp`, `gui.cpp`, `solo_saves.cpp`): the lists widened over the hidden
  scroll arrows' strip; no focus frame on lists; the date from the user's Windows short date format, two-digit year.
- **Speech and sound order** (`main.cpp`, `audio.cpp`, `cinematics.cpp`): speech and sound cues held while a chapter
  picture is up or the level is loading; a loaded save's music and the level script's music held the same way.
- **Smooth spellbook award** (`screen_particles.cpp`, `spellbook.cpp`, `quickbar.cpp`): sparks and the flying icon
  drawn between their 30-a-second steps, measured from the step's own frame; sparks drawn in two batches.
- **Skipping, the pointer, volume** (`pad_game.cpp`, `main.cpp`, `game_cursor.cpp`).

## Source code and license
The source is in the [`source`](source) folder: NoX Core with these changes. It is **open source under the GNU GPL
version 3 or later**, as NoX Core is (see [LICENSE](LICENSE), `source/NOTICE.txt` and
`source/THIRD_PARTY_NOTICES.txt`). To build: Visual Studio 2022 with "Desktop development with C++", then
`source\rogallyx\build.bat` and `source\rogallyx\package.ps1` (NoX Core's own build notes: `source/BUILDING.txt`).

The source contains no game files or game art.

## Credits
- **NoX Core** by MordenTral and the NoX Core authors (GPL-3.0-or-later): the game client this fork is built on
  ([github.com/mordentral/NoXCore](https://github.com/mordentral/NoXCore), [noxhub.net](https://noxhub.net/))
- SDL3, Dear ImGui, Luau, zstd, miniz, dr_mp3, stb, bcdec, miniupnpc and the Noto Sans and Caudex fonts, under their
  own licenses (`THIRD_PARTY_NOTICES.txt`)
- ROG Ally X fork: retrogameworld (GitHub [retrogameworld](https://github.com/retrogameworld), Reddit
  [u/evillurkz](https://www.reddit.com/user/evillurkz))

Nox is a trademark of Electronic Arts Inc. ROG and ROG Ally are trademarks of ASUSTeK Computer Inc. This project is not
affiliated with or endorsed by Electronic Arts, Westwood Studios or ASUS.
