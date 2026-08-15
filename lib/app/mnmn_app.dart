import 'package:flutter/material.dart';

import '../features/splash/splash_screen.dart';
import 'theme/app_theme.dart';

class MnmnApp extends StatelessWidget {
  const MnmnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '많은나눔',
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}
