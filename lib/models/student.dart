class Student {
  final String id;
  final String name;
  final String uid;

  Student({
    required this.id,
    required this.name,
    required this.uid,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['_id'],
      name: json['name'],
      uid: json['uid'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'uid': uid,
    };
  }
}
