import 'package:flutter/foundation.dart';
import '../models/reminder_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';
import 'dart:math';

class ReminderProvider with ChangeNotifier {
  final ApiService _apiService = ApiService.instance;
  final StorageService _storage = StorageService.instance;
  final NotificationService _notificationService = NotificationService.instance;

  List<ReminderModel> _reminders = [];
  bool _isLoading = false;
  String? _error;
  String? _selectedCategoryId;

  List<ReminderModel> get reminders {
    if (_selectedCategoryId == null) {
      return _reminders;
    }
    return _reminders
        .where((r) => r.categoryId == _selectedCategoryId)
        .toList();
  }

  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get selectedCategoryId => _selectedCategoryId;

  Future<void> loadReminders({bool forceRefresh = false}) async {
    _setLoading(true);
    _clearError();

    try {
      if (forceRefresh) {
        // Fetch from API
        final data = await _apiService.getReminders();
        _reminders = data.map((json) => ReminderModel.fromJson(json)).toList();

        // Save to local storage
        await _storage.saveReminders(_reminders);
      } else {
        // Load from local storage first
        _reminders = await _storage.getAllReminders();

        // Then sync in background
        _syncReminders();
      }

      notifyListeners();
    } catch (e) {
      _setError('Failed to load reminders');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> _syncReminders() async {
    try {
      final data = await _apiService.getReminders();
      _reminders = data.map((json) => ReminderModel.fromJson(json)).toList();
      await _storage.saveReminders(_reminders);
      notifyListeners();
    } catch (e) {
      print('Background sync failed: $e');
    }
  }

  Future<void> createReminder(ReminderModel reminder) async {
    _setLoading(true);
    _clearError();

    try {
      // Create in backend
      final response = await _apiService.createReminder(reminder.toJson());
      final createdReminder = ReminderModel.fromJson(response);

      // Save to local storage
      await _storage.saveReminder(createdReminder);

      // Schedule notification
      if (createdReminder.enableNotification) {
        await _notificationService.scheduleReminder(createdReminder);
      }

      // Add to list
      _reminders.add(createdReminder);
      notifyListeners();
    } catch (e) {
      _setError('Failed to create reminder');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateReminder(ReminderModel reminder) async {
    _setLoading(true);
    _clearError();

    try {
      // Update in backend
      final response = await _apiService.updateReminder(
        reminder.id,
        reminder.toJson(),
      );
      final updatedReminder = ReminderModel.fromJson(response);

      // Update local storage
      await _storage.saveReminder(updatedReminder);

      // Reschedule notification
      await _notificationService.cancelReminder(updatedReminder.notificationId);
      if (updatedReminder.enableNotification &&
          updatedReminder.status == ReminderStatus.active) {
        await _notificationService.scheduleReminder(updatedReminder);
      }

      // Update list
      final index = _reminders.indexWhere((r) => r.id == reminder.id);
      if (index != -1) {
        _reminders[index] = updatedReminder;
      }
      notifyListeners();
    } catch (e) {
      _setError('Failed to update reminder');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteReminder(String id) async {
    _setLoading(true);
    _clearError();

    try {
      final reminder = _reminders.firstWhere((r) => r.id == id);

      // Delete from backend
      await _apiService.deleteReminder(id);

      // Delete from local storage
      await _storage.deleteReminder(id);

      // Cancel notification
      await _notificationService.cancelReminder(reminder.notificationId);

      // Remove from list
      _reminders.removeWhere((r) => r.id == id);
      notifyListeners();
    } catch (e) {
      _setError('Failed to delete reminder');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> toggleReminderStatus(String id) async {
    try {
      final reminder = _reminders.firstWhere((r) => r.id == id);
      final newStatus = reminder.status == ReminderStatus.active
          ? ReminderStatus.paused
          : ReminderStatus.active;

      final updatedReminder = reminder.copyWith(status: newStatus);
      await updateReminder(updatedReminder);
    } catch (e) {
      _setError('Failed to toggle reminder status');
    }
  }

  void filterByCategory(String? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  List<ReminderModel> getTodayReminders() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    return _reminders.where((reminder) {
      final reminderDate = DateTime(
        reminder.scheduledTime.year,
        reminder.scheduledTime.month,
        reminder.scheduledTime.day,
      );
      return reminderDate.isAtSameMomentAs(today) ||
          (reminderDate.isBefore(tomorrow) && reminderDate.isAfter(today));
    }).toList();
  }

  List<ReminderModel> getUpcomingReminders() {
    final now = DateTime.now();
    return _reminders
        .where((r) =>
            r.scheduledTime.isAfter(now) &&
            r.status == ReminderStatus.active)
        .toList()
      ..sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
  }

  int _generateNotificationId() {
    return Random().nextInt(2147483647);
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _error = message;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }
}
