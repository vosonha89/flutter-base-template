import 'package:flutter/material.dart';
import 'package:flutter_base_template/core/constants/language.constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService extends ChangeNotifier {
  LanguageService._();
  static final LanguageService instance = LanguageService._();

  Locale _currentLocale = LanguageConfig.fallbackLocale;
  Locale get currentLocale => _currentLocale;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCode = prefs.getString(LanguageConfig.storageKey);

    if (savedCode != null &&
        LanguageConfig.supportedLocales.any(
          (locale) => locale.languageCode == savedCode,
        )) {
      _currentLocale = Locale(savedCode);
    }
  }

  Future<void> switchLocale(Locale locale) async {
    if (_currentLocale == locale) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(LanguageConfig.storageKey, locale.languageCode);

    _currentLocale = locale;
    notifyListeners();
  }
}
