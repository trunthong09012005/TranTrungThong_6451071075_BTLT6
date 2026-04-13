import 'package:flutter/material.dart';
import 'confirm_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Delete Item")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ConfirmScreen(),
              ),
            );

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  result == true ? "Deleted" : "Cancelled",
                ),
              ),
            );
          },
          child: const Text("Delete"),
        ),
      ),
    );
  }
}