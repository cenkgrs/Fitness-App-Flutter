#!/bin/sh
# Generates the App Store screenshots (1320x2868, 6.9" iPhone) into
# store/screenshots from the real app screens with mock data.
# Needs ImageMagick. The app greets by the clock, so run it as morning.
set -e
cd "$(dirname "$0")/../.."
h=$(date -u +%H); h=${h#0}
d=$((h - 9)); [ "$d" -gt 12 ] && d=12
export TZ="Etc/GMT$([ "$d" -ge 0 ] && echo "+$d" || echo "$d")"
export FLUTTER_ROOT="${FLUTTER_ROOT:-$(dirname "$(dirname "$(readlink -f "$(command -v flutter)")")")}"
flutter test tool/store_screenshots/screens_test.dart
flutter test tool/store_screenshots/panorama_test.dart
mkdir -p store/screenshots
rm -f store/screenshots/*.png
i=0
for name in home plan photo-meal live-workout meal-plan ai-coach consistency progress; do
  magick build/store_screenshots/panorama.png -crop "1320x2868+$((i * 1320))+0" +repage \
    -background white -alpha remove -alpha off "PNG24:store/screenshots/$((i + 1))-$name.png"
  i=$((i + 1))
done
