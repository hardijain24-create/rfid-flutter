import 'dart:convert';
import '../api/http_client.dart';
import '../models/attendance.dart';

class AttendanceService {
  static Future<List<Attendance>> fetchAttendance() async {
    final response = await ApiClient.get("/attendance");

    if (response.statusCode != 200) {
      throw Exception("Failed to fetch attendance");
    }

    final List data = jsonDecode(response.body);
    return data.map((e) => Attendance.fromJson(e)).toList();
  }
}
