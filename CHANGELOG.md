# Changelog

All notable changes to GarrisonCommander Continued are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/), continuing from upstream 3.13.2.

## [Unreleased]

### Changed

- Continued as GarrisonCommander Continued: the AddOns list shows the new title, and the TOC points to this repository. The folder, `/gac` command and saved settings are unchanged.

### Fixed

- Opening the command table no longer errors in `CreateHeader` when LibInit's localization fails to load, which stopped the rest of setup ([#25](https://github.com/Tharavol/GarrisonCommanderContinued/issues/25)).
- The shipyard map no longer errors when a mission's reward is an item without its own icon; it uses `C_Item.GetItemIconByID` in place of the removed `GetItemIcon` ([#4](https://github.com/Tharavol/GarrisonCommanderContinued/issues/4)).

## Upstream releases

Releases up to 3.13.2 (2026-10-04) were published by Alar of Daggerspine. Their notes are in [CHANGELOG.txt](CHANGELOG.txt) and on the [upstream repository](https://github.com/alarofrunetotem/GarrisonCommander).
