class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, [this.code]);

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  NetworkException([String message = 'Network error occurred'])
      : super(message, 'NETWORK_ERROR');
}

class NoInternetException extends AppException {
  NoInternetException([String message = 'No internet connection'])
      : super(message, 'NO_INTERNET');
}

class TimeoutException extends AppException {
  TimeoutException([String message = 'Request timeout'])
      : super(message, 'TIMEOUT');
}

class ApiException extends AppException {
  final int statusCode;

  ApiException(this.statusCode, String message)
      : super(message, 'API_ERROR_$statusCode');
}

class AuthException extends AppException {
  AuthException([String message = 'Authentication failed'])
      : super(message, 'AUTH_ERROR');
}

class ValidationException extends AppException {
  ValidationException([String message = 'Validation failed'])
      : super(message, 'VALIDATION_ERROR');
}

class StorageException extends AppException {
  StorageException([String message = 'Storage error occurred'])
      : super(message, 'STORAGE_ERROR');
}

class NotificationException extends AppException {
  NotificationException([String message = 'Notification error occurred'])
      : super(message, 'NOTIFICATION_ERROR');
}
