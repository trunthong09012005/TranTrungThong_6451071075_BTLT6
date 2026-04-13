import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final List<String> users = [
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

      body: Column(
        children: [

          /// ===== TEXTFIELD =====
          Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: TextFormField(
                controller: controller,
                decoration: const InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return "Không được để trống";
                  }
                  return null;
                },
              ),
            ),
          ),

          /// ===== BUTTON =====
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                Navigator.pushNamed(
                  context,
                  '/profile',
                  arguments: controller.text,
                );
              }
            },
            child: const Text("Go to Profile"),
          ),

          const SizedBox(height: 10),

          /// ===== LIST =====
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {

                final username = users[index];

                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(username),

                  /// click → hiện lên TextField
                  onTap: () {
                    setState(() {
                      controller.text = username;
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}