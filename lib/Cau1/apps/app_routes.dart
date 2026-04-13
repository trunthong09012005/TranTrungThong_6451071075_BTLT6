import 'package:flutter/material.dart';
import '../views/home_screen.dart';
import '../views/about_screen.dart';

class AppRoutes {
  static const home = '/';
  static const about = '/about';

  static Map<String, WidgetBuilder> routes = {
    home: (_) => const HomeScreen(),
    about: (_) => const AboutScreen(),
  };
}