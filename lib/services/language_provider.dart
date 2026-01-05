import 'package:flutter/foundation.dart';
import 'storage_service.dart';

/// Service to provide reactive language state
class LanguageProvider {
  static final LanguageProvider _instance = LanguageProvider._internal();
  factory LanguageProvider() => _instance;
  LanguageProvider._internal();

  static LanguageProvider get instance => _instance;

  final ValueNotifier<String> languageNotifier = ValueNotifier<String>(
    StorageService.instance.getLanguage(),
  );

  String get language => languageNotifier.value;

  void setLanguage(String langCode) {
    languageNotifier.value = langCode;
    StorageService.instance.setLanguage(langCode);
  }

  bool get isUzbek => languageNotifier.value == 'uz';
}
