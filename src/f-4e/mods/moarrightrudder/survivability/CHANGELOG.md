# Changelog - Jester Survivability

Versions follow major.minor. The guide and the README carry the version.

## 1.1

**Missile sighting**
- Jester sights a missile while its motor burns and while its smoke trail hangs in the air (10 s after burnout), after the reaction time for its range. This is the new default (`MISSILE_VISION = 'plume'`). The previous behavior, where every missile inside the range was sighted, is the debug switch `DEBUG_SIGHT_ALL`.
- The cockpit structure (canopy bows, instrument panel, ejection seats) hides a missile from Jester in some directions. This now applies to feed missiles as well. A missile that the structure hides gets no warning and no program from the mod. A sighted missile stays sighted.
- The feed script `SurvFeed.lua` now writes the direction of each missile in the aircraft axes. **The player must replace `SurvFeed.lua` and restart DCS completely** (LShift+R does not reload Export scripts). With an older `SurvFeed.lua`, the structure check is skipped and the mod hides no feed missile.
- SAM reaction time reaches its short value at 3 NM instead of 5 NM (`REACT_SAM`).
- The sighting range is 30 NM for fighter missiles and SAMs (40 NM and 25 NM in 1.0).

**Countermeasures**
- A long radar shot (a fighter launch from beyond 7 NM with an RWR emitter at the shooter's bearing) gets chaff only. The setting is `AIR.chaff_only_long_radar` and the Options page has a switch for it.
- Setup ALE-40 sets the pilot's countermeasure panel from the new Custom ALE-40 settings (`Config.ALE40_PANEL`): chaff burst count and interval, chaff salvo count and interval, flare burst count and interval.

**Options page**
- New page in Options > Special > Jester Survivability, in the new folder `DCS Mods`. It holds the feature switches, missile sighting, the object feed, the RWR SAM launch warning, the Jester Dispense Settings (Flare only, Chaff only, Chaff and Flare), the chaff-only switch, the Custom ALE-40 settings and the log switch. Changes apply at the next mission start.

**Fixes**
- The launcher in `init` applies the Options page settings. **The player must replace the `init` folder.**
- A SAM launch warning from the RWR is given once, also when Jester is not allowed to dispense.
- Missile sighting uses SAM timing when the missile came from the ground (no launching aircraft found, or the object feed reports a ground launch) or has a SAM type name. Otherwise it uses aircraft timing.
- Clock positions in calls for missiles that Jester sights himself are rounded to the nearest hour.

**Removed**
- The stock RWR call-out fixes of 1.0 are not part of 1.1.

**Updating**
- An update keeps the new `Config.lua`. The player makes personal changes again in the new file.

**Documents**
- The user guide and the new technical manual are rebuilt in a common layout. The technical manual covers the rules, the dependencies, the measured data, the settings and the checks.

## 1.0 - first public release

**Missile detection and calls**
- Jester sees every incoming missile whose plume is in view (inside 40 NM for fighter missiles, 25 NM for SAMs), without stock's random roll.
- Early call "Missile, clock" on a long shot, then "Missile missile missile, clock" at 14 s to impact (18 s for a SAM). One call per direction.
- A long shot in the rear sector gets no warning and no program while it stays there.

**Countermeasures**
- A chaff, flare or combined program timed to the time to impact (10 s for fighter missiles, 14 s for SAMs).
- Close shots with a quiet RWR get flares. SAMs get chaff, and both when first seen close.
- The mod sets the chaff and flare mode knobs to SGL while the program runs and restores them afterwards.
- Setup ALE-40 item on the wheel under Systems programs the dispenser. The Jester CMS menu selects who dispenses.

**Singer calls**
- "Singer, clock, type" for ground-launched radar missiles that the ALR-46 does not report (SA-5, SA-6, SA-8, SA-10, SA-11, SA-19, Hawk, Patriot, Rapier and active-radar air missiles).

**Optional object feed**
- `_EXTRA (DCS Scripts)` and the steps in `INSTALL.md` let Jester see semi-active radar missiles (AIM-7, R-27R/ER) and call singers at launch.

**Related**
- Fixes for stock RWR call-out bugs are separate mods in the `fixes` folder of the repository.
