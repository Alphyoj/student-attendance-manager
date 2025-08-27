import 'dart:convert';

class Student {
  final String id;
  final String name;
  final String rollNumber;
  final String className;
  Map<String, bool> attendance;

  Student({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.className,
    Map<String, bool>? attendance,
  }) : attendance = attendance ?? {};

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'rollNumber': rollNumber,
      'className': className,
     
      'attendance': attendance,
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    final rawAttendance = json['attendance'];
    Map<String, bool> attendanceMap = {};
    if (rawAttendance != null && rawAttendance is Map) {
      rawAttendance.forEach((k, v) {
        
        attendanceMap[k.toString()] = (v == true);
      });
    }
    return Student(
      id: json['id'] as String,
      name: json['name'] as String,
      rollNumber: json['rollNumber'] as String,
      className: json['className'] as String,
      attendance: attendanceMap,
    );
  }

  static List<Student> decodeList(String jsonString) {
    final List<dynamic> decoded = json.decode(jsonString) as List<dynamic>;
    return decoded
        .map((e) => Student.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static String encodeList(List<Student> students) {
    final list = students.map((s) => s.toJson()).toList();
    return json.encode(list);
  }
}
