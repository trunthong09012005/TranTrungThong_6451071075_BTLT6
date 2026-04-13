import 'package:flutter/material.dart';

class PickColorScreen extends StatelessWidget {
  const PickColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pick Color")),
      body: Column(
        children: [
          ListTile(title: const Text("Red"), onTap: () => Navigator.pop(context, Colors.red)),
          ListTile(title: const Text("Blue"), onTap: () => Navigator.pop(context, Colors.blue)),
          ListTile(title: const Text("Green"), onTap: () => Navigator.pop(context, Colors.green)),
        ],
      ),
    );
  }
}