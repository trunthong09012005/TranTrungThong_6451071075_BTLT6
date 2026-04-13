import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Theme")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final result =
            await Navigator.pushNamed(context, '/settings');

            Navigator.pop(context, result);
          },
          child: const Text("Change Theme"),
        ),
      ),
    );
  }
}