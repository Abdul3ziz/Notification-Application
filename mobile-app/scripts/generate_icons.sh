#!/bin/bash

# App Icon Generation Script
# This script helps generate app icons for both Android and iOS

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
ASSETS_DIR="$PROJECT_DIR/assets/icons"

echo "==================================================="
echo "  Reminder App - Icon Generation"
echo "==================================================="
echo ""

# Check if source icon exists
if [ ! -f "$ASSETS_DIR/app_icon_1024.png" ]; then
    echo "ERROR: Source icon not found!"
    echo ""
    echo "Please create a 1024x1024 PNG icon at:"
    echo "  $ASSETS_DIR/app_icon_1024.png"
    echo ""
    echo "Icon Requirements:"
    echo "  - Size: 1024x1024 pixels"
    echo "  - Format: PNG (no transparency for iOS)"
    echo "  - Design: Clear, recognizable at small sizes"
    echo ""
    echo "You can convert the provided SVG to PNG using:"
    echo "  - Online: https://cloudconvert.com/svg-to-png"
    echo "  - Inkscape: inkscape -w 1024 -h 1024 app_icon.svg -o app_icon_1024.png"
    echo "  - ImageMagick: convert -background none app_icon.svg -resize 1024x1024 app_icon_1024.png"
    echo ""
    exit 1
fi

# Check for adaptive icon foreground
if [ ! -f "$ASSETS_DIR/app_icon_foreground.png" ]; then
    echo "WARNING: Adaptive icon foreground not found."
    echo "Creating copy of main icon for Android adaptive icons..."
    cp "$ASSETS_DIR/app_icon_1024.png" "$ASSETS_DIR/app_icon_foreground.png"
fi

echo "Found icon files. Generating app icons..."
echo ""

cd "$PROJECT_DIR"

# Run flutter_launcher_icons
echo "Running flutter_launcher_icons..."
flutter pub get
flutter pub run flutter_launcher_icons

echo ""
echo "==================================================="
echo "  Icon Generation Complete!"
echo "==================================================="
echo ""
echo "Icons have been generated for:"
echo "  - Android: android/app/src/main/res/mipmap-*"
echo "  - iOS: ios/Runner/Assets.xcassets/AppIcon.appiconset"
echo ""
echo "Next steps:"
echo "  1. Review generated icons in both platform folders"
echo "  2. Test on real devices to ensure icons look good"
echo "  3. Build your app: flutter build apk / flutter build ios"
echo ""
