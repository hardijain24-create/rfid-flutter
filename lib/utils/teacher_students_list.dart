import 'package:flutter/material.dart';
import '../../models/student.dart';
import '../../services/student_service.dart';

class TeacherStudentsList extends StatefulWidget {
  const TeacherStudentsList({super.key});

  @override
  State<TeacherStudentsList> createState() => _TeacherStudentsListState();
}

class _TeacherStudentsListState extends State<TeacherStudentsList> {
  late Future<List<Student>> _studentsFuture;

  @override
  void initState() {
    super.initState();
    _studentsFuture = StudentService.fetchStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Students List")),
      body: FutureBuilder<List<Student>>(
        future: _studentsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final students = snapshot.data!;

          if (students.isEmpty) {
            return const Center(child: Text("No Students Found"));
          }

          return ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(
                    student.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "RFID: ${student.uid.isEmpty ? "-" : student.uid}",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
