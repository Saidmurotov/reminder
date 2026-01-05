import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

/// Service for managing local storage using SharedPreferences
class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  static StorageService get instance => _instance;

  SharedPreferences? _prefs;

  /// Initialize SharedPreferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Ensure preferences are initialized
  SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('StorageService not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // ==================== Completion Status ====================

  /// Save completion status for a specific day
  Future<bool> saveCompletionStatus(int dayNumber, bool isCompleted) async {
    return await prefs.setBool('day_${dayNumber}_completed', isCompleted);
  }

  /// Get completion status for a specific day
  bool getCompletionStatus(int dayNumber) {
    return prefs.getBool('day_${dayNumber}_completed') ?? false;
  }

  /// Get all completion statuses as a map
  Map<int, bool> getAllCompletionStatuses() {
    Map<int, bool> statuses = {};
    for (int i = 1; i <= 90; i++) {
      statuses[i] = getCompletionStatus(i);
    }
    return statuses;
  }

  /// Get total number of completed days
  int getTotalCompletedDays() {
    int count = 0;
    for (int i = 1; i <= 90; i++) {
      if (getCompletionStatus(i)) {
        count++;
      }
    }
    return count;
  }

  /// Get the current day (first incomplete day)
  int getCurrentDay() {
    for (int i = 1; i <= 90; i++) {
      if (!getCompletionStatus(i)) {
        return i;
      }
    }
    return 90; // All days completed
  }

  /// Get completion percentage
  double getCompletionPercentage() {
    return (getTotalCompletedDays() / 90) * 100;
  }

  // ==================== Last Notification Time ====================

  /// Save the last notification time for a day
  Future<bool> saveLastNotificationTime(int dayNumber, DateTime time) async {
    return await prefs.setString(
      'day_${dayNumber}_last_notification',
      time.toIso8601String(),
    );
  }

  /// Get the last notification time for a day
  DateTime? getLastNotificationTime(int dayNumber) {
    String? timeStr = prefs.getString('day_${dayNumber}_last_notification');
    if (timeStr == null) return null;
    return DateTime.parse(timeStr);
  }

  // ==================== App Settings ====================

  /// Save notification enabled status
  Future<bool> setNotificationsEnabled(bool enabled) async {
    return await prefs.setBool('notifications_enabled', enabled);
  }

  /// Get notification enabled status
  bool getNotificationsEnabled() {
    return prefs.getBool('notifications_enabled') ?? true;
  }

  /// Save the last daily alarm time
  Future<bool> saveLastDailyAlarmTime(DateTime time) async {
    return await prefs.setString('last_daily_alarm', time.toIso8601String());
  }

  /// Get the last daily alarm time
  DateTime? getLastDailyAlarmTime() {
    String? timeStr = prefs.getString('last_daily_alarm');
    if (timeStr == null) return null;
    return DateTime.parse(timeStr);
  }

  // ==================== User Preferences ====================

  /// Save user's preferred notification time (hour of day, 0-23)
  Future<bool> setDailyNotificationHour(int hour) async {
    if (hour < 0 || hour > 23) return false;
    return await prefs.setInt('daily_notification_hour', hour);
  }

  /// Get user's preferred notification time (default: 9 AM)
  int getDailyNotificationHour() {
    return prefs.getInt('daily_notification_hour') ?? 9;
  }

  // ==================== Language Preference ====================

  /// Save user's language preference ('uz' or 'en')
  Future<bool> setLanguage(String langCode) async {
    return await prefs.setString('app_language', langCode);
  }

  /// Get user's language preference (default: 'uz')
  String getLanguage() {
    return prefs.getString('app_language') ?? 'uz';
  }

  // ==================== Utility Methods ====================

  /// Clear all data (for testing or reset)
  Future<bool> clearAll() async {
    return await prefs.clear();
  }

  /// Reset all completion statuses
  Future<void> resetAllCompletions() async {
    for (int i = 1; i <= 90; i++) {
      await saveCompletionStatus(i, false);
    }
  }

  /// Export completion data as JSON
  String exportCompletionData() {
    Map<String, dynamic> data = {
      'completions': getAllCompletionStatuses(),
      'totalCompleted': getTotalCompletedDays(),
      'currentDay': getCurrentDay(),
      'exportDate': DateTime.now().toIso8601String(),
    };
    return jsonEncode(data);
  }

  /// Import completion data from JSON
  Future<bool> importCompletionData(String jsonData) async {
    try {
      Map<String, dynamic> data = jsonDecode(jsonData);
      Map<String, dynamic> completions = data['completions'];

      for (var entry in completions.entries) {
        int day = int.parse(entry.key);
        bool completed = entry.value as bool;
        await saveCompletionStatus(day, completed);
      }
      return true;
    } catch (e) {
      return false;
    }
  }
}
