import 'package:flutter/material.dart';

import 'router/app_router.dart';
import 'router/route_names.dart';
import 'theme/app_theme.dart';

class MnmnApp extends StatelessWidget {
  const MnmnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '많은나눔',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: RouteNames.splash,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
