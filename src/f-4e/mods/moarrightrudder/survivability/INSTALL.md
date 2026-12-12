# Jester Survivability - Install guide

Version 1.1. Takes about two minutes. The basic mod is two folders, `survivability` and `init`, and covers IR missiles and visible SAMs. The Options page is a third folder. Radar-guided missiles such as the AIM-7 need an optional feed, described below.

`Saved Games` means the folder that holds the `DCS` (or `DCS.openbeta`) and `DCS_F4E` folders. Close DCS before starting.

## Steps

1. **Drag and drop.** Open `Saved Games\DCS_F4E\jester\mods` (create the folders if they do not exist). Drag the folders `survivability` and `init` from this download into it. When Windows asks, choose **Copy and Replace**. The folders merge with the existing folders and only Survivability files are added; nothing is deleted.
2. **Path.** Open `Saved Games\DCS_F4E\jester\mods\survivability\Config.lua` in Notepad and set `Config.SAVED_GAMES` (the line marked `PATH TO EDIT`) to the Saved Games folder, for example `C:\Users\Pat\Saved Games` or `A:\Saved Games`. It is the only path to edit. Save.
3. **Options page (optional).** Drag the folder `Mods` from `DCS Mods` into `Saved Games\DCS` (`Saved Games\DCS.openbeta` for open beta). Choose Copy and Replace. It adds `Mods\Tech\JesterSurvivability`. The page is in Options > Special > Jester Survivability. Without it, all settings stay in `Config.lua`.
4. **Start DCS.** After a change to the Options page files or to `SurvFeed.lua`, restart DCS completely. In a running mission, LShift+R restarts the mission and reloads Jester's Lua, and it picks up `Config.lua` changes. A change made on the Options page applies at the next mission start, and DCS does not need a restart for it. Only the first installation of the page files needs a restart.

## Optional: the object feed

The sim never hands Jester a semi-active radar missile (AIM-7, R-27R/ER and similar). The only way to see one is DCS's object export. Without the feed those missiles get no call and no countermeasures, and the singer call for a ground launch comes late or not at all. The feed also gives the direction of each missile, which the cockpit structure check needs.

1. **The feed script.** Drag the folder `Scripts` from `_EXTRA (DCS Scripts)` into the DCS folder inside `Saved Games` (`Saved Games\DCS`, or `Saved Games\DCS.openbeta` for open beta). Choose Copy and Replace; it merges with the existing `Scripts` folder and adds only the feed script. It adds `Scripts\SurvFeed.lua`. The version 1.1 script writes the missile direction; an older script must be replaced.
2. **Export.lua (one line).** This file is not drag and drop, because other programs (Tacview, SRS, DCS-BIOS) use it too and a copy would overwrite theirs. Add this line at the very end of `Saved Games\DCS\Scripts\Export.lua` on a new line, creating the file if there is none. Delete nothing else.

   ```
   pcall(function() local l=require("lfs"); dofile(l.writedir()..[[Scripts\SurvFeed.lua]]) end)
   ```
3. **File access for Jester's Lua.** Jester's Lua needs the `io` library to read the feed file. In `<DCS install>\Scripts\MissionScripting.lua`, comment out the `sanitizeModule('io')` line. This gives every mission script access to the files on the PC, which is a risk with missions that are not trusted. A DCS update puts the line back.
4. **Multiplayer.** The server must allow object export. On a server that does not, the feed is empty.
5. **Restart DCS completely.** `Config.FEED.path` already points at the feed file, built from `Config.SAVED_GAMES`.

## What goes where

| Folder in this download | Goes to |
|---|---|
| `survivability` | `Saved Games\DCS_F4E\jester\mods\survivability`: the mod, `Config.lua` and `NOTES.md`. |
| `init` | `Saved Games\DCS_F4E\jester\mods\init`: the launcher that loads the mod. |
| `DCS Mods` (optional) | Its `Mods` folder goes into `Saved Games\DCS` (or `DCS.openbeta`): the Options page `Mods\Tech\JesterSurvivability`. |
| `_EXTRA (DCS Scripts)` (optional) | Its `Scripts` folder goes into `Saved Games\DCS` (or `DCS.openbeta`): `SurvFeed.lua`, the feed script that Export.lua loads. |

## Check it works

1. Start a mission in the F-4E.
2. Open the Jester wheel: Systems. The Setup ALE-40 item should be there.
3. For the Options page, open Options > Special. The page Jester Survivability should be there.
4. For the feed, set `LOG_TO_FILE = true` in `Config.lua` and start a mission. `mods\survivability\survivability.log` should contain a line reading `feed status: ... object export looks ON`.

## Updating

Copy `Config.lua` somewhere safe, drag the folders in again (Copy and Replace), then put the saved `Config.lua` back and copy any new keys from the new file into it. Version 1.1 adds `ALE40_PANEL`, `DEBUG_SIGHT_ALL` and `AIR.chaff_only_long_radar`. Replace `SurvFeed.lua` too. Restart DCS completely.

## Removing

Delete `mods\init\survivability` to switch the mod off, and `mods\survivability` for a full removal. To remove the Options page, delete `Mods\Tech\JesterSurvivability` from the DCS folder in `Saved Games`. To remove the feed, delete the SurvFeed line from `Export.lua` and delete `SurvFeed.lua`.

## Troubleshooting

- **Nothing happens:** confirm `mods\init\survivability` exists. Set `LOG_TO_FILE = true` and read `mods\survivability\survivability.log`. The log needs the `MissionScripting.lua` step.
- **The Options page does not show:** the folder `Mods\Tech\JesterSurvivability` is missing from the right DCS folder, or DCS was not restarted.
- **No call for radar-guided missiles:** the feed is not running. Look for the `feed status` line in the log, and check the Export.lua line, the `io` edit and that DCS was fully restarted.
- **Another export script stopped working:** a script before the new line is probably failing. Remove the Survivability line, restart DCS, and add it back.
- **A singer call says "unknown":** no system type was found. Send the log line to the author.
