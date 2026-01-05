import 'package:flutter/material.dart';
import '../data/course_data.dart';
import '../models/day_model.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';
import '../widgets/progress_circle.dart';
import '../widgets/day_card.dart';
import 'day_detail_screen.dart';
import '../services/language_provider.dart';
import '../services/app_localizations.dart';

/// Main home screen showing progress and day list
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CourseData _courseData = CourseData.instance;
  final StorageService _storage = StorageService.instance;
  List<DayModel> _days = [];
  int _currentDay = 1;
  int _completedDays = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  /// Load data from storage and update UI
  void _loadData() {
    setState(() {
      _days = _courseData.getAllDays();

      // Update completion status from storage
      for (var day in _days) {
        day.isCompleted = _storage.getCompletionStatus(day.dayNumber);
      }

      _currentDay = _storage.getCurrentDay();
      _completedDays = _storage.getTotalCompletedDays();
    });
  }

  /// Change app language
  void _changeLanguage(String langCode) async {
    LanguageProvider.instance.setLanguage(langCode);
    // Reschedule notifications if necessary
    await NotificationService.instance.scheduleDailyAlarm();
  }

  /// Navigate to day detail screen
  void _openDayDetail(DayModel day) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DayDetailScreen(day: day)),
    );

    // Reload data if day was completed
    if (result == true) {
      _loadData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F9), // Soft Paper White
      appBar: AppBar(
        title: Text(
          AppLocalizations.get('app_title'),
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC0392B), // Imperial Red
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _showSettingsMenu,
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress section with Chinese-inspired decoration
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFC0392B), // Imperial Red
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Progress circle
                ProgressCircle(
                  currentDay: _currentDay,
                  totalDays: 90,
                  completedDays: _completedDays,
                ),
                const SizedBox(height: 20),
                // Motivational text
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 32),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4AF37).withOpacity(0.2), // Gold
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFD4AF37),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    _getMotivationalText(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),

          // Day list header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _storage.getLanguage() == 'uz'
                      ? 'O\'quv sayohatingiz'
                      : 'Your Journey',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton.icon(
                  onPressed: _scrollToCurrentDay,
                  icon: const Icon(Icons.today),
                  label: Text(AppLocalizations.get('today')),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFC0392B),
                  ),
                ),
              ],
            ),
          ),

          // Scrollable day list
          Expanded(
            child: ListView.builder(
              itemCount: _days.length,
              padding: const EdgeInsets.only(bottom: 16),
              itemBuilder: (context, index) {
                final day = _days[index];
                return DayCard(day: day, onTap: () => _openDayDetail(day));
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Get motivational text based on progress
  String _getMotivationalText() {
    double percentage = (_completedDays / 90) * 100;
    bool isUz = _storage.getLanguage() == 'uz';

    if (percentage == 0) {
      return isUz ? 'Sayohatingizni boshlang!' : 'Start your journey!';
    } else if (percentage < 25) {
      return isUz ? 'Davom eting!' : 'Keep going!';
    } else if (percentage < 50) {
      return isUz ? 'Ajoyib ish!' : 'Great job!';
    } else if (percentage < 75) {
      return isUz ? 'Yarim yo\'l qoldi!' : 'Almost halfway!';
    } else if (percentage < 100) {
      return isUz ? 'Oxirigacha boring!' : 'Finish strong!';
    } else {
      return isUz ? 'Tabriklaymiz!' : 'Congratulations!';
    }
  }

  /// Scroll to current day
  void _scrollToCurrentDay() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${AppLocalizations.get('current_day')}: $_currentDay'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Show settings menu
  void _showSettingsMenu() {
    bool isUz = _storage.getLanguage() == 'uz';
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.get('settings'),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // Language selection row
            Row(
              children: [
                const Icon(Icons.language, color: Colors.grey),
                const SizedBox(width: 16),
                Text(AppLocalizations.get('language')),
                const Spacer(),
                ChoiceChip(
                  label: const Text('UZ'),
                  selected: isUz,
                  onSelected: (selected) {
                    if (selected) {
                      _changeLanguage('uz');
                      Navigator.pop(context);
                    }
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('EN'),
                  selected: !isUz,
                  onSelected: (selected) {
                    if (selected) {
                      _changeLanguage('en');
                      Navigator.pop(context);
                    }
                  },
                ),
              ],
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: Text(AppLocalizations.get('notifications')),
              onTap: () {
                Navigator.pop(context);
                _showNotificationSettings();
              },
            ),
            ListTile(
              leading: const Icon(Icons.refresh),
              title: Text(AppLocalizations.get('reset')),
              onTap: () {
                Navigator.pop(context);
                _confirmReset();
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: Text(AppLocalizations.get('about')),
              onTap: () {
                Navigator.pop(context);
                _showAbout();
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Show notification settings
  void _showNotificationSettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.get('settings')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppLocalizations.get('notif_description'),
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                await NotificationService.instance.sendImmediateNotification(
                  _currentDay,
                );
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(AppLocalizations.get('test_notif_sent')),
                    ),
                  );
                }
              },
              child: Text(AppLocalizations.get('send_test')),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.get('close')),
          ),
        ],
      ),
    );
  }

  /// Confirm reset
  void _confirmReset() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.get('reset_confirm_title')),
        content: Text(AppLocalizations.get('reset_confirm_body')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.get('cancel')),
          ),
          TextButton(
            onPressed: () async {
              await _storage.resetAllCompletions();
              if (context.mounted) {
                Navigator.pop(context);
                _loadData();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.get('progress_reset_success'),
                    ),
                  ),
                );
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(AppLocalizations.get('reset')),
          ),
        ],
      ),
    );
  }

  /// Show about dialog
  void _showAbout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.get('about')),
        content: Text(AppLocalizations.get('about_details')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.get('close')),
          ),
        ],
      ),
    );
  }
}
