import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/reminder_model.dart';
import '../models/category_model.dart';
import '../models/broadcast_model.dart';

class StorageService {
  static final StorageService instance = StorageService._internal();
  factory StorageService() => instance;
  StorageService._internal();

  static const String _remindersBox = 'reminders';
  static const String _categoriesBox = 'categories';
  static const String _broadcastsBox = 'broadcasts';
  static const String _authTokenKey = 'auth_token';
  static const String _userIdKey = 'user_id';
  static const String _localeKey = 'locale';

  late Box<Map> _reminders;
  late Box<Map> _categories;
  late Box<Map> _broadcasts;
  late SharedPreferences _prefs;

  Future<void> initialize() async {
    await Hive.initFlutter();

    _reminders = await Hive.openBox<Map>(_remindersBox);
    _categories = await Hive.openBox<Map>(_categoriesBox);
    _broadcasts = await Hive.openBox<Map>(_broadcastsBox);
    _prefs = await SharedPreferences.getInstance();
  }

  // Auth Token
  Future<void> saveAuthToken(String token) async {
    await _prefs.setString(_authTokenKey, token);
  }

  Future<String?> getAuthToken() async {
    return _prefs.getString(_authTokenKey);
  }

  Future<void> clearAuthToken() async {
    await _prefs.remove(_authTokenKey);
  }

  // User ID
  Future<void> saveUserId(String userId) async {
    await _prefs.setString(_userIdKey, userId);
  }

  Future<String?> getUserId() async {
    return _prefs.getString(_userIdKey);
  }

  // Locale
  Future<void> saveLocale(String locale) async {
    await _prefs.setString(_localeKey, locale);
  }

  Future<String?> getLocale() async {
    return _prefs.getString(_localeKey);
  }

  // Reminders
  Future<void> saveReminder(ReminderModel reminder) async {
    await _reminders.put(reminder.id, reminder.toJson());
  }

  Future<void> saveReminders(List<ReminderModel> reminders) async {
    final Map<String, Map<String, dynamic>> reminderMap = {
      for (var reminder in reminders) reminder.id: reminder.toJson()
    };
    await _reminders.putAll(reminderMap);
  }

  Future<ReminderModel?> getReminder(String id) async {
    final data = _reminders.get(id);
    if (data == null) return null;
    return ReminderModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<List<ReminderModel>> getAllReminders() async {
    return _reminders.values
        .map((data) => ReminderModel.fromJson(Map<String, dynamic>.from(data)))
        .toList();
  }

  Future<List<ReminderModel>> getRemindersByCategory(String categoryId) async {
    return _reminders.values
        .map((data) => ReminderModel.fromJson(Map<String, dynamic>.from(data)))
        .where((reminder) => reminder.categoryId == categoryId)
        .toList();
  }

  Future<void> deleteReminder(String id) async {
    await _reminders.delete(id);
  }

  Future<void> clearReminders() async {
    await _reminders.clear();
  }

  // Categories
  Future<void> saveCategory(CategoryModel category) async {
    await _categories.put(category.id, category.toJson());
  }

  Future<void> saveCategories(List<CategoryModel> categories) async {
    final Map<String, Map<String, dynamic>> categoryMap = {
      for (var category in categories) category.id: category.toJson()
    };
    await _categories.putAll(categoryMap);
  }

  Future<CategoryModel?> getCategory(String id) async {
    final data = _categories.get(id);
    if (data == null) return null;
    return CategoryModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<List<CategoryModel>> getAllCategories() async {
    return _categories.values
        .map((data) => CategoryModel.fromJson(Map<String, dynamic>.from(data)))
        .toList();
  }

  Future<void> deleteCategory(String id) async {
    await _categories.delete(id);
  }

  // Broadcasts
  Future<void> saveBroadcast(BroadcastModel broadcast) async {
    await _broadcasts.put(broadcast.id, broadcast.toJson());
  }

  Future<void> saveBroadcasts(List<BroadcastModel> broadcasts) async {
    final Map<String, Map<String, dynamic>> broadcastMap = {
      for (var broadcast in broadcasts) broadcast.id: broadcast.toJson()
    };
    await _broadcasts.putAll(broadcastMap);
  }

  Future<List<BroadcastModel>> getAllBroadcasts() async {
    return _broadcasts.values
        .map((data) => BroadcastModel.fromJson(Map<String, dynamic>.from(data)))
        .toList();
  }

  Future<void> clearBroadcasts() async {
    await _broadcasts.clear();
  }

  // Clear all data
  Future<void> clearAll() async {
    await clearReminders();
    await _categories.clear();
    await clearBroadcasts();
    await clearAuthToken();
    await _prefs.clear();
  }

  // Sync status
  Future<void> setLastSyncTime(DateTime time) async {
    await _prefs.setString('last_sync', time.toIso8601String());
  }

  Future<DateTime?> getLastSyncTime() async {
    final timeStr = _prefs.getString('last_sync');
    return timeStr != null ? DateTime.parse(timeStr) : null;
  }
}
