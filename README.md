# GarrisonCommander Continued

A World of Warcraft addon for the Warlords of Draenor garrison mission table. It estimates each mission's success chance, proposes a party, and can send every available follower out in one click.

This is a continuation of [GarrisonCommander](https://github.com/alarofrunetotem/GarrisonCommander) by Alar of Daggerspine, being updated for patch 12.1.7. The shipped folder, slash command and saved settings are still `GarrisonCommander`. See [ATTRIBUTION.md](ATTRIBUTION.md) for the history.

## Features

- **Success chance in the mission list**, optionally counting only followers who are free right now.
- **Proposed party** for each mission, with a button to fill it in.
- **Mission control**: start every mission that meets your rules, in one click.
- **Per-mission follower exclusions**: ignore a follower for one mission, or ignore maxed or busy followers everywhere.
- **Mission sorting.**
- **Works with mover addons** such as BlizzMove: GarrisonCommander's header moves with the mission table and the shipyard.
- **Big screen** (optional, off by default): a wider mission table with each follower's available missions beside the follower list.
- **Tooltips** that list the followers who counter a mission's threats, with each countered trait or ability shown.
- **Shipyard support**: the same help for naval missions.
- **Minimap shortcuts**: Ctrl-click the expansion landing page button for the garrison report, Shift-click for the class hall, Ctrl-Shift-click for the Battle for Azeroth report and Ctrl-Alt-click for the covenant sanctum.

## Installation

1. Download the latest release zip from the [Releases](https://github.com/Tharavol/GarrisonCommanderContinued/releases) page.
2. Extract both folders, `GarrisonCommander` and `GarrisonCommanderLoader`, into `World of Warcraft/_retail_/Interface/AddOns/`, replacing any existing `GarrisonCommander` folder.
3. Restart or reload the game client.

Upgrading from the original GarrisonCommander needs no other steps: the folder and settings are the same.

GarrisonCommanderLoader loads GarrisonCommander when a garrison mission table or shipyard opens; without it, GarrisonCommander never loads. Keep both enabled.

## Usage

Open the command table in your garrison. GarrisonCommander loads when the table opens, and its `/gac` commands work from then until you log out or `/reload`.

| Command | Effect |
| --- | --- |
| `/gac gui` | Open the options |
| `/gac silent` | Turn GarrisonCommander's chat messages off, or back on |

## Reporting issues

Please report bugs and requests on the [issue tracker](https://github.com/Tharavol/GarrisonCommanderContinued/issues). Include the full Lua error text (with BugSack/BugGrabber if you use them), the game version, and what you were doing at the command table or shipyard.

## Development

Planned work is tracked as [milestones](https://github.com/Tharavol/GarrisonCommanderContinued/milestones). Setup and the release routine are in [CONTRIBUTING.md](CONTRIBUTING.md), and context for picking the project up is in [HANDOFF.md](HANDOFF.md).

## Changelog

See [CHANGELOG.md](CHANGELOG.md).

## Credits

Originally created and maintained by Alar of Daggerspine (also published as Alar of Runetotem). See [ATTRIBUTION.md](ATTRIBUTION.md) for full credits.

## License

GarrisonCommander Continued is licensed under the **GNU General Public License v3.0**, matching the license declared in the original addon's TOC metadata. The full license text is in [LICENSE](LICENSE). Bundled libraries keep their own licenses; see [ATTRIBUTION.md](ATTRIBUTION.md).
