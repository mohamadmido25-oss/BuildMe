import 'package:flutter/material.dart';

import '../../features/main/main_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/focus/focus_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String main = '/main';
  static const String settings = '/settings';
  static const String focus = '/focus';

  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case splash:
        return _page(const SplashScreen());

      case login:
        return _page(const LoginScreen());

      case main:
        return _page(const MainScreen());

      case settings:
        return _page(const SettingsScreen());

      case focus:
        return _page(const FocusScreen());

      default:
        return _page(const SplashScreen());
    }
  }

  static MaterialPageRoute _page(Widget page) {
    return MaterialPageRoute(
      builder: (_) => page,
    );
  }
}