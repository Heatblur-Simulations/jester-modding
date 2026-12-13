# Jester A/A+ - Install guide

Version 1.0. Takes about two minutes. The basic mod is two folders, `aaplus` and `init`. The Options page is a third folder. AWACS, BRAA and EWRS cues need an optional hook and one security change, described below. The Options page and the log file need the same security change.

`Saved Games` means the folder that holds the `DCS` (or `DCS.openbeta`) and `DCS_F4E` folders. Close DCS before starting.

## Steps

1. **Drag and drop.** Open `Saved Games\DCS_F4E\jester\mods` (create the folders if they do not exist). Drag the folders `aaplus` and `init` from this download into it. When Windows asks, choose **Copy and Replace**. The folders merge with the existing folders and only A/A+ files are added; nothing is deleted.
2. **Path.** Open `Saved Games\DCS_F4E\jester\mods\aaplus\Config.lua` in Notepad and set `Config.SAVED_GAMES` (the line marked `PATH TO EDIT`) to the Saved Games folder, for example `C:\Users\Pat\Saved Games` or `A:\Saved Games`. It is the only path to edit, except on open beta with the AWACS hook (see below). Save.
3. **Options page (optional).** Drag the folder `Mods` from `DCS Mods` into `Saved Games\DCS` (`Saved Games\DCS.openbeta` for open beta). Choose Copy and Replace. It adds `Mods\Tech\JesterAAPlus`. The page is in Options > Special > Jester A/A+. Without it, all settings stay in `Config.lua`. The values on the page take effect only with `io` access (see "File access for Jester's Lua" below); without it, the values in `Config.lua` apply.
4. **Start DCS.** After the first installation of the Options page files, restart DCS completely. In a running mission, LShift+R restarts the mission and reloads Jester's Lua, and it picks up `Config.lua` changes. A change made on the Options page applies at the next mission start, and DCS does not need a restart for it.

## Optional: AWACS, BRAA and EWRS cues

Without this, A/A+ still searches from the RWR and the cursor, and the AWACS feature stays off (one log line says so). The cues need two things:

1. **The hook.** Drag the folder `Scripts` from `_EXTRA (DCS Scripts)` into the DCS folder inside `Saved Games` (`Saved Games\DCS`, or `Saved Games\DCS.openbeta` for open beta). Choose Copy and Replace; it merges with the existing `Scripts` folder and adds only the hook. It adds `Scripts\Hooks\AAPlusMessages.lua` and writes `Logs\aaplus_messages.txt`. `Config.AWACS_FILE` already points at that file in the `DCS` folder. On open beta, change `DCS` to `DCS.openbeta` in `Config.AWACS_FILE`. Stock AWACS replies are used only for the player's flight callsign, which the hook reports.
2. **File access for Jester's Lua.** Jester's Lua must be allowed to read that file, which means turning the `io` library back on. In `<DCS install>\Scripts\MissionScripting.lua`, comment out the `sanitizeModule('io')` line. This gives every mission script access to the files on the PC, which is a risk with missions that are not trusted. A DCS update puts the line back, and the AWACS cues stop until the edit is repeated. The Options page values and `aaplus.log` need the same access.

Then restart DCS completely once, because hooks load only at start-up.

## What goes where

| Folder in this download | Goes to |
|---|---|
| `aaplus` | `Saved Games\DCS_F4E\jester\mods\aaplus`: the mod, `Config.lua` and `DESIGN.md`. |
| `init` | `Saved Games\DCS_F4E\jester\mods\init`: the launcher that loads the mod. |
| `DCS Mods` (optional) | Its `Mods` folder goes into `Saved Games\DCS` (or `DCS.openbeta`): the Options page `Mods\Tech\JesterAAPlus`. |
| `_EXTRA (DCS Scripts)` (optional) | Its `Scripts` folder goes into `Saved Games\DCS` (or `DCS.openbeta`): `Scripts\Hooks\AAPlusMessages.lua`, the hook that writes AWACS and EWRS messages to a file. |

## Check it works

1. Start a mission in the F-4E.
2. Open the Jester wheel: Radar > A/A Plus. The entry should be there, and the mod starts in Unified mode.
3. For the Options page, open Options > Special. The page Jester A/A+ should be there.
4. For the optional hook, `Logs\aaplus_messages.txt` should exist and grow after the mission starts.

## Updating

An update replaces `Config.lua`. Copy the old `Config.lua` somewhere safe, then drag the folders in again (Copy and Replace). Keep the new `Config.lua`. Do not copy the old file back: an old file lacks new settings and keeps old default values. Set `Config.SAVED_GAMES` again (and `Config.AWACS_FILE` on open beta with the AWACS hook), and make any other personal changes in the new file. Settings made on the Options page are kept. Replace the Options page folder too, and the hook if it is installed. Restart DCS completely.

## Removing

Delete `mods\init\aaplus` to switch the mod off, and `mods\aaplus` for a full removal. To remove the Options page, delete `Mods\Tech\JesterAAPlus` from the DCS folder in `Saved Games`. Delete `AAPlusMessages.lua` from the `Scripts\Hooks` folder to stop the AWACS log.

## Troubleshooting

- **No A/A Plus entry on the Radar wheel:** `mods\init\aaplus` is missing. Press LShift+R. After a respawn the entry returns in about three seconds.
- **The Options page does not show:** the folder `Mods\Tech\JesterAAPlus` is missing from the right DCS folder, or DCS was not restarted.
- **Jester never searches:** the mode is Off, the player holds the cursor (in Unified mode the status line says pilot), or the cue is more than 60 degrees from the nose.
- **AWACS cues never start:** the hook is not installed, DCS was not fully restarted, `Logs\aaplus_messages.txt` is missing or not growing, or a DCS update undid the `io` edit.
- **Options page settings have no effect:** the `io` edit is missing, or a DCS update undid it.
- **AWACS replies start no search:** the hook is old or reports no callsign (the wheel shows `ID: <callsign>` when it does), or BRAA-reply search is turned off.
- **Jester searches the wrong place:** make sure the hook is the current version (it reports the map) and that the BRAA call was the one intended.
- **Something odd, and it should be reported:** set `LOG_TO_FILE = true` in `Config.lua` (or turn on Write aaplus.log on the Options page), fly it again, and send `mods\aaplus\aaplus.log`. The log needs the `io` edit too.
