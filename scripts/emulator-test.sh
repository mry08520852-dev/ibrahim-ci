#!/usr/bin/env bash
# Installs each test build on the running emulator, launches it, and saves a
# screenshot plus the package facts so a run can be reviewed without a device.
set -u
mkdir -p out
adb wait-for-device
adb shell getprop ro.build.version.release > out/android-release.txt
adb shell wm size > out/wm-size.txt

echo "== installing and launching" | tee out/log.txt
for apk in apks/*.apk; do
  name="$(basename "$apk" .apk)"
  echo "--- $apk" | tee -a out/log.txt
  adb install -r -t "$apk" 2>&1 | tee -a out/log.txt
  adb shell dumpsys package com.ibrahim.nasekh \
    | grep -E 'versionCode|versionName' | head -2 | tee "out/$name-version.txt"
  adb shell am force-stop com.ibrahim.nasekh
  adb shell am start -W -n com.ibrahim.nasekh/.MainActivity 2>&1 | tee "out/$name-launch.txt"
  sleep 4
  adb exec-out screencap -p > "out/$name.png"
done

adb shell pm list packages | grep -i 'com.ibrahim' | tee out/packages.txt
adb logcat -d -t 300 > out/logcat.txt 2>&1 || true
ls -la out/ | tee -a out/log.txt
