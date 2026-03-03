import 'package:examen_flutter/core/app_theme.dart';
import 'package:examen_flutter/providers/theme_manager.dart';
import 'package:examen_flutter/ui/screens/home_screen.dart';
import 'package:flutter/material.dart';
// add device preview
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const MyApp(), // Wrap your app
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static final ThemeManager themeManager = ThemeManager();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeManager,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeManager.themeMode, // Applique le mode actuel
          home: const HomeScreen(),
        );
      },
    );
  }
}


