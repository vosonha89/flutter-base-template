import 'package:flutter/material.dart';
import 'package:flutter_base_template/core/constants/language.constant.dart';
import 'package:flutter_base_template/core/constants/routes.constant.dart';
import 'package:flutter_base_template/features/splash/presentation/splash.view.dart';
import 'package:flutter_base_template/l10n/app_localizations.dart';
import 'package:flutter_base_template/route.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class Application extends StatelessWidget {
  const Application({super.key, required this.locale});
  final Locale locale;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: locale,
      supportedLocales: LanguageConfig.supportedLocales,
      localizationsDelegates: const [
        // auto generated l10n delegate
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback: (deviceLocale, supported) {
        if (deviceLocale == null) return LanguageConfig.fallbackLocale;
        return supported.firstWhere(
          (locale) => locale.languageCode == deviceLocale.languageCode,
          orElse: () => LanguageConfig.fallbackLocale,
        );
      },
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      initialRoute: RouteNames.all,
      routes: appRoutes,
      onGenerateRoute: (settings) {
        // for addition check if don't want to show splash as default
        return MaterialPageRoute(builder: (_) => const SplashView());
      },
    );
  }
}
