import 'storage_service.dart';

/// Simple localization helper to get UI strings based on selected language
class AppLocalizations {
  static String get(String key) {
    final String lang = StorageService.instance.getLanguage();

    final Map<String, Map<String, String>> localizedStrings = {
      'uz': {
        'app_title': 'HSK 90 Kunlik Tracker',
        'day': 'Kun',
        'of': 'dan',
        'words': 'So\'zlar',
        'grammar': 'Grammatika',
        'listening': 'Eshitish',
        'speaking': 'Gapirish',
        'video': 'Video Dars',
        'mark_completed': 'Bajarildi deb belgilash',
        'completed': 'Bajarildi',
        'settings': 'Sozlamalar',
        'language': 'Til',
        'notifications': 'Bildirishnomalar',
        'reset': 'Progressni o\'chirish',
        'about': 'Dastur haqida',
        'search_youtube': 'YouTube\'da qidiring:',
        'listen_button': 'Eshitish',
        'speak_button': 'Gapirish',
        'compare_result': 'Natija:',
        'formula': 'Formula',
        'explanation': 'Tushuntirish',
        'example': 'Misol',
        'today': 'Bugun',
        'current_day': 'Joriy kun',
        'notif_description':
            'Kunlik signal: 9:00\nSoatlik eslatmalar: YOQILGAN',
        'test_notif_sent': 'Test xabari yuborildi!',
        'send_test': 'Test yuborish',
        'close': 'Yopish',
        'reset_confirm_title': 'Jarayonni tiklash?',
        'reset_confirm_body':
            'Bu barcha jarayonni o\'chiradi. Ortga qaytarib bo\'lmaydi.',
        'cancel': 'Bekor qilish',
        'progress_reset_success': 'Jarayon tiklandi!',
        'stt_match': 'Ajoyib! Talaffuz mos keldi.',
        'stt_try_again': 'Yana bir bor urinib ko\'ring.',
        'accuracy': 'Aniqlik',
        'tts_error_title': 'Ovozli ma\'lumot topilmadi',
        'tts_error_msg':
            'Iltimos, telefoningizning Nutqni o\'zgartirish sozlamalaridan xitoycha (zh-CN) ovozli ma\'lumotlarni yuklab oling.',
        'video_source': 'Manba',
        'lesson_title': 'Dars mavzusi',
        'search_fallback': 'YouTube-dan qidirish',
        'locked_day': 'Ushbu kun hali yopiq. Avvalgi kunni bajaring.',
        'about_details':
            'Professional HSK 1-3 o\'rganish yordamchisi.\n\nImkoniyatlar:\n• To\'liq HSK 1-3 dasturi\n• Jarayonni kuzatish\n• Doimiy eslatmalar\n• Video darslar\n\nVersiya 1.0.0',
      },
      'en': {
        'app_title': 'HSK 90-Day Tracker',
        'day': 'Day',
        'of': 'of',
        'words': 'Words',
        'grammar': 'Grammar',
        'listening': 'Listening',
        'speaking': 'Speaking',
        'video': 'Video Lesson',
        'mark_completed': 'Mark as Completed',
        'completed': 'Completed',
        'settings': 'Settings',
        'language': 'Language',
        'notifications': 'Notifications',
        'reset': 'Reset Progress',
        'about': 'About App',
        'search_youtube': 'Search on YouTube:',
        'listen_button': 'Listen',
        'speak_button': 'Speak',
        'compare_result': 'Result:',
        'formula': 'Formula',
        'explanation': 'Explanation',
        'example': 'Example',
        'today': 'Today',
        'current_day': 'Current Day',
        'notif_description': 'Daily Alarm: 9:00 AM\nHourly Reminders: ON',
        'test_notif_sent': 'Test notification sent!',
        'send_test': 'Send Test',
        'close': 'Close',
        'reset_confirm_title': 'Reset Progress?',
        'reset_confirm_body':
            'This will delete all progress. This action cannot be undone.',
        'cancel': 'Cancel',
        'progress_reset_success': 'Progress Reset!',
        'stt_match': 'Great! Pronunciation matched.',
        'stt_try_again': 'Please try again.',
        'accuracy': 'Accuracy',
        'tts_error_title': 'Audio data not found',
        'tts_error_msg':
            'Please download Chinese (zh-CN) Voice data in your Phone\'s Text-To-Speech settings.',
        'video_source': 'Source',
        'lesson_title': 'Lesson Title',
        'search_fallback': 'Search on YouTube',
        'locked_day': 'This day is locked. Complete the previous day first.',
        'about_details':
            'Professional HSK 1-3 learning assistant.\n\nFeatures:\n• Full HSK 1-3 curriculum\n• Progress tracking\n• Daily reminders\n• Video lessons\n\nVersion 1.0.0',
      },
    };

    return localizedStrings[lang]?[key] ?? key;
  }
}
