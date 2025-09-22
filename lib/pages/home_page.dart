import 'package:flutter/material.dart';
import 'package:med/pages/profilePage.dart';
import 'login.dart';
import 'reminder_page.dart';
import 'med_list_page.dart';
import 'health_tips_page.dart';
import 'doc_contact.dart';
import 'settings_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cardHeight = (size.height - kToolbarHeight - 100) / 3; // compact height

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Med Apps",style: TextStyle(
          color: Colors.white
        ),),
        backgroundColor: const Color.fromARGB(255, 17, 124, 108),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout,color: Colors.white,),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Login()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 3 / 2, // width / height ratio
          children: [
            _buildCard(context, "Set Reminder", Icons.alarm, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MedicineReminderPage()),
              );
            }),
            _buildCard(context, "Medicine List", Icons.list, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MedicineListPage()),
              );
            }),
            _buildCard(context, "Health Tips", Icons.health_and_safety, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HealthTipsPage()),
              );
            }),
            _buildCard(context, "Doctor Contacts", Icons.local_hospital, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DoctorContactsPage()),
              );
            }),
            _buildCard(context, "Settings", Icons.settings, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
            }),
            _buildCard(context, "My Account", Icons.person, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
      BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      shadowColor: Colors.grey.shade300,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        splashColor: const Color.fromARGB(50, 17, 124, 108),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 17, 124, 108).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(16),
                child: Icon(icon, size: 36, color: const Color.fromARGB(255, 17, 124, 108)),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
