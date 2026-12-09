# Changelog

What changed in each release of Nox for the ROG Ally X (a Windows handheld fork of NoX Core). The newest is at the top.

## v1.0.1 (2026-12-09)
- **NoX Core of 2026-12-08** (`46b8d1b`) merged in: 16 upstream changes since `b4cbba9`, among them Simplified
  Chinese, Korean and Russian game text on any install, the language files in one sectioned format (the zip's
  `lang/` is the new one), the Han fonts for Chinese, faster server and client lookups, map sound loops found by every
  search, Replays on Multiplay's screen, a black start-up until the legal screen. The one overlap with this fork's
  changes (the start of the event handler: the volume buttons, NoX Core's new update-check skip) keeps both.
  NoX Core's in-client updater stays off (it needs an official release's `updateloc.txt`, not in this zip). The
  changes patch is now `changes-vs-noxcore-46b8d1b.patch`. Tested on the ROG Ally X.

## v1.0.0 (2026-12-06)
First release: NoX Core of 2026-12-04 (`b4cbba9`) for the ASUS ROG Ally X and other Windows handhelds, tested on the
ROG Ally X (Windows 11, 1920 x 1080 @ 120 Hz, built-in controller).
- **The window appears once, after loading, already fullscreen.** NoX Core showed a plain window for the seconds it
  read the game's files and the HD pack, then switched it to fullscreen.
- **Fullscreen at the screen's best mode** (1920 x 1080 @ 120 Hz on the Ally X) instead of the desktop's.
- **Widescreen main menu and title screen** from `remaster\menu_wide.bmp` and `remaster\legal_wide.bmp` beside the exe
  (not included; without them, black bars as before).
- **Button prompts for a controller:** Xbox colours (A green, B red, X blue, Y yellow) with a rim and ring, outlined
  letters centred by their ink, a real D-pad icon, PlayStation symbols in their colours. Spell and potion prompts
  1.6x larger (pairs 1.3x) and kept on screen.
- **New: Controller > Settings > Button Layout:** Standard, or RG353V (A on the right, as on Anbernic handhelds).
  Prompts, the button list and the controller picture follow.
- **The inventory's map square opens and closes the map** (controller and mouse); in NoX Core it did nothing.
- **Save and load lists:** the date and time on one line, in your own Windows date format with a two-digit year; the
  highlight reaches the box's edge (in game and in the main menu); no yellow frame round lists or self-lit buttons.
- **A skips** the logos, the title screen and chapter pictures, as B does.
- **Speech, sounds and music wait** until a chapter's picture is gone and the level is shown: the captain's speech is
  no longer cut off when you skip the picture.
- **The spellbook award is smooth at 60 FPS** (sparkles, trail and the flying icon); sparks drawn in two batches.
- The volume buttons no longer count as key presses; no mouse pointer during the
  "use a controller?" question without a mouse.
