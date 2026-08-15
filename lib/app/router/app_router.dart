import 'package:flutter/material.dart';

import '../../data/models/activity.dart';
import '../../features/admin/admin_home_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/mypage/mypage_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/volunteer/volunteer_detail_screen.dart';
import 'route_names.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case RouteNames.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case RouteNames.myPage:
        return MaterialPageRoute(builder: (_) => const MyPageScreen());
      case RouteNames.adminHome:
        return MaterialPageRoute(builder: (_) => const AdminHomeScreen());
      case RouteNames.volunteerDetail:
        final activity = settings.arguments as Activity;
        return MaterialPageRoute(
          builder: (_) => VolunteerDetailScreen(activity: activity),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('알 수 없는 경로입니다: ${settings.name}')),
          ),
        );
    }
  }
}
