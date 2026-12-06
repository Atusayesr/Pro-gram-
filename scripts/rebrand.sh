#!/usr/bin/env bash
# Rebrands a checkout of termux-app as Pro-gram 1.0.0.
# Usage: bash scripts/rebrand.sh path/to/termux-app
#
# Only the display name, version and minimum Android version change.
# The internal app ID stays "com.termux" on purpose: the Linux packages
# are built for that install path and break if it changes.
set -euo pipefail

SRC="${1:?Give the path to the termux-app folder}"
NAME="Pro-gram"
VERSION="1.0.0"

cd "$SRC"
fail() { echo "REBRAND FAILED: $1" >&2; exit 1; }

# 1. App name shown on the phone
found=0
while IFS= read -r f; do
  if grep -q 'name="application_name"' "$f"; then
    sed -i -E "s|(<string name=\"application_name\"[^>]*>)[^<]*(</string>)|\1${NAME}\2|" "$f"
    echo "name set in $f"
    found=1
  fi
done < <(find . -name strings.xml -path '*res/values*' -not -path './build/*')
[ "$found" = 1 ] || fail "could not find application_name in any strings.xml"

# 2. Version name
gradle=app/build.gradle
[ -f "$gradle" ] || fail "app/build.gradle not found"
if grep -Eq 'versionName *=? *"' "$gradle"; then
  sed -i -E "s|versionName *=? *\"[^\"]*\"|versionName \"${VERSION}\"|" "$gradle"
  echo "versionName set to ${VERSION}"
else
  fail "versionName line not found in app/build.gradle (the Termux build files changed; see README)"
fi

# 3. Android 9 (API 28) as the minimum version
if grep -Eq '^minSdkVersion *=' gradle.properties; then
  sed -i -E 's|^minSdkVersion *=.*|minSdkVersion=28|' gradle.properties
  echo "minSdkVersion set to 28 (Android 9)"
else
  fail "minSdkVersion not found in gradle.properties"
fi

echo "Rebrand done:"
grep -n 'versionName' "$gradle" || true
grep -n 'minSdkVersion\|targetSdkVersion' gradle.properties || true
