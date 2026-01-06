# Mobile App Guide

Complete guide for the Flutter mobile application.

## Features Overview

### User Features
- **Authentication**
  - Email/Password registration and login
  - Google Sign-In
  - Apple Sign-In (iOS)
  - Twitter Sign-In

- **Reminders**
  - Create, edit, delete reminders
  - Rich notifications (text, images, links, sound)
  - Recurring reminders (daily, weekly, monthly, custom)
  - Multiple reminders per day
  - Categorized organization

- **Categories**
  - Pre-defined categories (Work, Personal, Health)
  - Create custom categories
  - Color coding and icons

- **Offline Support**
  - Local storage with Hive
  - Background sync
  - Works without internet

- **Multilingual**
  - English
  - Arabic (RTL support)

- **Broadcasts**
  - Receive admin notifications
  - Rich media support
  - Mark as read

## Architecture

```
┌─────────────────────────────────────┐
│            UI Layer                  │
│  (Screens, Widgets, Themes)          │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│       State Management               │
│  (Providers - Auth, Reminder, etc)   │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│        Services Layer                │
│  (API, Notifications, Storage)       │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│      Data Persistence                │
│   (Hive, SQLite, SharedPrefs)        │
└──────────────────────────────────────┘
```

## Project Structure

```
mobile-app/
├── lib/
│   ├── config/          # App configuration
│   │   ├── app_config.dart
│   │   ├── routes.dart
│   │   └── theme.dart
│   ├── models/          # Data models
│   │   ├── user_model.dart
│   │   ├── reminder_model.dart
│   │   ├── category_model.dart
│   │   └── broadcast_model.dart
│   ├── providers/       # State management
│   │   ├── auth_provider.dart
│   │   ├── reminder_provider.dart
│   │   ├── category_provider.dart
│   │   └── locale_provider.dart
│   ├── screens/         # UI screens
│   │   ├── auth/
│   │   ├── home/
│   │   ├── reminder/
│   │   ├── category/
│   │   ├── broadcast/
│   │   └── settings/
│   ├── services/        # Business logic
│   │   ├── api_service.dart
│   │   ├── notification_service.dart
│   │   ├── storage_service.dart
│   │   └── background_service.dart
│   ├── utils/           # Utilities
│   │   └── exceptions.dart
│   ├── l10n/            # Localization
│   │   └── app_localizations.dart
│   └── main.dart        # Entry point
├── assets/
│   ├── images/
│   ├── icons/
│   ├── fonts/
│   └── lang/            # Translation files
│       ├── en.json
│       └── ar.json
└── pubspec.yaml         # Dependencies
```

## Key Components

### Notification Service

Handles local notifications and FCM:

```dart
// Schedule a reminder
await NotificationService.instance.scheduleReminder(reminder);

// Cancel a reminder
await NotificationService.instance.cancelReminder(notificationId);

// Request permissions
await NotificationService.instance.requestPermissions();
```

### API Service

Handles all HTTP requests with retry logic:

```dart
// Get reminders
final reminders = await ApiService.instance.getReminders();

// Create reminder
await ApiService.instance.createReminder(reminderData);

// Upload file
final imageUrl = await ApiService.instance.uploadFile(file);
```

### Storage Service

Local data persistence:

```dart
// Save reminder
await StorageService.instance.saveReminder(reminder);

// Get all reminders
final reminders = await StorageService.instance.getAllReminders();

// Clear cache
await StorageService.instance.clearAll();
```

## State Management

Using Provider pattern:

```dart
// Access auth state
final authProvider = Provider.of<AuthProvider>(context);

// Login
await authProvider.loginWithEmail(email, password);

// Create reminder
final reminderProvider = Provider.of<ReminderProvider>(context);
await reminderProvider.createReminder(reminder);
```

## Notifications

### Local Notifications

Used for user-created reminders. Works offline.

**Features:**
- Scheduled at specific times
- Recurring support
- Rich media (images, custom sounds)
- Deep linking

**Implementation:**
```dart
// One-time notification
await _localNotifications.zonedSchedule(
  id,
  title,
  body,
  scheduledDate,
  notificationDetails,
  androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
);

// Recurring daily notification
await _localNotifications.zonedSchedule(
  id,
  title,
  body,
  scheduledDate,
  notificationDetails,
  matchDateTimeComponents: DateTimeComponents.time,
);
```

### Push Notifications (FCM)

Used for admin broadcasts. Requires internet.

**Features:**
- Real-time delivery
- Rich media
- Analytics
- Background handling

