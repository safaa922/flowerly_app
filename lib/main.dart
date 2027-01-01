import 'package:flowerly_app/config/di/di.dart';
import 'package:flowerly_app/config/go_router/route_configuration.dart';
import 'package:flowerly_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const FlowerlyApp());
}
class FlowerlyApp extends StatelessWidget {
  const FlowerlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: goRouter,
      theme: AppTheme.lightTheme,
      
    );
  }
}