import 'package:flutter/material.dart';

import 'admin_students_page.dart';
import 'add_teacher_page.dart';
import 'manage_teachers_page.dart';
import 'device_settings_page.dart'; // ✅ Wi-Fi page import

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});

  Widget menuButton({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, size: 32, color: Colors.blue),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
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
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// ADD TEACHER
            menuButton(
              title: "Add Teacher",
              subtitle: "Create new teacher account",
              icon: Icons.person_add,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AddTeacherPage(),
                  ),
                );
              },
            ),

            /// MANAGE TEACHERS
            menuButton(
              title: "Manage Teachers",
              subtitle: "View or remove teacher accounts",
              icon: Icons.people,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ManageTeachersPage(),
                  ),
                );
              },
            ),

            /// MANAGE STUDENTS
            menuButton(
              title: "Manage Students",
              subtitle: "View, edit and delete students",
              icon: Icons.school,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AdminStudentsPage(),
                  ),
                );
              },
            ),

            /// DEVICE SETTINGS (Wi-Fi CONTROL)
            menuButton(
              title: "Device Settings",
              subtitle: "Change school Wi-Fi remotely",
              icon: Icons.wifi,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DeviceSettingsPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}