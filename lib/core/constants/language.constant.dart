import 'package:flutter/material.dart';

class LanguageCodes {
  static const String english = 'en';
  static const String vietnamese = 'vi';
}

class LanguageConfig {
  static const storageKey = 'app_language';

  static const supportedLocales = <Locale>[
    Locale(LanguageCodes.english),
    Locale(LanguageCodes.vietnamese),
  ];

  static const displaysNames = <String, String>{
    LanguageCodes.english: 'English',
    LanguageCodes.vietnamese: 'Tiếng Việt',
  };

  static Locale fallbackLocale = const Locale(LanguageCodes.english);
}
