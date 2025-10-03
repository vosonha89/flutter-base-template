import 'package:flutter/material.dart';
import 'package:flutter_base_template/app.dart';
import 'package:flutter_base_template/core/services/local/language.local.service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LanguageService.instance.init();

  runApp(
    AnimatedBuilder(
      animation: LanguageService.instance,
      builder: (_, __) =>
          Application(locale: LanguageService.instance.currentLocale),
    ),
  );
}
