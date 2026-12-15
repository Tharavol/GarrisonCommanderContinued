#!/bin/sh
# Prints the CHANGELOG.md section for a release tag, for the GitHub release body.
# Usage: sh .github/scripts/release-notes.sh 3.13.3
#
# Tags have no "v" prefix: LibInit's NumericVersion reads "v3.13.3" as 313, not 31303.
# A stable tag (X.Y.Z) needs a "## [X.Y.Z]" section. A prerelease tag (X.Y.Z-beta.N) uses the "## [X.Y.Z]" section
# if there is one yet, otherwise "## [Unreleased]".
set -eu

tag=${1:?usage: release-notes.sh <tag>}
version=$tag
base=${version%%-*}

section() {
  # Lines after the "## [$1]" heading, up to the next "## " heading, without leading/trailing blank lines.
  awk -v want="$1" '
    index($0, "## [" want "]") == 1 { found = 1; next }
    found && /^## / { exit }
    found { print }
  ' CHANGELOG.md | sed -e '/./,$!d' | sed -e :a -e '/^\n*$/{$d;N;ba' -e '}'
}

notes=$(section "$base")
if [ -z "$notes" ] && [ "$version" != "$base" ]; then
  notes=$(section "Unreleased")
fi
if [ -z "$notes" ]; then
  echo "CHANGELOG.md has no section for $tag" >&2
  exit 1
fi
printf '%s\n' "$notes"
