import 'package:flutter/material.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final data =
    ModalRoute.of(context)!.settings.arguments as Map;

    return Scaffold(
      appBar: AppBar(title: const Text("Order")),
      body: Center(
        child: Text(
          "Order #${data['id']} for ${data['name']}",
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}