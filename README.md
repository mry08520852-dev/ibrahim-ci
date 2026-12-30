# ibrahim-ci

Public CI sandbox for testing Ibrahim's Android builds on a real emulator runner.
Nothing here is secret: no keystores, no tokens, no product source. The only binaries are
two throwaway test builds of the ناسخ (app cloner) helper.

## What runs

`.github/workflows/android-emulator.yml` boots an x86_64 Android 13 (API 33) emulator with KVM
on a GitHub-hosted runner, then runs `scripts/emulator-test.sh`.

The script, for every APK in `apks/`:

1. prints the emulator's Android version and screen size
2. installs the APK
3. dumps the installed versionCode / versionName
4. force-stops, launches `com.ibrahim.nasekh/.MainActivity`, waits, and screenshots it

It then lists the `com.ibrahim.*` packages and keeps a short logcat.
Everything lands in the `emulator-output` artifact.

## Builds under test

| file | package | label | versionCode |
|---|---|---|---|
| `apks/nasekh-c1.apk` | com.ibrahim.nasekh | ناسخ تجريبي ١ | 2 |
| `apks/nasekh-c2.apk` | com.ibrahim.nasekh | ناسخ تجريبي ٢ | 2 |

Both are the same app built twice with different labels: the point is to prove the build
pipeline produces an installable, launchable APK, and that the second build replaces the first
cleanly. Checksums are in `apks/SHA256SUMS`.

## Run it

Actions tab -> android-emulator -> Run workflow. A run takes roughly 8-12 minutes.
