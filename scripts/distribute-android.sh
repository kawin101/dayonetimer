#!/bin/sh
# Bump the build number, build a release APK and upload it to Firebase App Distribution.
# Usage: scripts/distribute-android.sh [patch|minor|major]
#   no argument  0.1.0+2 -> 0.1.0+3   (build number only)
#   patch        0.1.0+2 -> 0.1.1+3
#   minor        0.1.0+2 -> 0.2.0+3
#   major        0.1.0+2 -> 1.0.0+3
# Testers: set TESTERS=a@x.com,b@y.com in .env (see .env.example) or in the environment
# Optional env: NOTES="what changed"
set -e
cd "$(dirname "$0")/.."

FIREBASE_APP_ID=${FIREBASE_APP_ID:-1:549097906677:android:d0f51653a3f8636a8cc0bc}
if [ -z "$TESTERS" ] && [ -f .env ]; then TESTERS=$(sed -n 's/^TESTERS=//p' .env); fi
[ -n "$TESTERS" ] || { echo "error: set TESTERS in .env, see .env.example" >&2; exit 1; }
[ -f android/key.properties ] || { echo "error: android/key.properties is missing, see scripts/README.md" >&2; exit 1; }

# --- bump version in pubspec.yaml ---
CURRENT=$(sed -n 's/^version: *//p' pubspec.yaml)
NAME=${CURRENT%%+*}
BUILD=1
case "$CURRENT" in *+*) BUILD=${CURRENT##*+} ;; esac
MAJOR=$(echo "$NAME" | cut -d. -f1)
MINOR=$(echo "$NAME" | cut -d. -f2)
PATCH=$(echo "$NAME" | cut -d. -f3)
case "$1" in
  "") ;;
  patch) PATCH=$((PATCH + 1)) ;;
  minor) MINOR=$((MINOR + 1)); PATCH=0 ;;
  major) MAJOR=$((MAJOR + 1)); MINOR=0; PATCH=0 ;;
  *) echo "unknown argument: $1 (use patch, minor or major)" >&2; exit 1 ;;
esac
NEW="$MAJOR.$MINOR.$PATCH+$((BUILD + 1))"
sed -i '' "s/^version: .*/version: $NEW/" pubspec.yaml
echo "version: $CURRENT -> $NEW"

# --- build ---
flutter build apk --release

# --- upload ---
firebase appdistribution:distribute build/app/outputs/flutter-apk/app-release.apk \
  --app "$FIREBASE_APP_ID" \
  --testers "$TESTERS" \
  --release-notes "${NOTES:-$NEW · $(git log -1 --pretty=%s 2>/dev/null)}"
