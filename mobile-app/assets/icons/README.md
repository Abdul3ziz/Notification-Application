# App Icons

This directory contains the app icon source files.

## Required Files

Before building for production, you need to create:

1. **app_icon_1024.png** - Main app icon (1024x1024 pixels)
2. **app_icon_foreground.png** - Android adaptive icon foreground (1024x1024 pixels, optional)

## Icon Design Guidelines

### General
- Size: 1024x1024 pixels
- Format: PNG
- No transparency for iOS (Apple requirement)
- Clear and recognizable at small sizes (29x29 to 1024x1024)
- Use simple shapes and bold colors

### Android Adaptive Icons
- Foreground should have padding (safe zone is inner 66%)
- Background color is defined in pubspec.yaml (#4A90D9)
- Icon can be masked to different shapes by device

### iOS App Store
- No rounded corners (iOS adds them automatically)
- No transparency or alpha channel
- Solid background required

## Generating Icons

### From the provided SVG

Convert `app_icon.svg` to PNG using one of these methods:

**Online Tools:**
```
https://cloudconvert.com/svg-to-png
https://svgtopng.com/
```

**Inkscape (command line):**
```bash
inkscape -w 1024 -h 1024 app_icon.svg -o app_icon_1024.png
```

**ImageMagick:**
```bash
convert -background "#4A90D9" app_icon.svg -resize 1024x1024 app_icon_1024.png
```

### Generating Platform Icons

After creating `app_icon_1024.png`, run:

```bash
cd mobile-app
flutter pub get
flutter pub run flutter_launcher_icons
```

Or use the helper script:
```bash
./scripts/generate_icons.sh
```

## Design Resources

- [Apple Human Interface Guidelines - App Icons](https://developer.apple.com/design/human-interface-guidelines/app-icons)
- [Android Adaptive Icons](https://developer.android.com/develop/ui/views/launch/icon_design_adaptive)
- [Material Design Icons](https://m3.material.io/styles/icons)
