import 'package:flutter/material.dart';

class AppConfig {
  static const String appName = 'Reminder App';
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:3000/api',
  );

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
