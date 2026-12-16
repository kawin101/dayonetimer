# How to release DayOneTimer on GitHub

One script builds the Android (`.apk`) and iOS (`.ipa`) files and puts them on the [GitHub Releases page](https://github.com/kawin101/dayonetimer/releases).

## Before your first release (do this once)

You need a Mac with Flutter 3.35.x, Xcode, the Android SDK and the GitHub CLI (`gh`).

1. Install the GitHub CLI:

   ```bash
   brew install gh
   ```

2. Log in to GitHub with an account that can push to this repository:

   ```bash
   gh auth login
   ```

3. Set up the Android signing key. Ask the project owner for these two files, and never commit them:

   - the keystore file, `dayonetimer-release.jks`
   - `android/key.properties`, which looks like this:

     ```properties
     storeFile=/full/path/to/dayonetimer-release.jks
     storePassword=<password>
     keyAlias=dayonetimer
     keyPassword=<password>
     ```

   Keep a backup of both. Every update must be signed with the same key. If the key is lost, users have to uninstall the app before they can install a new version.

## Release a new version

1. Open a terminal in the project folder (the one with `pubspec.yaml`), not in `scripts`.

2. Switch to the main branch and get the latest code:

   ```bash
   git switch main
   git pull
   ```

3. Commit your changes. Check the file list before you commit:

   ```bash
   git status
   git add <files>
   git commit -m "feat: describe your change"
   ```

   Do not change the version in `pubspec.yaml`. The script does it for you.

4. Optional: do a practice run. It tests and builds everything, but does not push or release anything:

   ```bash
   scripts/release-github.sh --dry-run
   ```

5. Run the release. Choose one command:

   | Command | Example | Use it for |
   |---|---|---|
   | `scripts/release-github.sh` | 1.0.0+4 → 1.0.0+5 | New build only |
   | `scripts/release-github.sh patch` | 1.0.0+4 → 1.0.1+5 | Bug fixes |
   | `scripts/release-github.sh minor` | 1.0.0+4 → 1.1.0+5 | New features |
   | `scripts/release-github.sh major` | 1.0.0+4 → 2.0.0+5 | Very big changes |

   In `1.0.0+4`, the app version is 1.0.0 and the build version is 4.

6. Wait for it to finish. This can take several minutes. The script will:

   - scan the code and git history for keys and passwords
   - change the version
   - run the tests
   - build the `.apk` and `.ipa` files, and scan them too
   - push your code to GitHub
   - create the release

7. Open the release link shown at the end. Check that the version is correct and that both files are there.

## Install the app

- **Android:** download the `.apk` file on the phone and open it. Needs Android 7.0 or later.
- **iPhone:** the `.ipa` file is unsigned, so it cannot be installed yet. It must first be signed with an Apple Developer account. Needs iOS 15.0 or later.

## Keep keys and passwords safe

- Never write API keys, tokens or passwords in the code.
- Keep them in a `.env` file. Git ignores `.env` files in this project.
- The scan runs only when you use the release script. If you push by hand, run it yourself first:

  ```bash
  scripts/scan-secrets.py
  ```

- The scan finds common types of keys, but it can miss some. Always check your changes yourself too.
- If a key was pushed to GitHub, cancel it and create a new one right away. Deleting it from the code is not enough, because it stays in the git history.

## If something goes wrong

| Message | What to do |
|---|---|
| `not logged in to GitHub` | Run `gh auth login`. |
| `android/key.properties is missing` | Set up the Android signing key (see "Before your first release"). |
| `switch to the main branch first` | Run `git switch main`. |
| `commit or stash your changes first` | Run `git status`, commit your files, then try again. |
| `main is behind origin/main` | Run `git pull`. |
| `release ... already exists` | That version is already on GitHub. Run the script without `current` to make a new version. |
| `Possible secrets found` | Open the file and line shown, and remove the key. If it is not a real key, add the comment `secret-scan:allow` on the same line. |
| `the code was pushed but the release failed` | Check your internet connection, then run `scripts/release-github.sh current`. |
| A test or build fails | Nothing was pushed, and the old version number is put back. Fix the error, commit the fix, and run the script again. |
