import 'package:flutter/material.dart';
import '../../models/student.dart';
import '../../services/student_service.dart';

class RfidPage extends StatefulWidget {
  const RfidPage({super.key});

  @override
  State<RfidPage> createState() => _RfidPageState();
}

class _RfidPageState extends State<RfidPage> {
  String? selectedStudentId;
  final rfidController = TextEditingController();
  bool loading = false;

  Future<void> linkRfid() async {
    if (selectedStudentId == null || rfidController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Select student and enter RFID")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      await StudentService.assignRfid(
        studentId: selectedStudentId!,
        uid: rfidController.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("RFID linked successfully")),
      );

      rfidController.clear();
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  @override
  void dispose() {
    rfidController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("RFID Linking"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Select Student",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            FutureBuilder<List<Student>>(
              future: StudentService.fetchStudents(),
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                }

                if (snapshot.hasError) {
                  return Text(snapshot.error.toString());
                }

                final students = snapshot.data!;

                return DropdownButtonFormField<String>(
                  value: selectedStudentId,
                  hint: const Text("Choose student"),
                  items: students
                      .map(
                        (s) => DropdownMenuItem(
                          value: s.id,
                          child: Text(s.name),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedStudentId = value;
                    });
                  },
                );
              },
            ),

            const SizedBox(height: 20),

            const Text(
              "RFID UID",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            TextField(
              controller: rfidController,
              decoration: const InputDecoration(
                hintText: "Scan / Enter RFID UID",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: loading ? null : linkRfid,
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Link RFID"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
