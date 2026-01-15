import 'package:flutter/material.dart';
import '../../models/attendance.dart';
import '../../services/attendance_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Attendance>> _attendanceFuture;

  @override
  void initState() {
    super.initState();
    _attendanceFuture = AttendanceService.fetchAttendance();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Attendance")),

      body: FutureBuilder<List<Attendance>>(
        future: _attendanceFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final records = snapshot.data!;

          if (records.isEmpty) {
            return const Center(child: Text("No attendance records"));
          }

          return ListView.builder(
            itemCount: records.length,
            itemBuilder: (context, index) {
              final a = records[index];

              return ListTile(
                title: Text(a.studentName),
                subtitle: Text(
                  "Status: ${a.status}\nTime: ${a.time}",
                ),
                leading: Icon(
                  a.status == "inside" ? Icons.login : Icons.logout,
                  color: a.status == "inside"
                      ? Colors.green
                      : Colors.red,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
