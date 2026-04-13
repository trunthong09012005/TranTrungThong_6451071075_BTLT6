import 'package:flutter/material.dart';
import '../views/home_screen.dart';
import '../views/profile_screen.dart';

class AppRoutes {
  static const home = '/';
  static const profile = '/profile';

  static Map<String, WidgetBuilder> routes = {
    home: (_) => const HomeScreen(),
    profile: (_) => const ProfileScreen(),
  };
}