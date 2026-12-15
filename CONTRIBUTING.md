# Contributing

Setup and routine for working on GarrisonCommander Continued. Current work is tracked on GitHub: the description of each [milestone](https://github.com/Tharavol/GarrisonCommanderContinued/milestones) gives the order, and each issue holds its own details.

## Setup

Commits are attributed to the project handle, set per clone:

```
git config user.name Tharavol
git config user.email 307232816+Tharavol@users.noreply.github.com
```

On Windows, `core.autocrlf` is `true`, so working-tree files use CRLF. Keep them that way after editing.

The libraries in `.pkgmeta`'s externals are not committed. For a local install, copy `libs/LibInit`, `libs/Ace3` and `libs/LibItemUpgradeInfo-1.0` from a release zip.

## Linting

CI runs [luacheck](https://github.com/lunarmodules/luacheck) and a packaging dry run on every push and pull request. Run `luacheck .` before committing; it should report 0 warnings.

`.luacheckrc` lists the WoW globals the addon reads, checked against the 12.1.7 UI source. When code starts using another WoW global, confirm it exists on the current client, then add it there. An "undefined variable" warning for a Blizzard name usually means the API was removed.

Most files run in the private environment from `ns.Configure()`, so their own "globals" are listed in the `gcenv` std, which doesn't apply to files that don't call it. `GarrisonCommanderLoader/` is a separate addon and doesn't call it either. Every luacheck warning is on (#23). The per-file ignores at the end are the only exceptions: removed Blizzard functions that the code checks for before calling.

## Checking in the game

Changes that touch the mission UI get an in-game check before they're committed:

1. Copy the changed files to `World of Warcraft/_retail_/Interface/AddOns/GarrisonCommander`. The loader's files go to the sibling folder `GarrisonCommanderLoader`, not inside `GarrisonCommander`.
2. Run `/reload` with `/console scriptErrors 1` (or BugSack) on. GarrisonCommander loads only when a table opens, so a load error appears then, not at login.
3. Open the command table, and the shipyard if the change touches it.
4. Note in the commit message what was checked in the game and what wasn't.

## Commits and issues

- Work one issue at a time, and end the commit message with `Fixes #N`.
- For several issues in one commit, repeat the keyword: `Fixes #1, Fixes #2`. The form `Fixes #1, #2` closes only the first.
- Add user-facing changes to `[Unreleased]` in [CHANGELOG.md](CHANGELOG.md), linking the issue.
- Check that nothing public carries a real name, a personal email or a local path such as `C:\Users\<account>`.

## Releasing

1. In [CHANGELOG.md](CHANGELOG.md), rename `[Unreleased]` to the version and date, and list anything not checked in the game under "Known gaps". Add a short entry for the version at the top of the release notes in `RelNotes.lua`: the in-game help shows them, and the client reads at most five lines of an entry.
2. Commit as `Release x.y.z`, then push an `x.y.z` tag, with no `v` prefix: LibInit reads the version as a number, and `v3.13.3` would come out as 313 rather than 31303. The release workflow builds the zip with the BigWigs packager, checks its contents, and publishes it with this version's CHANGELOG section as the notes. It stops before publishing if CHANGELOG.md has no `## [x.y.z]` section.
   For a test build, push `x.y.z-beta.N` (or `-alpha.N`) instead. The pre-release workflow publishes it as a GitHub pre-release, using `[Unreleased]` if there is no section for the version yet.
3. When the workflow is green, close the issues that shipped and the milestone. Milestones don't close on their own.
