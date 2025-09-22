import 'package:flutter/material.dart';

class HealthTipsPage extends StatelessWidget {
  const HealthTipsPage({super.key});

  // Sample health tips list
  final List<String> _tips = const [
    "Drink plenty of water every day",
    "Take your medicines on time",
    "Maintain a balanced diet",
    "Exercise regularly",
    "Get at least 7-8 hours of sleep",
    "Wash your hands frequently",
    "Avoid smoking and alcohol",
    "Keep a stress-free lifestyle",
    "Visit your doctor regularly",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Tips"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ListView.builder(
          itemCount: _tips.length,
          itemBuilder: (context, index) => Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.health_and_safety, color: Colors.green),
              title: Text(
                _tips[index],
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
