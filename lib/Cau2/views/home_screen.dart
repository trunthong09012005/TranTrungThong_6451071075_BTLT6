import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<String> users = [
    "Đa Ngu",
    "Vinh Chó",
    "ThongDZ"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User List"),
      ),

      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {

          final username = users[index];

          return ListTile(
            leading: const Icon(Icons.person),
            title: Text(username),

            /// ✅ Chọn user → sang Profile
            onTap: () {
              Navigator.pushNamed(
                context,
                '/profile',
                arguments: username,
              );
            },
          );
        },
      ),
    );
  }
}