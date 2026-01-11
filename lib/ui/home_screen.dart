import 'package:flutter/material.dart';
import 'output_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lab 2: Menu Bài Tập")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildBtn(context, "Bài 1: Basic Types", 1, Icons.person),
          _buildBtn(context, "Bài 2: Collections", 2, Icons.shopping_cart),
          _buildBtn(context, "Bài 3: Control Flow", 3, Icons.traffic),
          _buildBtn(context, "Bài 4: OOP Class", 4, Icons.car_rental),
          _buildBtn(context, "Bài 5: Async & Stream", 5, Icons.timer),
        ],
      ),
    );
  }

  Widget _buildBtn(BuildContext context, String title, int id, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.indigo),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OutputScreen(exerciseId: id, title: title),
            ),
          );
        },
      ),
    );
  }
}