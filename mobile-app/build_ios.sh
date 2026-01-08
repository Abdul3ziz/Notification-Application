#!/bin/bash

# Build script for iOS App
# This prepares the app for archiving in Xcode

set -e

echo "🚀 Preparing iOS App for App Store..."
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo -e "${RED}❌ Error: iOS builds require macOS${NC}"
    exit 1
fi

# Check if Xcode is installed
if ! command -v xcodebuild &> /dev/null; then
    echo -e "${RED}❌ Error: Xcode not found${NC}"
    echo "Please install Xcode from the App Store"
    exit 1
fi

# Check if GoogleService-Info.plist exists
if [ ! -f "ios/Runner/GoogleService-Info.plist" ]; then
    echo -e "${YELLOW}⚠️  Warning: ios/Runner/GoogleService-Info.plist not found${NC}"
    echo "Firebase features may not work properly."
    echo "Download it from Firebase Console → Project Settings → Your iOS app"
    echo ""
fi

echo "📦 Cleaning previous builds..."
flutter clean

echo "📥 Getting dependencies..."
flutter pub get

echo "🔨 Building for iOS..."
flutter build ios --release --no-codesign

if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}✅ Build successful!${NC}"
    echo ""
    echo "📍 Next steps:"
    echo "   1. Open Xcode:"
    echo "      open ios/Runner.xcworkspace"
    echo ""
    echo "   2. In Xcode:"
    echo "      - Select 'Any iOS Device' as target"
    echo "      - Product → Archive"
    echo "      - Wait for archive to complete"
    echo "      - Click 'Distribute App'"
    echo "      - Choose 'App Store Connect'"
    echo "      - Follow the upload wizard"
    echo ""
    echo "   3. Go to App Store Connect:"
    echo "      https://appstoreconnect.apple.com"
    echo "      - Select your app"
    echo "      - Wait for processing (~5-10 minutes)"
    echo "      - Select the build in your app version"
    echo "      - Submit for review"
    echo ""
else
    echo -e "${RED}❌ Build failed!${NC}"
    exit 1
fi
