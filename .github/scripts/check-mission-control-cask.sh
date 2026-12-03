#!/usr/bin/env bash
# Checks every download in Casks/langsmith-mission-control.rb against the checksums file published with that release.
#
# `brew fetch` only downloads the archive for the machine it runs on (the macOS runners here are all Apple Silicon), so a wrong
# sha256 or URL for the Intel or Linux archives would pass it. This reads the cask's four url/sha256 pairs and compares each with
# the release's own kubectl-langsmith_<version>_checksums.txt, so a bad pair for any platform fails.
#
# Usage: check-mission-control-cask.sh [path to the cask]   (a checksums file path in $CHECKSUMS overrides the download, for tests)
set -euo pipefail

cask="${1:-Casks/langsmith-mission-control.rb}"
version="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")"
[[ -n "$version" ]] || { echo "could not read the version from $cask" >&2; exit 1; }

if [[ -n "${CHECKSUMS:-}" ]]; then
  sums="$(cat "$CHECKSUMS")"
else
  sums="$(curl -fsSL "https://github.com/langchain-ai/homebrew-tap/releases/download/v${version}/kubectl-langsmith_${version}_checksums.txt")"
fi

checked=0
sha=""
while IFS= read -r line; do
  if [[ "$line" =~ sha256\ \"([0-9a-f]{64})\" ]]; then
    sha="${BASH_REMATCH[1]}"
  elif [[ "$line" =~ url\ \".*/([^/\"]+)\" ]]; then
    archive="${BASH_REMATCH[1]}"
    expected="$(awk -v a="$archive" '$2 == a { print $1 }' <<<"$sums")"
    [[ -n "$expected" ]] || { echo "FAIL: $archive is not in the release's checksums file" >&2; exit 1; }
    [[ -n "$sha" ]] || { echo "FAIL: no sha256 before the url for $archive" >&2; exit 1; }
    [[ "$expected" == "$sha" ]] || { echo "FAIL: $archive sha256 is $sha in the cask but $expected in the release" >&2; exit 1; }
    echo "ok   $archive"
    checked=$((checked + 1))
    sha=""
  fi
done <"$cask"

[[ "$checked" -eq 4 ]] || { echo "FAIL: expected 4 downloads in the cask (macOS and Linux, arm64 and amd64), found $checked" >&2; exit 1; }
echo "All 4 downloads match the release's checksums."
