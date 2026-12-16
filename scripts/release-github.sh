#!/bin/sh
# Build the APK and IPA and publish them as a GitHub release.
# Commit your code first. The script then bumps the version, scans for secrets,
# tests, builds, pushes the version commit and creates the release.
#
# Usage: scripts/release-github.sh [build|patch|minor|major|current] [--dry-run]
#   build        1.0.0+4 -> 1.0.0+5   (default)
#   patch        1.0.0+4 -> 1.0.1+5
#   minor        1.0.0+4 -> 1.1.0+5
#   major        1.0.0+4 -> 2.0.0+5
#   current      keep the version in pubspec.yaml
#   --dry-run    do everything except commit, push and release
#
# No keys are stored here. GitHub access comes from "gh auth login".
set -eu
cd "$(dirname "$0")/.."

fail() { echo "error: $1" >&2; exit 1; }

BUMP=build
DRY_RUN=
for arg in "$@"; do
  case "$arg" in
    build|patch|minor|major|current) BUMP=$arg ;;
    --dry-run) DRY_RUN=1 ;;
    *) fail "unknown argument: $arg" ;;
  esac
done

# --- check signing, git and GitHub ---
[ -f android/key.properties ] || fail "android/key.properties is missing, see scripts/README.md"
gh auth status >/dev/null 2>&1 || fail "not logged in to GitHub, run: gh auth login"
[ "$(git branch --show-current)" = main ] || fail "switch to the main branch first"
if [ -z "$DRY_RUN" ]; then
  [ -z "$(git status --porcelain)" ] || fail "commit or stash your changes first"
fi
git fetch --quiet --tags origin
git merge-base --is-ancestor origin/main HEAD || fail "main is behind origin/main, run: git pull"

# --- new version ---
CURRENT=$(sed -n 's/^version: *//p' pubspec.yaml)
echo "$CURRENT" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+\+[0-9]+$' || fail "unexpected version in pubspec.yaml: $CURRENT"
NAME=${CURRENT%%+*}
BUILD=${CURRENT##*+}
MAJOR=$(echo "$NAME" | cut -d. -f1)
MINOR=$(echo "$NAME" | cut -d. -f2)
PATCH=$(echo "$NAME" | cut -d. -f3)
case "$BUMP" in
  patch) PATCH=$((PATCH + 1)) ;;
  minor) MINOR=$((MINOR + 1)); PATCH=0 ;;
  major) MAJOR=$((MAJOR + 1)); MINOR=0; PATCH=0 ;;
esac
[ "$BUMP" = current ] || BUILD=$((BUILD + 1))
NAME="$MAJOR.$MINOR.$PATCH"
VERSION="$NAME+$BUILD"
TAG="v$VERSION"
if git rev-parse -q --verify "refs/tags/$TAG" >/dev/null; then fail "release $TAG already exists"; fi

# --- scan before anything is built or pushed ---
python3 scripts/scan-secrets.py || fail "remove the secrets above first. If one was pushed, replace it with a new key too"

# Put the old version back if a later step fails.
TMP=$(mktemp -d)
RESTORE=1
cp pubspec.yaml "$TMP/pubspec.yaml"
cleanup() {
  if [ -n "$RESTORE" ]; then cp "$TMP/pubspec.yaml" pubspec.yaml; fi
  rm -rf "$TMP"
}
trap cleanup EXIT
trap 'exit 1' INT TERM

echo "version: $CURRENT -> $VERSION"
sed -i '' "s/^version: .*/version: $VERSION/" pubspec.yaml

# --- test and build ---
flutter test
flutter build apk --release
# The IPA is unsigned.
flutter build ios --release --no-codesign

OUT=build/release/$VERSION
APK=$OUT/DayOneTimer-$NAME-$BUILD.apk
IPA=$OUT/DayOneTimer-$NAME-$BUILD-unsigned.ipa
rm -rf "$OUT"
mkdir -p "$OUT" "$TMP/Payload"
cp build/app/outputs/flutter-apk/app-release.apk "$APK"
ditto build/ios/iphoneos/Runner.app "$TMP/Payload/Runner.app"
(cd "$TMP" && zip -qry app.ipa Payload)
mv "$TMP/app.ipa" "$IPA"

# --- scan the apps that will be uploaded ---
python3 scripts/scan-secrets.py "$APK" "$IPA" || fail "a built app contains a secret"

cat > "$TMP/notes.md" <<NOTES
- **App version:** $NAME
- **Build version:** $BUILD
- **Date and time:** $(LC_ALL=C date '+%d %b %Y, %H:%M (UTC%z)')

**Downloads**
- **Android (.apk):** Android 7.0 or later
- **iOS (.ipa):** iOS 15.0 or later. Unsigned, so it must be signed before it can be installed.
NOTES

if [ -n "$DRY_RUN" ]; then
  cat "$TMP/notes.md"
  echo "dry run: nothing was pushed. Files are in $OUT"
  exit 0
fi

# --- publish ---
if [ "$BUMP" != current ]; then
  git commit --quiet -m "chore: release $NAME ($BUILD)" -- pubspec.yaml
fi
RESTORE=
git push origin main
gh release create "$TAG" "$APK" "$IPA" --target "$(git rev-parse HEAD)" \
  --title "DayOneTimer $NAME ($BUILD)" --notes-file "$TMP/notes.md" ||
  fail "the code was pushed but the release failed. Try again with: scripts/release-github.sh current"
