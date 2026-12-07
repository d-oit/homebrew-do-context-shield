#!/usr/bin/env bash
# Generate the tap formula for the latest public stable upstream release.
set -euo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf -- "$TEMP_DIR"' EXIT

RELEASE_JSON="$TEMP_DIR/release.json"
CHECKSUMS="$TEMP_DIR/SHA256SUMS"
GENERATED_FORMULA="$TEMP_DIR/do-context-shield.rb"

curl --fail --silent --show-error --location --retry 3 --retry-delay 2 \
    --header 'Accept: application/vnd.github+json' \
    --header 'X-GitHub-Api-Version: 2022-11-28' \
    'https://api.github.com/repos/d-oit/do-context-shield/releases/latest' \
    --output "$RELEASE_JSON"

TAG_NAME="$(jq --exit-status --raw-output '.tag_name | select(test("^v[0-9]+\\.[0-9]+\\.[0-9]+$"))' "$RELEASE_JSON")"
curl --fail --silent --show-error --location --retry 3 --retry-delay 2 \
    "https://github.com/d-oit/do-context-shield/releases/download/${TAG_NAME}/SHA256SUMS" \
    --output "$CHECKSUMS"

bash scripts/generate-homebrew-formula.sh "$TAG_NAME" "$CHECKSUMS" "$GENERATED_FORMULA"

if cmp --silent "$GENERATED_FORMULA" Formula/do-context-shield.rb; then
    printf 'Homebrew formula already matches upstream release %s.\n' "$TAG_NAME"
    exit 0
fi

install -m 0644 "$GENERATED_FORMULA" Formula/do-context-shield.rb
printf 'Generated Homebrew formula for upstream release %s.\n' "$TAG_NAME"
