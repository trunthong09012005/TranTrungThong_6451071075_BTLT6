import 'package:flutter/material.dart';

// ===== Cau 1 =====
import 'Cau1/views/home_screen.dart' as cau1;
import 'Cau1/views/about_screen.dart';

// ===== Cau 2 =====
import 'Cau2/views/home_screen.dart' as cau2;
import 'Cau2/views/profile_screen.dart';

// ===== Cau 3 =====
import 'Cau3/views/home_screen.dart' as cau3;

// ===== Cau 4 =====
import 'Cau4/views/home_screen.dart' as cau4;

// ===== Cau 5 =====
import 'Cau5/views/home_screen.dart' as cau5;

// ===== Cau 6 =====
import 'Cau6/views/home_screen.dart' as cau6;

// ===== Cau 7 =====
import 'Cau7/views/home_screen.dart' as cau7;
import 'Cau7/views/order_screen.dart';

// ===== Cau 8 =====
import 'Cau8/views/home_screen.dart' as cau8;

// ===== Cau 9 =====
import 'Cau9/views/home_screen.dart' as cau9;

// ===== Cau 10 =====
import 'Cau10/views/home_screen.dart' as cau10;
import 'Cau10/views/settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      routes: {
        // Bài 1
        '/cau1': (_) => cau1.HomeScreen(),
        '/about': (_) => AboutScreen(),

        // Bài 2
        '/cau2': (_) => cau2.HomeScreen(),
        '/profile': (_) => ProfileScreen(),

        // Bài 3
        '/cau3': (_) => cau3.HomeScreen(),

        // Bài 7
        '/order': (_) => OrderScreen(),

        // Bài 10
        '/settings': (_) => SettingsScreen(),
      },

      home: const MenuScreen(),
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu Bài 1 → 10")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          _btn(context, "Bài 1", () => Navigator.pushNamed(context, '/cau1')),
          _btn(context, "Bài 2", () => Navigator.pushNamed(context, '/cau2')),
          _btn(context, "Bài 3", () => Navigator.pushNamed(context, '/cau3')),

          _btn(context, "Bài 4", () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => cau4.HomeScreen()),
          )),

          _btn(context, "Bài 5", () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => cau5.HomeScreen()),
          )),

          _btn(context, "Bài 6", () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => cau6.HomeScreen()),
          )),

          _btn(context, "Bài 7", () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => cau7.HomeScreen()),
          )),

          _btn(context, "Bài 8", () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => cau8.HomeScreen()),
          )),

          _btn(context, "Bài 9", () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => cau9.HomeScreen()),
          )),

          _btn(context, "Bài 10", () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => cau10.HomeScreen()),
          )),
        ],
      ),
    );
  }

  Widget _btn(BuildContext context, String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        onPressed: onTap,
        child: Text(title),
      ),
    );
  }
}