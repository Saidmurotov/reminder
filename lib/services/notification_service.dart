import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:workmanager/workmanager.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'storage_service.dart';

/// Background task callback for workmanager
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    // Initialize storage
    await StorageService.instance.init();

    // Get current day
    int currentDay = StorageService.instance.getCurrentDay();

    // Check if current day is completed
    bool isCompleted = StorageService.instance.getCompletionStatus(currentDay);

    // If not completed and notifications are enabled, send reminder
    if (!isCompleted && StorageService.instance.getNotificationsEnabled()) {
      // Initialize notifications
      final FlutterLocalNotificationsPlugin notifications =
          FlutterLocalNotificationsPlugin();

      const AndroidInitializationSettings androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      const InitializationSettings initSettings = InitializationSettings(
        android: androidSettings,
      );

      await notifications.initialize(initSettings);

      // Send hourly reminder
      const AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
            'hourly_reminders',
            'Hourly Reminders',
            channelDescription:
                'Persistent hourly reminders for incomplete tasks',
            importance: Importance.high,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          );

      const NotificationDetails notificationDetails = NotificationDetails(
        android: androidDetails,
      );

      final String lang = StorageService.instance.getLanguage();
      final String title = lang == 'uz'
          ? '⚠️ Vazifa bajarilmadi!'
          : '⚠️ Task Not Finished!';
      final String body = lang == 'uz'
          ? 'Bugun $currentDay-kun vazifasi hali bajarilmadi. Qani, tezroq bajaramiz!'
          : 'Day $currentDay tasks are not completed yet. Let\'s do it quickly!';

      await notifications.show(
        9999, // Use a fixed ID for hourly reminders
        title,
        body,
        notificationDetails,
      );

      // Save notification time
      await StorageService.instance.saveLastNotificationTime(
        currentDay,
        DateTime.now(),
      );
    }

    return Future.value(true);
  });
}

/// Service for managing notifications
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  static NotificationService get instance => _instance;

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  /// Initialize notification service
  Future<void> init() async {
    if (_initialized) return;

    // Initialize timezone
    tz.initializeTimeZones();

    // Set local timezone (default to UTC+5 for user's timezone)
    tz.setLocalLocation(tz.getLocation('Asia/Karachi'));

    // Android settings
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS settings
    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Request permissions
    await _requestPermissions();

    // Initialize workmanager for background tasks
    await Workmanager().initialize(callbackDispatcher, isInDebugMode: false);

    _initialized = true;
  }

  /// Request notification permissions
  Future<void> _requestPermissions() async {
    // Android 13+ requires runtime permission
    final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
        _notifications
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();

    if (androidImplementation != null) {
      await androidImplementation.requestNotificationsPermission();
    }

    // iOS permissions
    final IOSFlutterLocalNotificationsPlugin? iosImplementation = _notifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();

    if (iosImplementation != null) {
      await iosImplementation.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  /// Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap - can be used to navigate to specific day
    // This will be handled by the app's navigation logic
  }

  // ==================== Daily Alarm (9 AM) ====================

  /// Schedule daily 9 AM alarm
  Future<void> scheduleDailyAlarm() async {
    int currentDay = StorageService.instance.getCurrentDay();
    int notificationHour = StorageService.instance.getDailyNotificationHour();

    // Cancel existing daily alarm
    await _notifications.cancel(1000);

    final String lang = StorageService.instance.getLanguage();
    final String title = lang == 'uz'
        ? 'Xitoy tili vaqti! 📚'
        : 'Chinese Time! 📚';
    final String body = lang == 'uz'
        ? 'Bugun $currentDay-kun vazifasi sizni kutmoqda!'
        : 'Day $currentDay tasks are waiting for you!';

    // Schedule new daily alarm
    await _notifications.zonedSchedule(
      1000, // ID for daily alarm
      title,
      body,
      _nextInstanceOfTime(notificationHour, 0),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_alarm',
          'Daily Alarm',
          channelDescription: 'Daily morning reminder at 9 AM',
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );

    await StorageService.instance.saveLastDailyAlarmTime(DateTime.now());
  }

  /// Calculate next instance of a specific time
  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    return scheduledDate;
  }

  // ==================== Hourly Reminders ====================

  /// Start hourly reminders using workmanager
  Future<void> startHourlyReminders() async {
    // Cancel any existing hourly task
    await Workmanager().cancelByUniqueName('hourlyReminderTask');

    // Register periodic task (runs every 15 minutes, checks if hour passed)
    // Note: Android has a minimum of 15 minutes for periodic tasks
    await Workmanager().registerPeriodicTask(
      'hourlyReminderTask',
      'hourlyReminderTask',
      frequency: const Duration(hours: 1),
      initialDelay: const Duration(hours: 1),
      constraints: Constraints(
        networkType: NetworkType.notRequired,
        requiresBatteryNotLow: false,
        requiresCharging: false,
        requiresDeviceIdle: false,
        requiresStorageNotLow: false,
      ),
    );
  }

  /// Stop hourly reminders
  Future<void> stopHourlyReminders() async {
    await Workmanager().cancelByUniqueName('hourlyReminderTask');
  }

  // ==================== Manual Notification ====================

  /// Send immediate notification (for testing)
  Future<void> sendImmediateNotification(int dayNumber) async {
    final String lang = StorageService.instance.getLanguage();
    final String body = lang == 'uz'
        ? '$dayNumber-kun vazifasi kutmoqda! Ilovani oching va maqsadga erishing.'
        : 'Day $dayNumber is waiting! Open the app and complete your daily HSK goals.';
    final String title = lang == 'uz'
        ? '⚠️ Vazifa bajarilmadi!'
        : '⚠️ Task Not Finished!';

    await _notifications.show(
      dayNumber,
      title,
      body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'immediate_notifications',
          'Immediate Notifications',
          channelDescription: 'Immediate test notifications',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

  // ==================== Day Completion ====================

  /// Handle day completion - stop notifications for that day
  Future<void> onDayCompleted(int dayNumber) async {
    // Cancel any pending notifications for this day
    await _notifications.cancel(dayNumber);

    // Update storage
    await StorageService.instance.saveCompletionStatus(dayNumber, true);

    // If this was the current day, reschedule daily alarm for next day
    int currentDay = StorageService.instance.getCurrentDay();
    if (currentDay > dayNumber) {
      await scheduleDailyAlarm();
    }

    // Show completion notification
    final String lang = StorageService.instance.getLanguage();
    final String body = lang == 'uz'
        ? 'Ajoyib! HSK sayohatingizda davom eting!'
        : 'Great! Keep going on your HSK journey!';
    final String title = lang == 'uz'
        ? '✅ $dayNumber-kun bajarildi!'
        : '✅ Day $dayNumber Completed!';

    await _notifications.show(
      8888,
      title,
      body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'completion_notifications',
          'Completion Notifications',
          channelDescription: 'Notifications for completed days',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

  // ==================== Utility Methods ====================

  /// Cancel all notifications
  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
    await stopHourlyReminders();
  }

  /// Get pending notifications (for debugging)
  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _notifications.pendingNotificationRequests();
  }

  /// Check if notifications are enabled
  Future<bool> areNotificationsEnabled() async {
    final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
        _notifications
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();

    if (androidImplementation != null) {
      return await androidImplementation.areNotificationsEnabled() ?? false;
    }

    return true; // Assume enabled for iOS
  }
}
