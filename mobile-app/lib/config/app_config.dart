import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class AppConfig {
  static const String appName = 'Reminder App';
  static const String appVersion = '1.0.0';
  static const String packageName = 'com.remindernotify.app';

  // API Configuration
  // For production builds, set API_BASE_URL environment variable:
  // flutter build apk --dart-define=API_BASE_URL=https://api.remindernotify.app/api
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: kReleaseMode
        ? 'https://api.remindernotify.app/api'  // Production URL
        : 'http://localhost:3000/api',           // Development URL
  );

  // App Store URLs (update after publishing)
  static const String appStoreUrl = 'https://apps.apple.com/app/reminder-app/id000000000';
  static const String playStoreUrl = 'https://play.google.com/store/apps/details?id=com.remindernotify.app';

  // Support & Legal URLs
  static const String supportEmail = 'support@remindernotify.app';
  static const String websiteUrl = 'https://remindernotify.app';
  static const String privacyPolicyUrl = 'https://remindernotify.app/privacy';
  static const String termsOfServiceUrl = 'https://remindernotify.app/terms';

  // Supported languages
  static const List<Locale> supportedLocales = [
    Locale('en', 'US'),
    Locale('ar', 'SA'),
  ];

  // Notification settings
  static const String notificationChannelId = 'reminder_notifications';
  static const String notificationChannelName = 'Reminders';
  static const String notificationChannelDescription = 'Daily reminder notifications';

  // Background sync interval (in minutes)
  static const int backgroundSyncInterval = 15;

  // Pagination
  static const int pageSize = 20;

  // Max file upload size (in bytes) - 5MB
  static const int maxFileUploadSize = 5 * 1024 * 1024;

  // Supported image formats
  static const List<String> supportedImageFormats = ['jpg', 'jpeg', 'png', 'gif', 'webp'];

  // Date and time formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm';

  // Cache settings
  static const Duration cacheExpiration = Duration(hours: 24);

  // Retry settings for network requests
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 2);
}
