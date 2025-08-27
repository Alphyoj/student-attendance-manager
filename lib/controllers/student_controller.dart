import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/student.dart';
import '../services/local_storage_service.dart';
import '../utils/date_utils.dart';


class StudentController extends ChangeNotifier {
List<Student> students = [];
Map<String, bool> todaysAttendance = {}; 
late String todayKey;


StudentController();


Future<void> init() async {
students = await LocalStorageService.loadStudents();
final now = DateTime.now();
todayKey = AppDateUtils.toKey(now);
todaysAttendance = await LocalStorageService.loadAttendance(todayKey);


for (final s in students) {
todaysAttendance.putIfAbsent(s.id, () => false);
}


notifyListeners();
}


Future<void> addStudent({required String name, required String rollNumber, required String className}) async {
final id = DateTime.now().millisecondsSinceEpoch.toString();
final student = Student(id: id, name: name.trim(), rollNumber: rollNumber.trim(), className: className.trim(), roll: '', attendance: {});
students.add(student);

todaysAttendance[student.id] = false;


await LocalStorageService.saveStudents(students);
await LocalStorageService.saveAttendance(todayKey, todaysAttendance);


notifyListeners();
}


void toggleAttendance(String studentId, bool value) {
todaysAttendance[studentId] = value;
notifyListeners();
}


Future<void> saveAttendanceForToday() async {
await LocalStorageService.saveAttendance(todayKey, todaysAttendance);
}



Future<Map<String, int>> getReportForDate(DateTime date) async {
final key = AppDateUtils.toKey(date);
final attendance = await LocalStorageService.loadAttendance(key);
final present = attendance.values.where((v) => v == true).length;
final total = students.length;
final absent = total - present;
return {'present': present, 'absent': absent, 'total': total};
}


Future<List<Map<String, dynamic>>> getWeeklyAttendanceCounts() async {
final List<String> keys = [];
final List<DateTime> dates = [];
final now = DateTime.now();
for (int i = 6; i >= 0; i--) {
final d = now.subtract(Duration(days: i));
dates.add(d);
keys.add(AppDateUtils.toKey(d));
}


final data = await LocalStorageService.loadAttendanceForDates(keys);


final List<Map<String, dynamic>> result = [];
for (final d in dates) {
final k = AppDateUtils.toKey(d);
final attendance = data[k] ?? {};
final present = attendance.values.where((v) => v == true).length;
result.add({
'dateKey': k,
'label': AppDateUtils.dayShort(d),
'count': present,
});
}


return result;
}
}