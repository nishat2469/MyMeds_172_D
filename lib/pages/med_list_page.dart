import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MedicineListPage extends StatefulWidget {
  const MedicineListPage({super.key});

  @override
  State<MedicineListPage> createState() => _MedicineListPageState();
}

class _MedicineListPageState extends State<MedicineListPage> {
  final supabase = Supabase.instance.client;
  final List<Map<String, dynamic>> _medicines = [];

  @override
  void initState() {
    super.initState();
    _loadMedicines();
  }

  // Load all medicines from notes table
  Future<void> _loadMedicines() async {
    final response = await supabase.from('notes').select();
    setState(() {
      _medicines.clear();
      _medicines.addAll(response);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Medicine List",style: TextStyle(
          color: Colors.white,
        ),),
        backgroundColor: Color.fromARGB(255, 17, 124, 108),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: _medicines.isEmpty
            ? const Center(child: Text("No medicines added yet"))
            : ListView.builder(
                itemCount: _medicines.length,
                itemBuilder: (context, index) {
                  final med = _medicines[index];
                  return Card(
                    child: ListTile(
                      title: Text(med['content']),
                      subtitle: Text("Time: ${med['time']}"),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
