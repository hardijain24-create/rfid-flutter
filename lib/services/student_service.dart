import 'dart:convert';
import '../api/http_client.dart';
import '../models/student.dart';

class StudentService {
  static Future<List<Student>> fetchStudents() async {
    final response = await ApiClient.get("/students");

    if (response.statusCode != 200) {
      throw Exception("Failed to load students");
    }

    final List data = jsonDecode(response.body);
    return data.map((e) => Student.fromJson(e)).toList();
  }

  static Future<void> addStudent({
    required String name,
  }) async {
    final response = await ApiClient.post(
      "/students",
      body: {
        "name": name,
      },
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception("Failed to add student");
    }
  }

  static Future<void> deleteStudent(String id) async {
    final response = await ApiClient.delete("/students/$id");

    if (response.statusCode != 200) {
      throw Exception("Failed to delete student");
    }
  }

  static Future<void> assignRfid({
    required String studentId,
    required String uid,
  }) async {
    final response = await ApiClient.patch(
      "/students/$studentId/rfid",
      body: {
        "uid": uid,
      },
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to assign RFID");
    }
  }
}
