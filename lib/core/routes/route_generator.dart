import 'package:flutter/material.dart';

import 'app_routes.dart';

class RouteGenerator {
  RouteGenerator._();

  static Route<dynamic> generate(RouteSettings settings) {
    return AppRoutes.generateRoute(settings);
  }
}