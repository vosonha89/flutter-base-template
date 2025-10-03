import 'package:flutter/material.dart';
import 'package:flutter_base_template/core/base/presentation.logic.base.dart';
import 'package:flutter_base_template/core/constants/language.constant.dart';
import 'package:flutter_base_template/core/constants/routes.constant.dart';
import 'package:flutter_base_template/core/services/local/language.local.service.dart';
import 'package:flutter_base_template/features/login/presentation/login.view.dart';
import 'package:flutter_base_template/l10n/app_localizations.dart';

class LoginLogic extends BaseStatefulLogic<LoginView> {
  final LanguageService _languageService = LanguageService.instance;
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  void goHome() {
    Navigator.pushNamed(context, RouteNames.home);
  }

  void changeLanguage() {
    final locales = LanguageConfig.supportedLocales;
    if (locales.isEmpty) return;

    final currentCode = _languageService.currentLocale.languageCode;
    final currentIndex = locales.indexWhere(
      (locale) => locale.languageCode == currentCode,
    );

    final nextIndex = currentIndex == -1
        ? 0
        : (currentIndex + 1) % locales.length;

    _languageService.switchLocale(locales[nextIndex]);
  }
}
