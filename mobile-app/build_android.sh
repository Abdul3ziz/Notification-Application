#!/bin/bash

# Build script for Android App Bundle
# This creates a release build ready for Google Play Store

set -e

echo "🚀 Building Android App Bundle for production..."
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if keystore is configured
if [ ! -f "android/key.properties" ]; then
    echo -e "${RED}❌ Error: android/key.properties not found!${NC}"
    echo ""
    echo "Please create android/key.properties with your keystore information:"
    echo "  cp android/key.properties.example android/key.properties"
    echo "  # Then edit android/key.properties with your keystore details"
    echo ""
    echo "If you don't have a keystore yet, create one with:"
    echo "  keytool -genkey -v -keystore ~/reminder-app-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias reminder-app"
    exit 1
fi

# Check if google-services.json exists
if [ ! -f "android/app/google-services.json" ]; then
    echo -e "${YELLOW}⚠️  Warning: android/app/google-services.json not found${NC}"
    echo "Firebase features may not work properly."
    echo "Download it from Firebase Console → Project Settings → Your Android app"
    echo ""
fi

echo "📦 Cleaning previous builds..."
flutter clean

echo "📥 Getting dependencies..."
flutter pub get

echo "🔨 Building App Bundle (AAB)..."
flutter build appbundle --release

if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}✅ Build successful!${NC}"
    echo ""
    echo "📍 App Bundle location:"
    echo "   build/app/outputs/bundle/release/app-release.aab"
    echo ""
    echo "📤 Next steps:"
    echo "   1. Go to https://play.google.com/console"
    echo "   2. Select your app"
    echo "   3. Production → Create new release"
    echo "   4. Upload build/app/outputs/bundle/release/app-release.aab"
    echo ""
else
    echo -e "${RED}❌ Build failed!${NC}"
    exit 1
fi
