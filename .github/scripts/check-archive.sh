#!/bin/sh
# Checks the packaged release zip in .release/: the addon and its fetched libraries are there under
# GarrisonCommander/, the loader under GarrisonCommanderLoader/, and the dev-only files .pkgmeta ignores are not. Shared by the release and pre-release workflows.
set -eu

zip=$(ls .release/*.zip)
listing=$(unzip -l "$zip")
echo "$listing"

# minimap.lua is an empty file that upstream's GarrisonCommander-Broker loads by path (#29).
for f in GarrisonCommander.toc GarrisonCommander.lua GarrisonCommander.xml Init.lua embeds.xml localization.lua \
  RelNotes.lua LICENSE minimap.lua \
  libs/LibInit/LibInit.lua libs/LibInit/LibInit.xml \
  libs/Ace3/AceBucket-3.0/AceBucket-3.0.lua libs/Ace3/AceSerializer-3.0/AceSerializer-3.0.lua \
  libs/LibItemUpgradeInfo-1.0/Core.lua libs/LibDeformat-3.0/LibDeformat-3.0.lua; do
  echo "$listing" | grep -q "GarrisonCommander/$f" || { echo "missing GarrisonCommander/$f" >&2; exit 1; }
done

# The loader is its own addon, a sibling of GarrisonCommander/ (#29).
for f in GarrisonCommanderLoader.toc Loader.lua minimap.lua; do
  echo "$listing" | grep -q " GarrisonCommanderLoader/$f" || { echo "missing GarrisonCommanderLoader/$f" >&2; exit 1; }
done

# A bare `!` here would be exempt from set -e and silently not fail. MSA-DropDownMenu-1.0 is All Rights Reserved
# and must never ship (see ATTRIBUTION.md).
for f in .github/ .luacheckrc .pkgmeta ATTRIBUTION.md CHANGELOG.md CONTRIBUTING.md HANDOFF.md README.md loader/ \
  GarrisonCommanderLoader/ libs/LibInit/MSA-DropDownMenu-1.0/; do
  if echo "$listing" | grep -q "GarrisonCommander/$f"; then
    echo "GarrisonCommander/$f should not ship in the release archive (see .pkgmeta)" >&2
    exit 1
  fi
done
