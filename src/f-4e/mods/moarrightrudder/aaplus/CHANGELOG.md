# Changelog - Jester A/A+

Versions follow major.minor. The guide and the README carry the version.

## 1.0 - first public release

**Searching**
- Directed search from a cue: an RWR emitter, an AWACS BRAA reply, an EWRS group, or where the player parks the cursor. Jester steps the antenna through elevation bars with a different gain for look-up and look-down, then focuses what he finds and holds the beam on it.
- Cursor search: bump the cursor up or down before letting go and Jester scans level plus that side only, two laps.
- When a report gives the contact's altitude, the search works a tight pattern around that elevation.
- Cues are ranked by threat; a new cue interrupts a running search only if it clearly outscores it.
- Periodic IFF challenge every 15 s while the radar is the picture on the scope (`IFF_PERIODIC`), and at once on a new contact (`IFF_ON_NEW_CONTACT`) or a lock (`IFF_ON_LOCK`). Turning the periodic challenge off keeps the other two.
- An RWR cue at 2 or 10 o'clock starts a search.

**Modes**
- Radar > A/A Plus: Unified (default), Pilot and Off. Status line in the middle of the wheel.
- Off mode does not change the radar gain or drop stock Jester's focus.
- In Unified, slewing the cursor gives the player control and a double press hands it back; control also returns after 90 s idle, and at once when the radar leaves the A/A context (Dive Toss, Dive Laydown or another A/G mode).

**Context button**
- A short press steps through contacts left to right across the scope and turns around at each end, never repeating the end contact.
- A long press locks the focused contact, faster than stock.
- Turning context button search off changes only the short press. The long press (lock) and the double press (hand back) still work.
- A lock the player makes by hand with the antenna hand controller is kept.
- Lock start is silent. A lost or abandoned lock is forgotten for 20 s.
- Look-down locks: a short preparation follows the contact until the paint is steady, then fires the lock.

**Close in**
- The background scan freezes while a bandit is inside 5 NM. The freeze has no option of its own; only Off mode has none.
- BFM ends when no bandit is inside 5 NM, or 1 NM beyond the BFM range if that is farther.
- BFM mode: chatter muted, speed calls on, IFF challenge on lock.

**Optional AWACS, BRAA and EWRS cues**
- Needs the hook in `_EXTRA (DCS Scripts)` and the `io` change described in `INSTALL.md`.
- Bearings are corrected for each map's magnetic variation. Only AWACS replies addressed to the player's flight callsign are used.
- Turning BRAA-reply search off does not disable EWRS cues.

**Options page**
- Options > Special > Jester A/A+ holds the main settings (mode, search, AWACS and EWRS, BFM, IFF, logging). A change applies at the next mission start. Without the page, all settings stay in `Config.lua`. The page values need the `io` change.
- Turning radar search for cues off does not turn off the scan freeze or lock preparation.
- The options text uses the term BRAA.

**Updating**
- A `Config.lua` from an earlier version that lacks `SEARCH_HOOKS` no longer turns off lock preparation or cursor hand-back.
- An update keeps the new `Config.lua`. The player makes personal changes again in the new file.

**Related**
- The fixes for single-bandit lock and close-bandit awareness are separate mods and are not part of Jester A/A+.
