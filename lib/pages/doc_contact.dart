import 'package:flutter/material.dart';

class DoctorContactsPage extends StatelessWidget {
  const DoctorContactsPage({super.key});

  // Sample doctor contacts
  final List<Map<String, String>> _doctors = const [
    {'name': 'Dr. Ayesha Rahman', 'specialty': 'General Physician', 'phone': '0123456789'},
    {'name': 'Dr. Imran Hossain', 'specialty': 'Cardiologist', 'phone': '01712345678'},
    {'name': 'Dr. Farhana Akter', 'specialty': 'Dermatologist', 'phone': '01987654321'},
    {'name': 'Dr. Shakib Ahmed', 'specialty': 'Pediatrician', 'phone': '01611223344'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Doctor Contacts"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ListView.builder(
          itemCount: _doctors.length,
          itemBuilder: (context, index) => Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.local_hospital, color: Colors.redAccent),
              title: Text(
                _doctors[index]['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(
                "${_doctors[index]['specialty']!}\nPhone: ${_doctors[index]['phone']!}",
              ),
              isThreeLine: true,
              trailing: IconButton(
                icon: const Icon(Icons.call, color: Colors.green),
                onPressed: () {
                  // TODO: Add call functionality using url_launcher
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Call feature not implemented yet")),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
