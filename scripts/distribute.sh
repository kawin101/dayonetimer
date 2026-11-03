#!/usr/bin/env bash
#
# Build DayOneTimer and upload it to Firebase App Distribution.
#
# Usage:
#   scripts/distribute.sh [android|ios|all] [-n "release notes"] [--skip-tests]
#
# Defaults: android, notes from version + git commit, tests run first.
# Override testers/groups/app IDs with environment variables, e.g.
#   TESTERS="a@x.com,b@y.com" TESTER_GROUPS="qa" scripts/distribute.sh
#
# Requires: flutter (fvm is used when available), firebase CLI logged in
# (`firebase login`). iOS also needs IOS_APP_ID and Ad Hoc signing set up in
# Xcode (Apple team + provisioning profile with testers' device UDIDs).

set -euo pipefail

# ---------------------------------------------------------------- config
FIREBASE_PROJECT="${FIREBASE_PROJECT:-dayonetimer}"
ANDROID_APP_ID="${ANDROID_APP_ID:-1:549097906677:android:d0f51653a3f8636a8cc0bc}"
IOS_APP_ID="${IOS_APP_ID:-}" # register the iOS app in Firebase, then set this
TESTERS="${TESTERS:-dayonekalofficial@gmail.com}"
# Not "GROUPS": bash predefines that as the current user's Unix group IDs.
TESTER_GROUPS="${TESTER_GROUPS:-}"

# ----------------------------------------------------------------- args
PLATFORM="android"
NOTES=""
SKIP_TESTS=false
while [[ $# -gt 0 ]]; do
  case "$1" in
    android | ios | all) PLATFORM="$1" ;;
    -n | --notes) NOTES="$2"; shift ;;
    --skip-tests) SKIP_TESTS=true ;;
    -h | --help) sed -n '2,15p' "$0"; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; exit 2 ;;
  esac
  shift
done

# ---------------------------------------------------------------- helpers
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

step() { printf '\n\033[1;32m==> %s\033[0m\n' "$*"; }
fail() { printf '\033[1;31mError: %s\033[0m\n' "$*" >&2; exit 1; }

if command -v fvm >/dev/null 2>&1 && [[ -f .fvmrc || -d .fvm ]]; then
  FLUTTER=(fvm flutter)
else
  FLUTTER=(flutter)
fi

command -v firebase >/dev/null 2>&1 || fail "firebase CLI not found (npm i -g firebase-tools)"
firebase projects:list >/dev/null 2>&1 || fail "not logged in to Firebase (run: firebase login)"

# Version comes from pubspec.yaml (`version: 1.0.0+3` -> name 1.0.0, build 3).
# The build number is the release number testers see (1, 2, 3, ...); after a
# successful upload it is bumped in pubspec.yaml for the next release.
VERSION_NAME="$(grep -E '^version:' pubspec.yaml | sed -E 's/version: *([^+]+).*/\1/')"
PUBSPEC_BUILD="$(grep -E '^version:' pubspec.yaml | sed -E 's/.*\+([0-9]+).*/\1/')"
[[ "$PUBSPEC_BUILD" =~ ^[0-9]+$ ]] || fail "pubspec.yaml version needs a build number, e.g. 1.0.0+1"
BUILD_NUMBER="${BUILD_NUMBER:-$PUBSPEC_BUILD}"

if [[ -z "$NOTES" ]]; then
  COMMIT="$(git rev-parse --short HEAD 2>/dev/null || echo unknown)"
  DIRTY="$(git status --porcelain 2>/dev/null | head -1)"
  NOTES="v${VERSION_NAME} (${BUILD_NUMBER}) · ${COMMIT}${DIRTY:+ +local changes}"
fi

distribute() { # $1=file $2=app id
  local args=(appdistribution:distribute "$1"
    --app "$2"
    --project "$FIREBASE_PROJECT"
    --release-notes "$NOTES")
  [[ -n "$TESTERS" ]] && args+=(--testers "$TESTERS")
  [[ -n "$TESTER_GROUPS" ]] && args+=(--groups "$TESTER_GROUPS")
  firebase "${args[@]}"
}

# ------------------------------------------------------------------ build
step "Preparing (pub get, codegen, l10n)"
"${FLUTTER[@]}" pub get
dart run build_runner build --delete-conflicting-outputs
"${FLUTTER[@]}" gen-l10n

if [[ "$SKIP_TESTS" == false ]]; then
  step "Running tests"
  "${FLUTTER[@]}" test
fi

if [[ "$PLATFORM" == android || "$PLATFORM" == all ]]; then
  step "Building Android APK ${VERSION_NAME} (${BUILD_NUMBER})"
  "${FLUTTER[@]}" build apk --release \
    --build-name "$VERSION_NAME" --build-number "$BUILD_NUMBER"
  APK="build/app/outputs/flutter-apk/app-release.apk"
  [[ -f "$APK" ]] || fail "APK not found at $APK"

  step "Uploading Android to Firebase App Distribution"
  distribute "$APK" "$ANDROID_APP_ID"
fi

if [[ "$PLATFORM" == ios || "$PLATFORM" == all ]]; then
  [[ -n "$IOS_APP_ID" ]] || fail "IOS_APP_ID is not set (register the iOS app in Firebase first)"
  step "Building iOS IPA (Ad Hoc) ${VERSION_NAME} (${BUILD_NUMBER})"
  "${FLUTTER[@]}" build ipa --release --export-method ad-hoc \
    --build-name "$VERSION_NAME" --build-number "$BUILD_NUMBER"
  IPA="$(ls build/ios/ipa/*.ipa 2>/dev/null | head -1)"
  [[ -n "$IPA" ]] || fail "IPA not found in build/ios/ipa"

  step "Uploading iOS to Firebase App Distribution"
  distribute "$IPA" "$IOS_APP_ID"
fi

# Uploaded: next release gets the next number. Commit pubspec.yaml so the
# counter is shared with anyone else who distributes.
NEXT_BUILD=$((BUILD_NUMBER + 1))
perl -pi -e "s/^version: *[^+\s]+\+\d+/version: ${VERSION_NAME}+${NEXT_BUILD}/" pubspec.yaml

step "Done: ${NOTES}"
echo "Next release will be ${VERSION_NAME} (${NEXT_BUILD}) — pubspec.yaml updated."
