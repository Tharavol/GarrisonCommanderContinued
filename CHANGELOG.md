# Changelog

All notable changes to GarrisonCommander Continued are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/), continuing from upstream 3.13.2.

## [Unreleased]

## [3.15.1] - 2026-12-15

GarrisonCommander now loads only at the Draenor mission table and shipyard, through the new GarrisonCommanderLoader addon. Mission sorting works again, menus use Blizzard's current menu system, the 2017 Wowhead reward data is gone, and the bundled libraries are updated. This release covers milestones 3.14.0, 3.15.0 and 3.15.1.

### Added

- The "Big screen" option is back in the header menu: a wider mission table with each follower's available missions beside the follower list. Upstream had switched it off without explanation; it is off by default and needs a `/reload` to apply ([#28](https://github.com/Tharavol/GarrisonCommanderContinued/issues/28)).

### Fixed

- Hovering an item reward in the mission list no longer leaves the game's tooltip running tainted for the rest of the session. GarrisonCommander stopped and then restored the tooltip's update script to keep its own lines, and the restored script kept the addon's taint. That taint can spread to action buttons and is the likely cause of "GarrisonCommander tried to call the protected function" errors on action bars away from the garrison. The lines are now added after each tooltip refresh instead ([#29](https://github.com/Tharavol/GarrisonCommanderContinued/issues/29)).
- Right-clicking a follower in a mission's party opens its menu again (follower name, "Ignore for this mission", and the followers to consider again); it errored since 11.0 removed `EasyMenu` ([#16](https://github.com/Tharavol/GarrisonCommanderContinued/issues/16)).
- Mission rewards no longer depend on Blizzard's deprecated specialization functions, which exist only while the `loadDeprecationFallbacks` setting is on ([#27](https://github.com/Tharavol/GarrisonCommanderContinued/issues/27)).
- The "Sort missions by" option orders the mission list again. Since Blizzard's list became a scroll box (10.0) it re-sorted the missions itself, so every option showed Blizzard's order ([#19](https://github.com/Tharavol/GarrisonCommanderContinued/issues/19)).
- Right-clicking a mission in the list (to have automatic party filling skip it) and GarrisonCommander's tooltip lines work on every row, including rows the list creates after the addon loads; they were set up only on the rows that existed at load ([#19](https://github.com/Tharavol/GarrisonCommanderContinued/issues/19)).
- Sorting missions by "Global approx. hourly xp reward" works; it left the list unsorted. Three rare Lua errors are gone too: when copying an old reward list into an empty profile, when checking which party member counters a threat, and when a follower can't be removed from a party. Each of these used a name the addon never defined ([#23](https://github.com/Tharavol/GarrisonCommanderContinued/issues/23)).
- Moving a slider or changing a dropdown in the header menu no longer turns its label green; only checkboxes change color with their value ([#23](https://github.com/Tharavol/GarrisonCommanderContinued/issues/23)).

### Changed

- GarrisonCommander and GarrisonCommanderLoader declare `## AllowLoadGameType: mainline`, the same as Blizzard's garrison UI, so a copy installed for another game version (Classic, WoW Forever) is not loaded there. Not checked in a non-retail client.
- GarrisonCommander loads only when a Draenor garrison mission table or shipyard opens. A new addon in the release zip, GarrisonCommanderLoader, does the loading and holds the minimap button shortcuts. Until now GarrisonCommander loaded with Blizzard's garrison UI, which the landing page, alerts and other addons load anywhere; it then ran in places it has no use, such as delves. Once loaded it stays loaded until `/reload`, but leaving the table now stops its loot-message handler and releases its follower-upgrade key bindings. Upstream's GarrisonCommander-Broker, if installed, no longer adds a second copy of the minimap shortcuts; `GarrisonCommander/minimap.lua`, which it loads, is now empty ([#29](https://github.com/Tharavol/GarrisonCommanderContinued/issues/29)).
- The mission table and the shipyard can be moved with a mover addon such as BlizzMove, and GarrisonCommander's header moves with them. The header now follows the frame instead of holding it in place, so without a mover the table opens where Blizzard places it, about 50 pixels higher than before ([#26](https://github.com/Tharavol/GarrisonCommanderContinued/issues/26)).
- GarrisonCommander no longer replaces Blizzard's mission list, mission page close button and tab scripts; it runs after them instead. This should leave less taint in Blizzard's garrison UI ([#19](https://github.com/Tharavol/GarrisonCommanderContinued/issues/19)).
- GarrisonCommander refuses to load with a LibInit older than minor 86, the version it is packaged with; older copies lack the 12.x fixes. A manual install needs the `libs` folder from a release zip ([#20](https://github.com/Tharavol/GarrisonCommanderContinued/issues/20)).
- Development only: luacheck runs with all of its warnings, and the code has none. Unused variables, dead code and shadowed names are gone, and lines are at most 160 characters ([#23](https://github.com/Tharavol/GarrisonCommanderContinued/issues/23)).

### Removed

- The container contents and drop rates in reward tooltips, and the extra "best item" icon beside a mission's rewards. They came from Wowhead data scraped in 2017, and the game offers no way to list what a container holds. A container now counts at its own vendor or auction price in the mission's estimated gold value, and item rewards show their auction value when an auction addon provides one ([#21](https://github.com/Tharavol/GarrisonCommanderContinued/issues/21)).
- The follower page's trait counters and their category dropdown, which never appeared: upstream had switched them off, and the dropdown was built on `EasyMenu`. Nothing visible changes ([#17](https://github.com/Tharavol/GarrisonCommanderContinued/issues/17)).

### Known gaps

- The release of the follower upgrade key bindings when the table closes (#29) was not checked in the game: no follower could take an upgrade. Keys worked normally before and after opening the table.
- `## AllowLoadGameType: mainline` was not checked in a non-retail client.

## [3.13.4] - 2026-12-14

Tooling and cleanup. Nothing changes in how the addon plays.

### Changed

- The in-game release notes (help panel) include 3.13.3; they stopped at 3.13.2. Upstream files nothing used (`RelNotes.bak`, `RelNotes.json`, `doc.txt`, and the 2.x `CHANGELOG.txt`, still in upstream's repository) are removed ([#12](https://github.com/Tharavol/GarrisonCommanderContinued/issues/12)).
- The unfinished `GarrisonCommanderLoader` addon is removed. It shipped inside the `GarrisonCommander` folder, where the game never loaded it, and GarrisonCommander already loads with the Blizzard garrison UI ([#13](https://github.com/Tharavol/GarrisonCommanderContinued/issues/13)).
- Development only: luacheck and CI on every push ([#10](https://github.com/Tharavol/GarrisonCommanderContinued/issues/10)), issue templates and a daily TOC Interface check ([#11](https://github.com/Tharavol/GarrisonCommanderContinued/issues/11)), the drag debug output uses `GetMouseFoci` ([#14](https://github.com/Tharavol/GarrisonCommanderContinued/issues/14)), and an unused `loadstring` filter builder is removed ([#15](https://github.com/Tharavol/GarrisonCommanderContinued/issues/15)).

### Known gaps

- Not loaded in the game before release. The addon code is unchanged apart from debug-only lines and dead code; the package differs from 3.13.3 by the removed `loader/` folder and the new release-notes entry.
- The mission table still can't be moved ([#26](https://github.com/Tharavol/GarrisonCommanderContinued/issues/26), planned for 3.14.0).

## [3.13.3] - 2026-12-14

First release of GarrisonCommander Continued, for patch 12.1.7.

### Changed

- Continued as GarrisonCommander Continued: the AddOns list shows the new title, and the TOC points to this repository. The folder, `/gac` command and saved settings are unchanged.
- Both TOCs target `## Interface: 120107`, so the AddOns list no longer shows the addon as out of date on 12.1.7. The Simplified and Traditional Chinese descriptions now appear under the right locales ([#2](https://github.com/Tharavol/GarrisonCommanderContinued/issues/2)).
- The addon no longer defines `GetItemInfo`, `GetItemCount`, `GetMoneyString`, `GetBuildInfo` or `GARRISON_FOLLOWER_MAX_UPGRADE_QUALITY` as globals, so other addons that test for those functions see the real client. The removed item functions are aliased to `C_Item` inside the addon only ([#3](https://github.com/Tharavol/GarrisonCommanderContinued/issues/3)).
- Releases are built from this repository: libraries come from pinned tags (LibInit and LibItemUpgradeInfo from Tharavol forks fixed for 12.x, Ace3 from GitHub instead of SVN), the zip leaves out the developer docs, and the unrelated GarrisonCommander-Broker folder entry is gone ([#8](https://github.com/Tharavol/GarrisonCommanderContinued/issues/8)).
- The release no longer includes MSA-DropDownMenu-1.0, which LibInit bundled but whose license (All Rights Reserved) doesn't allow redistribution. GarrisonCommander never used it ([#9](https://github.com/Tharavol/GarrisonCommanderContinued/issues/9)).
- The backdrop helpers give a frame Blizzard's backdrop support when it lacks it, so a frame created without `BackdropTemplate` no longer errors on `SetBackdrop` ([#5](https://github.com/Tharavol/GarrisonCommanderContinued/issues/5)).
- Removed references to the mission and follower lists from before Blizzard's ScrollBox lists (`listScroll`, `scrollChild`). They were always nil and would have errored in the disabled large-window layout ([#6](https://github.com/Tharavol/GarrisonCommanderContinued/issues/6)).

### Fixed

- Opening the command table no longer errors in `CreateHeader` when LibInit's localization fails to load, which stopped the rest of setup ([#25](https://github.com/Tharavol/GarrisonCommanderContinued/issues/25)).
- The shipyard map no longer errors when a mission's reward is an item without its own icon; it uses `C_Item.GetItemIconByID` in place of the removed `GetItemIcon` ([#4](https://github.com/Tharavol/GarrisonCommanderContinued/issues/4)).

### Known gaps

- The mission table can't be moved, by the addon or by BlizzMove. Upstream disabled this too; making it movable is planned for 3.14.0 ([#26](https://github.com/Tharavol/GarrisonCommanderContinued/issues/26)).
- The `loader/` folder ships nested inside the addon folder, where the client never loads it, as in upstream 3.13.2.

## Upstream releases

Releases up to 3.13.2 (2026-10-04) were published by Alar of Daggerspine. Their notes are in the in-game help (`RelNotes.lua`), and older ones (2.4.7 to 2.12.0) in [upstream's CHANGELOG.txt](https://github.com/alarofrunetotem/GarrisonCommander/blob/3.13.2/CHANGELOG.txt).
