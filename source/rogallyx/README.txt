Nox for the ROG Ally X - a NoX Core fork for Windows handhelds - v1.0.0
===========================================================================

NoX Core is a modern open-source client for Nox (Westwood Studios, 2000), made by MordenTral and the
NoX Core authors (https://github.com/mordentral/NoXCore, https://noxhub.net/). This fork adds changes
for playing it on a Windows handheld with its built-in controller. Source and details:
https://github.com/retrogameworld/Nox-Windows-RogAllyX.

No game files are included: you need your own copy of Nox (GOG is the easiest).


INSTALL
-------
1. Unzip this folder anywhere, e.g. C:\Games\NoxRogAllyX.
2. Copy your Nox game folder's files into it (gamedata.bin, thing.bin, video.bag, the maps, music,
   movies and so on), but NOT the original game's .exe and .dll files: its winmm.dll and ddraw.dll
   would break NoX Core. Or leave Nox where it is: NoX Core finds a GOG install by itself, or start it
   with --game-dir "C:\path\to\Nox".
3. Optional, recommended: NoX Core's HD image pack (video_hd.nxp) from https://noxhub.net/ beside
   noxcore.exe.
4. Start noxcore.exe.


ON A HANDHELD
-------------
- Start it with --input-mode pad to skip the "use a controller?" question (in a shortcut, Steam's
  launch options or Playnite's game arguments).
- 16:9 view: Options > Screen Resolution > 1024 X 576 (16:9) (or VideoMode = 1024 576 16 in nox.cfg).
- Fullscreen at the screen's own best mode (1920 x 1080 on the ROG Ally): Options > Display > Fullscreen
  (Display = 2 in noxcore.cfg). Fullscreen windowed (Display = 1) uses the desktop's resolution instead.
- Widescreen main menu and title screen: put 16:9 pictures as remaster\menu_wide.bmp and
  remaster\legal_wide.bmp beside noxcore.exe (not included); without them there are black bars, as usual.


WHAT'S DIFFERENT FROM NOX CORE
------------------------------
- Button prompts: Xbox colours (A green, B red, X blue, Y yellow), a real D-pad icon; the spell and potion
  prompts larger and kept on screen.
- Controller > Settings > Button Layout: Standard (A at the bottom) or RG353V (A on the right, as on
  Anbernic handhelds): the face buttons' jobs move, and every prompt shows the button to press.
- The inventory's map square works. Save lists reach their box's edge; save dates in your Windows date
  format, on one line.
- A skips the logos, the legal screen and chapter pictures. R3 takes a screenshot.
- Speech, sounds and music wait until a level (and its chapter picture) is shown.
- The spellbook award's sparkles and flying icon move smoothly at 60 FPS.
- The window appears only once loading is done, straight in fullscreen. Volume buttons don't act as keys.


LICENCE
-------
GPL-3.0-or-later, as NoX Core: see LICENSE, NOTICE.txt and THIRD_PARTY_NOTICES.txt. NoX Core's own
README is README-NoXCore.txt. Not affiliated with, endorsed by or sponsored by Electronic Arts or
Westwood Studios. Nox is a trademark of Electronic Arts Inc.

ROG Ally X fork: retrogameworld (GitHub retrogameworld, Reddit u/evillurkz).
