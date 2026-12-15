# Attribution

## Original author

**GarrisonCommander** was created and maintained by **Alar of Daggerspine** (also published as Alar of Runetotem), from the Warlords of Draenor expansion through release 3.13.2 (2026-10-04). Upstream source: [alarofrunetotem/GarrisonCommander](https://github.com/alarofrunetotem/GarrisonCommander).

## Maintainers / contributors

- **Alar of Daggerspine** — original author of GarrisonCommander and of the LibInit library it is built on.
- The translators of the bundled `localization.lua` strings.
- **Octifiti** — posted the temporary 12.x fixes on the original addon's CurseForge page that the local copy carried (the API shim block at the top of `GarrisonCommander.lua`, and two library shims).
- **Tharavol** — maintainer of GarrisonCommander Continued: WoW 12.1.x compatibility and ongoing maintenance.
- **Claude** — AI coding assistant used during development to review the code and plan and implement the update.

## License

The original GarrisonCommander declares **GPL v3** in its TOC metadata (`## X-License: GPL v3`). Neither the release package nor the upstream repository includes a license file, and nothing states whether later GPL versions apply. This repository adds the standard GPL v3 text in [LICENSE](LICENSE) and is distributed under GPL v3.

Copyright (C) Alar of Daggerspine.  
Copyright (C) 2026 Tharavol.

Modified versions in this repository are marked by their commit history and by [CHANGELOG.md](CHANGELOG.md), as section 5(a) of the GPL requires.

## Bundled libraries

These are not covered by this repository's license; each keeps its own.

| Library | Version | Where | License |
| --- | --- | --- | --- |
| LibDeformat-3.0 (ckknight) | minor 1, its only release | committed in `libs/` | MIT, stated in its file header |
| LibInit (Alar), with its embedded Ace3 copies | minor 86: tag `Release-120107-86-tharavol.2` (upstream `Release-120107-86`) | fetched at packaging time (`.pkgmeta` externals), from the [Tharavol/LibInit](https://github.com/Tharavol/LibInit) fork | No license file upstream |
| AceBucket-3.0, AceSerializer-3.0 (Ace3) | tag `Release-r1403` | fetched at packaging time | Ace3's own license |
| LibItemUpgradeInfo-1.0 | minor 37: tag `Release-120005-36-tharavol.1` (upstream `Release-120005-36`) | fetched at packaging time, from the [Tharavol/LibItemUpgradeInfo](https://github.com/Tharavol/LibItemUpgradeInfo) fork | No license file upstream |

Each is the latest release of its upstream as of 2026-12-15. `Init.lua` refuses to load with a LibInit older than the pinned minor.

Only libraries with a clear license are committed here. The rest are fetched by the packager, as upstream did.

### MSA-DropDownMenu-1.0 is not included

Upstream LibInit embeds **MSA-DropDownMenu-1.0** by Marouan Sabbagh (Kaliel). Its file header says "All Rights Reserved", and its [CurseForge page](https://www.curseforge.com/wow/addons/msa-dropdownmenu-10) lists the license as All Rights Reserved, with nothing granting permission to redistribute it. GarrisonCommander Continued therefore does not ship it ([#9](https://github.com/Tharavol/GarrisonCommanderContinued/issues/9)).

The LibInit fork's tag `Release-120107-86-tharavol.2` removes the library and its include. Within LibInit only `factory:DropDown` uses it, and GarrisonCommander never calls that: its option dropdowns are AceGUI's, and the follower page uses Blizzard's `UIDropDownMenuTemplate`. In this build `factory:DropDown` raises a clear error if the library isn't loaded by another addon. The release workflow's archive check fails if the library's folder appears in the zip.

## Notes

GarrisonCommander Continued starts from upstream release **3.13.2** (tag `3.13.2`, commit `ab6819a`). The first commit in this repository is that release's packaged addon files, unmodified, without the libraries the packager fetches. The packaged files differ from the upstream tag only where the BigWigs packager filled in version tokens and debug blocks.

The second commit adds the API shim block from Octifiti's CurseForge comment, which the local copy this fork started from already carried. It is kept as found, in its own commit. Because the shims defined globals that other addons may test for, [#3](https://github.com/Tharavol/GarrisonCommanderContinued/issues/3) later replaced them: the item functions are now aliased in the addon's own environment (`Init.lua`), and the library shims became fixes in pinned forks of LibInit and LibItemUpgradeInfo.

The upstream repository also holds a separate `GarrisonCommander-Broker` addon, which the upstream packager moved out into its own folder. It is not part of this continuation.

The display name (the `## Title` shown in the client's AddOns list) is **GarrisonCommander Continued**. The shipped folder, the `/gac` slash command and the `dbGAC` / `dbGACperChar` saved variables are unchanged, so an existing install upgrades in place.

The release zip also holds **GarrisonCommanderLoader**, a small addon that loads GarrisonCommander when a mission table or shipyard opens ([#29](https://github.com/Tharavol/GarrisonCommanderContinued/issues/29)). Its `minimap.lua` is upstream's minimap shortcut code, moved there from the main addon. `GarrisonCommander/minimap.lua` stays as an empty file, because upstream's separate GarrisonCommander-Broker loads it by path.

If you are the original author and would like this attribution corrected, expanded, or removed, please open an issue.
