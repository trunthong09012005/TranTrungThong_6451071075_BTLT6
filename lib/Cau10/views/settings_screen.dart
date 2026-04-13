import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Column(
        children: [
          ListTile(
            title: const Text("Light"),
            onTap: () => Navigator.pop(context, false),
          ),
          ListTile(
            title: const Text("Dark"),
            onTap: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );
  }
}