**Implementation:**
```dart
// Handle foreground messages
FirebaseMessaging.onMessage.listen((message) {
  // Show notification
});

// Handle background messages
FirebaseMessaging.onBackgroundMessage(_backgroundHandler);

// Handle notification tap
FirebaseMessaging.onMessageOpenedApp.listen((message) {
  // Navigate to specific screen
});
```

## Offline Support

### Strategy

1. **Read-first from local storage**
   - Immediate UI updates
   - No loading spinners

2. **Background sync**
   - Periodic sync every 15 minutes
   - On app resume
   - On connectivity restore

3. **Conflict resolution**
   - Server data takes precedence
   - Local changes queued for upload

### Implementation

```dart
// Load reminders (offline-first)
Future<void> loadReminders({bool forceRefresh = false}) async {
  if (forceRefresh) {
    // Fetch from API
    final data = await _apiService.getReminders();
    await _storage.saveReminders(data);
  } else {
    // Load from local storage first
    _reminders = await _storage.getAllReminders();

    // Sync in background
    _syncReminders();
  }
}
```

## Localization

### Adding Translations

1. Add to `assets/lang/en.json`:
```json
{
  "new_key": "English text"
}
```

2. Add to `assets/lang/ar.json`:
```json
{
  "new_key": "Arabic text نص عربي"
}
```

3. Use in code:
```dart
final l10n = AppLocalizations.of(context)!;
Text(l10n.translate('new_key'));
```

### Switching Language

```dart
final localeProvider = Provider.of<LocaleProvider>(context);
await localeProvider.setLocale(Locale('ar', 'SA'));
```

## Deep Linking

### Setup

**Android** (`android/app/src/main/AndroidManifest.xml`):
```xml
<intent-filter>
  <action android:name="android.intent.action.VIEW" />
  <category android:name="android.intent.category.DEFAULT" />
  <category android:name="android.intent.category.BROWSABLE" />
  <data
    android:scheme="reminderapp"
    android:host="reminder" />
</intent-filter>
```

**iOS** (`ios/Runner/Info.plist`):
```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>reminderapp</string>
    </array>
  </dict>
</array>
```

### Usage

Open reminder from notification:
```
reminderapp://reminder/uuid-here
```

## Performance Optimization

### Image Caching

```dart
CachedNetworkImage(
  imageUrl: reminder.imageUrl,
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
  cacheManager: CacheManager(
    Config('customCacheKey', stalePeriod: Duration(days: 7)),
  ),
)
```

### Lazy Loading

```dart
ListView.builder(
  itemCount: reminders.length,
  itemBuilder: (context, index) {
    return ReminderCard(reminder: reminders[index]);
  },
)
```

### Background Tasks

```dart
// Register background task
Workmanager().registerPeriodicTask(
  'sync_task',
  'sync_task',
  frequency: Duration(minutes: 15),
);
```

## Testing

### Unit Tests

```bash
flutter test
```

### Widget Tests

```bash
flutter test test/widget_test.dart
```

### Integration Tests

```bash
flutter test integration_test
```

## Build and Release

### Android

```bash
# Debug build
flutter build apk --debug

# Release build
flutter build appbundle --release

# Install on device
flutter install
```

### iOS

```bash
# Debug build
flutter build ios --debug

# Release build
flutter build ios --release

# Or use Xcode
open ios/Runner.xcworkspace
```

## Troubleshooting

### Common Issues

**Notifications not appearing:**
- Check permissions: `Settings > Apps > Reminder App > Notifications`
- Verify notification service is initialized
- Check notification channel settings (Android)

**Firebase connection issues:**
- Verify `google-services.json` / `GoogleService-Info.plist`
- Check Firebase console for errors
- Rebuild app after adding Firebase files

**Offline sync not working:**
- Check WorkManager logs
- Verify background execution permissions
- Check connectivity status

**Arabic text not displaying:**
- Ensure font supports Arabic
- Verify `textDirection: TextDirection.rtl`
- Check locale provider initialization

## Best Practices

1. **Always handle errors**
```dart
try {
  await apiService.createReminder(data);
} catch (e) {
  showErrorDialog(context, e.toString());
}
```

2. **Show loading states**
```dart
if (isLoading) {
  return CircularProgressIndicator();
}
```

3. **Dispose controllers**
```dart
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

4. **Use const constructors**
```dart
const Text('Hello'); // Better performance
```

5. **Optimize images**
- Use appropriate image sizes
- Compress before upload
- Use WebP format when possible

## Further Reading

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase for Flutter](https://firebase.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [GoRouter](https://pub.dev/packages/go_router)
