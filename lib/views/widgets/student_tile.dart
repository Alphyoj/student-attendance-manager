import 'package:flutter/material.dart';
import '../../models/student.dart';
import '../../controllers/student_controller.dart';
import 'package:provider/provider.dart';


class StudentTile extends StatelessWidget {
final Student student;
const StudentTile({Key? key, required this.student}) : super(key: key);


@override
Widget build(BuildContext context) {
final ctrl = Provider.of<StudentController>(context);
final isPresent = ctrl.todaysAttendance[student.id] ?? false;


return Card(
margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
child: ListTile(
title: Text(student.name),
subtitle: Text('Roll: ${student.rollNumber} • Class: ${student.className}'),
trailing: Row(
mainAxisSize: MainAxisSize.min,
children: [
const Text('Present'),
Checkbox(
value: isPresent,
onChanged: (v) {
ctrl.toggleAttendance(student.id, v ?? false);
},
),
],
),
),
);
}
}