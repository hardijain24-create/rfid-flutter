import 'package:flutter/material.dart';
import 'teacher_students_list.dart';
import 'rfid_page.dart';
import 'home_page.dart';

class TeacherHome extends StatelessWidget {
  const TeacherHome({super.key});

  Widget menuButton({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: Icon(icon, size: 34, color: Colors.blue),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Teacher Dashboard")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            menuButton(
              title: "Student Live Status",
              subtitle: "Check real-time in/out status",
              icon: Icons.podcasts,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => HomePage()),
                );
              },
            ),

            menuButton(
              title: "Manage Students",
              subtitle: "View / Delete students",
              icon: Icons.people,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TeacherStudentsList()),
                );
              },
            ),

            menuButton(
              title: "RFID Linking",
              subtitle: "Assign RFID cards to students",
              icon: Icons.credit_card,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>  RfidPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}