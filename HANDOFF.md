# Handoff

Context for picking this project up on another machine, or in a fresh AI session.
Update this file whenever something below stops being true.

**Last updated:** 2026-12-14

## What this is

**GarrisonCommander Continued** is a WoW addon for the Warlords of Draenor garrison
mission table and shipyard: success-chance estimates, proposed parties, and
one-click mission starts. Originally by **Alar of Daggerspine** (last upstream
release 3.13.2, 2026-10-04); continued for **patch 12.1.7** by **Tharavol** with
implementation help from **Claude (Anthropic)**.

- Upstream: https://github.com/alarofrunetotem/GarrisonCommander (CurseForge project `86760`, WoWInterface `23426`)
- Repo: `Tharavol/GarrisonCommanderContinued`
- License: GPL v3, as declared in the original TOC. See [LICENSE](LICENSE) and [ATTRIBUTION.md](ATTRIBUTION.md).

**Naming.** The display name (`## Title`) is "GarrisonCommander Continued". The
**addon folder, TOC filename, `/gac` command and `dbGAC` / `dbGACperChar` saved
variables stay `GarrisonCommander`**, so the package installs over the original
and keeps existing settings. The repository folder is `GarrisonCommanderContinued`;
the packager builds a `GarrisonCommander` folder from it (`package-as`).

## Current status

Repository set up on 2026-12-14 from upstream 3.13.2. **3.13.3**, the first
release for 12.1.7, shipped on 2026-12-14; `CHANGELOG.md` lists its changes and
known gaps. **3.13.4** (tooling and cleanup) followed the same day. Next is
milestone 3.14.0. The
community API shims are gone: removed item functions (`GetItemInfo`,
`GetItemCount`) are aliased to `C_Item` in the addon's own environment
(`ns.Configure()`, `Init.lua`), never in `_G`. A file that doesn't call
`ns.Configure()` needs its own `local` alias.

In-game passes on 12.1.7 are logged in #1. The last one, on the build that became
3.13.3, found no errors at the command table or the shipyard. The mission table
can't be moved (upstream behavior); #26 plans that for 3.14.0.

The work is planned as milestones on GitHub, in order:

| Milestone | Scope |
| --- | --- |
| 3.13.3 | 12.1.7 compatibility: load errors, TOC, removed APIs, packaging, library licensing |
| 3.13.4 | Tooling and cleanup: luacheck, CI, templates, leftovers |
| 3.14.0 | Modern menus and Blizzard UI hooks |
| 3.15.0 | Libraries and data: library updates, licensing, reward data |
| 3.15.1 | Review: docs, code polish, in-game release check |

Each milestone's description gives its order; each issue holds its own details.

## Repo layout and history

The first commit is upstream 3.13.2's **unmodified** packaged files (without
fetched libraries), so every change is reviewable as a diff against it. Preserve
that commit.

```
GarrisonCommander.toc   metadata and load order
Init.lua                LibInit addon object, shared helpers (backdrops, hooks)
GarrisonCommander.lua   main module: mission list, tooltips, hooks (largest file)
GarrisonCommander.xml   templates
Widgets.lua             AceGUI-style widgets
MissionCache.lua, FollowerCache.lua, PartyCache.lua   data caches
MatchMaker.lua          party scoring and mission filters
MissionControl.lua      one-click mission starts (command table)
ShipYard.lua, ShipControl.lua   the same for the shipyard
MissionCompletion.lua   automatic mission completion
FollowerPage.lua, FollowerRecruiting.lua, BuildingPage.lua   other tabs
wowhead.lua             reward data scraped from Wowhead in 2017
localization.lua        all locales
RelNotes.lua            in-game help text and release notes (edited by hand)
libs/                   LibDeformat committed; the rest fetched via .pkgmeta
GarrisonCommanderLoader/   separate addon (packaged as a sibling folder): loads
                        GarrisonCommander when a table opens; minimap shortcuts
```

**LibInit comes from the Tharavol/LibInit fork**, branch `tharavol-12.1.7`. When
moving to a newer upstream LibInit, carry over the fork's changes: no
`:Zone.Identifier` files, and no MSA-DropDownMenu-1.0 (All Rights Reserved; see
ATTRIBUTION.md and #9). The release archive check fails if MSA reappears.

## WoW API facts

- **Interface number:** `major * 10000 + minor * 100 + patch`. 12.1.7 is `120107`,
  confirmed on the client with `/dump select(4, GetBuildInfo())`.
  The daily TOC Interface Check workflow (retail only) bumps it on `main` when a
  new patch ships; pull before editing the TOC. A bump is not a compatibility check.
- **Telling removed globals from shims:** `issecurevariable("Name")` returns `false`
  when an addon defined the global (so Blizzard's is gone) and `true` when
  Blizzard's still exists. Useful while community shims are installed.
- **LibInit's localization comes from CurseForge.** Its source holds only
  `@localization@` tokens; the strings are filled in when CurseForge packages it.
  The 84 package's file has a syntax error, so never assume LibInit's locale exists.
- The mission list already uses `ScrollBox:EnumerateFrames()`. The fields from the
  old list UI (`listScroll`, `scrollChild`) no longer exist and are no longer
  referenced (#6); a ScrollBox's inner frame is `ScrollTarget`.
- `EasyMenu` was removed in 11.0; menus need `MenuUtil`. The party member
  right-click menu uses `MenuUtil.CreateContextMenu` (#16). Nothing calls
  `EasyMenu` any more: the follower page's trait counter dropdown, which
  upstream had switched off, was removed (#17).
- `GetMouseFocus` was removed in 11.0. `GetMouseFoci()` replaces it and returns a
  list, which can be empty (#14).
- When a Blizzard frame's behavior can't be settled with `/run` probes, read the
  real `Blizzard_GarrisonUI` source (`Gethe/wow-ui-source`, on the tag matching
  the client) instead of guessing.
- Hooks on Blizzard frames are post-hooks (`SecureHook`, `SecureHookScript`).
  The mission list is a ScrollBox, so its buttons are set up as it acquires them
  (`HookMissionList`), and the mission sort is applied to its data provider after
  `MissionList:Update` (#19). Raw hooks remain only on GarrisonCommander's own
  Mission Control buttons.
- The #18 audit (an issue comment) lists every Blizzard hook target and frame
  field the addon uses, checked against 12.1.7. Recheck it when a patch changes
  `Blizzard_GarrisonUI`.

## Dev loop

No automated tests. CI (`.github/workflows/ci.yml`) runs luacheck and a packaging
dry run with the archive check; run `luacheck .` locally (see CONTRIBUTING.md).
The per-file ignores in `.luacheckrc` are a list of known problems: one removed
API with a fallback, and names that are never defined (#23).

In game: the addon lives under `Interface\AddOns\GarrisonCommander\`. Do not write
to the WoW directory without being asked. Use `/console scriptErrors 1` (or
BugSack), and `/reload` after every change. The packager fetches LibInit, Ace3
and LibItemUpgradeInfo; for a local install, copy them from a release zip or the
original addon.

## Open questions

- **wowhead.lua** is scraped third-party data. Planned to be replaced with live
  API data (milestone 3.15.0).
