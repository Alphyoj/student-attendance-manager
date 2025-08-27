import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/student.dart';

class LocalStorageService {
  static const _studentsKey = 'students';

 
  static Future<List<Student>> loadStudents() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_studentsKey) ?? '[]';
    try {
      final list = Student.decodeList(raw);
     
      for (var s in list) {
        s.attendance = s.attendance ?? {};
      }
      return list;
    } catch (_) {
      return [];
    }
  }


  static Future<void> saveStudents(List<Student> students) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = Student.encodeList(students);
    await prefs.setString(_studentsKey, encoded);
  }


  static Future<void> addStudent(Student student) async {
    final students = await loadStudents();
    students.add(student);
    await saveStudents(students);
  }

  
  static Future<void> removeStudentById(String id) async {
    final students = await loadStudents();
    students.removeWhere((s) => s.id == id);
    await saveStudents(students);
  }


  static Future<Map<String, bool>> loadAttendance(String dateKey) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('attendance_$dateKey') ?? '{}';
    try {
      final Map<String, dynamic> decoded = json.decode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, v == true));
    } catch (_) {
      return {};
    }
  }

  static Future<void> saveAttendance(String dateKey, Map<String, bool> attendance) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = json.encode(attendance);
    await prefs.setString('attendance_$dateKey', encoded);
  }

  static Future loadAttendanceForDates(List<String> keys) async {}
}
