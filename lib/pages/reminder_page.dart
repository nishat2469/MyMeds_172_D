import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MedicineReminderPage extends StatefulWidget {
  const MedicineReminderPage({super.key});

  @override
  State<MedicineReminderPage> createState() => _MedicineReminderPageState();
}

class _MedicineReminderPageState extends State<MedicineReminderPage> {
  final _medicineController = TextEditingController();
  final List<Map<String, dynamic>> _medicines = [];
  final supabase = Supabase.instance.client;

  @override
  void initState() {
    super.initState();
    _loadMedicines();
  }

  // Load all medicines from Supabase notes table
  Future<void> _loadMedicines() async {
    final response = await supabase.from('notes').select();
    setState(() {
      _medicines.clear();
      _medicines.addAll(response);
    });
  }

  // Add medicine to Supabase notes table
  Future<void> _addMedicine(String content, String time) async {
    if (content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter medicine name")),
      );
      return;
    }

    try {
      final response = await supabase
          .from('notes')
          .insert({'content': content, 'time': time})
          .select();

      if (response.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Medicine Added!")),
        );
        _medicineController.clear();
        _loadMedicines(); // Refresh list
      }
    } catch (e) {
      print("Insert error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  // Delete medicine by id
  Future<void> _deleteMedicine(int id) async {
    await supabase.from('notes').delete().eq('id', id);
    _loadMedicines();
  }

  // Pick time from TimePicker
  Future<void> _pickTime() async {
    if (_medicineController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter medicine name first")),
      );
      return;
    }

    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      String formattedTime =
          "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00";
      _addMedicine(_medicineController.text, formattedTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Medicine Reminder",style: TextStyle(
          color: Colors.white,
        ),),
        backgroundColor: Color.fromARGB(255, 17, 124, 108),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _medicineController,
                    decoration: InputDecoration(
                      labelText: "Enter medicine name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _pickTime,
                  child: const Text("Set Time"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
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
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteMedicine(med['id']),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
