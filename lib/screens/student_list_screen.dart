import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../screens/student_details_screen.dart';

class StudentListScreen extends StatelessWidget {
  final List<Student> students;

  const StudentListScreen({super.key, required this.students});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student list(${students.length})")),

      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          Student student = students[index];

          return ListTile(
            title: Text(student.fullName),
            subtitle: Text(student.course),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StudentDetailsScreen(student: student),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
