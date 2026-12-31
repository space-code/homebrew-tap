#!/usr/bin/env bash
# Points Formula/linkctl.rb to a release of linkctl, the latest stable one by default.
# Usage: scripts/update-linkctl.sh [version]
set -euo pipefail

repo=https://github.com/space-code/linkctl
formula=$(cd "$(dirname "$0")/.." && pwd)/Formula/linkctl.rb

version=${1:-}
if [[ -z "$version" ]]; then
  latest=$(curl -fsSL --retry 3 -o /dev/null -w '%{url_effective}' "$repo/releases/latest")
  version=${latest##*/}
fi
version=v${version#v}
if [[ ! "$version" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "error: '$version' is not a stable version" >&2
  exit 1
fi

checksums=$(curl -fsSL --retry 3 "$repo/releases/download/$version/checksums.txt")
updated=$(cat "$formula")
for file in linkctl-darwin-arm64 linkctl-darwin-amd64 linkctl-linux-arm64 linkctl-linux-amd64; do
  sha=$(awk -v file="$file" '$2 == file { print $1 }' <<< "$checksums")
  if [[ ! "$sha" =~ ^[0-9a-f]{64}$ ]]; then
    echo "error: no checksum of $file in $version" >&2
    exit 1
  fi
  updated=$(FILE=$file URL="$repo/releases/download/$version/$file" SHA=$sha perl -0pe '
    s{url "[^"]*/\Q$ENV{FILE}\E"(\s+)sha256 "[^"]*"}{url "$ENV{URL}"$1sha256 "$ENV{SHA}"} or die "error: no $ENV{FILE} in the formula\n"
  ' <<< "$updated")
done
printf '%s\n' "$updated" > "$formula"
echo "linkctl $version"
