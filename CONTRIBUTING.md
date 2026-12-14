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

## Checking in the game

Changes that touch the mission UI get an in-game check before they're committed:

1. Copy the changed files to `World of Warcraft/_retail_/Interface/AddOns/GarrisonCommander`.
2. Run `/reload` with `/console scriptErrors 1` (or BugSack) on.
3. Open the command table, and the shipyard if the change touches it.
4. Note in the commit message what was checked in the game and what wasn't.

## Commits and issues

- Work one issue at a time, and end the commit message with `Fixes #N`.
- For several issues in one commit, repeat the keyword: `Fixes #1, Fixes #2`. The form `Fixes #1, #2` closes only the first.
- Add user-facing changes to `[Unreleased]` in [CHANGELOG.md](CHANGELOG.md), linking the issue.
- Check that nothing public carries a real name, a personal email or a local path such as `C:\Users\<account>`.

## Releasing

1. In [CHANGELOG.md](CHANGELOG.md), rename `[Unreleased]` to the version and date, and list anything not checked in the game under "Known gaps".
2. Commit as `Release x.y.z`, then push a `vx.y.z` tag. The release workflow builds and publishes the zip with the BigWigs packager.
3. When the workflow is green, close the issues that shipped and the milestone. Milestones don't close on their own.
