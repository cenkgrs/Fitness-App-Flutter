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
flutter test tool/store_screenshots/header_test.dart
mkdir -p store/screenshots
rm -f store/screenshots/*.png
i=0
for name in home plan photo-meal live-workout meal-plan ai-coach consistency progress; do
  magick build/store_screenshots/panorama.png -crop "1320x2868+$((i * 1320))+0" +repage \
    -background white -alpha remove -alpha off "PNG24:store/screenshots/$((i + 1))-$name.png"
  i=$((i + 1))
done

# The required slot, "iPhone with Dynamic Island (medium display)", wants
# 1206x2622: the same shape to within a pixel. The 1320x2868 originals go in
# the large display slot.
mkdir -p store/screenshots/medium-1206x2622
for f in store/screenshots/*.png; do
  magick "$f" -resize '1206x2622!' "PNG24:store/screenshots/medium-1206x2622/$(basename "$f")"
done

mkdir -p store/header
magick build/store_screenshots/header.png -background white -alpha remove -alpha off PNG24:store/header/header-3840x1646.png
