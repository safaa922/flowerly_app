import 'package:easy_localization/easy_localization.dart';
import 'package:flowerly_app/config/di/di.dart';
import 'package:flowerly_app/config/go_router/route_configuration.dart';
import 'package:flowerly_app/core/constants/app_assets_path.dart';
import 'package:flowerly_app/core/constants/app_strings.dart';
import 'package:flowerly_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EasyLocalization.ensureInitialized();

  configureDependencies();

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale(AppStrings.englishLangCode),
        Locale(AppStrings.arabicLangCode),
      ],
      path: AppAssetsPath.translationsPath,
      fallbackLocale: const Locale(AppStrings.englishLangCode),
      child: const FlowerlyApp(),
    ),
  );
}
class FlowerlyApp extends StatelessWidget {
  const FlowerlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: goRouter,
      
      theme: AppTheme.lightTheme,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      
    );
  }
}