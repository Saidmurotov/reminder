import 'package:flutter/material.dart';
import 'services/storage_service.dart';
import 'services/notification_service.dart';
import 'screens/home_screen.dart';
import 'services/language_provider.dart';

void main() async {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  await StorageService.instance.init();
  await NotificationService.instance.init();

  // Schedule daily alarm and start hourly reminders
  await NotificationService.instance.scheduleDailyAlarm();
  await NotificationService.instance.startHourlyReminders();

  runApp(const HSKTrackerApp());
}

class HSKTrackerApp extends StatelessWidget {
  const HSKTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: LanguageProvider.instance.languageNotifier,
      builder: (context, lang, child) {
        return MaterialApp(
          title: 'HSK 90-Day Tracker',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            // Material 3 with Chinese cultural colors
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFC0392B), // Imperial Red
              primary: const Color(0xFFC0392B),
              secondary: const Color(0xFFD4AF37), // Gold
              surface: const Color(0xFFF4F4F9), // Soft Paper White
            ),

            // App Bar Theme
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFC0392B),
              foregroundColor: Colors.white,
              elevation: 0,
              centerTitle: true,
            ),

            // Card Theme
            cardTheme: CardThemeData(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),

            // Elevated Button Theme
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC0392B),
                foregroundColor: Colors.white,
                elevation: 3,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            // Text Button Theme
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFFC0392B),
              ),
            ),

            // Floating Action Button Theme
            floatingActionButtonTheme: const FloatingActionButtonThemeData(
              backgroundColor: Color(0xFFD4AF37), // Gold
              foregroundColor: Colors.white,
            ),

            // Progress Indicator Theme
            progressIndicatorTheme: const ProgressIndicatorThemeData(
              color: Color(0xFFC0392B),
            ),

            // Font Family (you can add custom Chinese fonts later)
            fontFamily: 'Roboto',
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}
