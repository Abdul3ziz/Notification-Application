import 'package:workmanager/workmanager.dart';
import '../config/app_config.dart';
import 'api_service.dart';
import 'storage_service.dart';
import 'notification_service.dart';
import '../models/reminder_model.dart';

class BackgroundService {
  static const String syncTaskName = 'sync_task';
  static const String reminderCheckTask = 'reminder_check_task';

  static Future<void> initialize() async {
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: false,
    );

    // Register periodic sync task
    await Workmanager().registerPeriodicTask(
      syncTaskName,
      syncTaskName,
      frequency: Duration(minutes: AppConfig.backgroundSyncInterval),
      constraints: Constraints(
        networkType: NetworkType.connected,
      ),
    );

    // Register reminder check task (daily)
    await Workmanager().registerPeriodicTask(
      reminderCheckTask,
      reminderCheckTask,
      frequency: const Duration(hours: 1),
    );
  }

  static Future<bool> handleBackgroundTask(
    String task,
    Map<String, dynamic>? inputData,
  ) async {
    try {
      switch (task) {
        case syncTaskName:
          await _syncData();
          break;
        case reminderCheckTask:
          await _checkReminders();
          break;
        default:
          return false;
      }
      return true;
    } catch (e) {
      print('Background task error: $e');
      return false;
    }
  }

  static Future<void> _syncData() async {
    try {
      final apiService = ApiService.instance;
      final storageService = StorageService.instance;

      // Sync reminders
      final reminders = await apiService.getReminders();
      final reminderModels = reminders
          .map((json) => ReminderModel.fromJson(json))
          .toList();
      await storageService.saveReminders(reminderModels);

      // Sync categories
      final categories = await apiService.getCategories();
      // Process and save categories

      // Sync broadcasts
      final broadcasts = await apiService.getBroadcasts();
      // Process and save broadcasts

      // Update last sync time
      await storageService.setLastSyncTime(DateTime.now());

      print('Background sync completed');
    } catch (e) {
      print('Sync error: $e');
    }
  }

  static Future<void> _checkReminders() async {
    try {
      final storageService = StorageService.instance;
      final notificationService = NotificationService.instance;

      // Get all active reminders
      final reminders = await storageService.getAllReminders();
      final now = DateTime.now();

      for (final reminder in reminders) {
        if (reminder.status == ReminderStatus.active &&
            reminder.scheduledTime.isBefore(now) &&
            reminder.enableNotification) {
          // Check if notification is still scheduled
          final pendingNotifications =
              await notificationService.getPendingNotifications();
          final exists = pendingNotifications.any(
            (n) => n.id == reminder.notificationId,
          );

          if (!exists) {
            // Reschedule if missing
            await notificationService.scheduleReminder(reminder);
          }
        }
      }

      print('Reminder check completed');
    } catch (e) {
      print('Reminder check error: $e');
    }
  }

  static Future<void> cancelAllTasks() async {
    await Workmanager().cancelAll();
  }
}

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    return await BackgroundService.handleBackgroundTask(task, inputData);
  });
}
