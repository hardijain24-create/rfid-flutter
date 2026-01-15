class Attendance {
  final String studentName;
  final String status;
  final DateTime time;

  Attendance({
    required this.studentName,
    required this.status,
    required this.time,
  });

  factory Attendance.fromJson(Map<String, dynamic> json) {
    return Attendance(
      studentName: json['student_name'],
      status: json['status'],
      time: DateTime.parse(json['time']),
    );
  }
}
