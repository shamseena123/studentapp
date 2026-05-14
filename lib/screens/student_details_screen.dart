import 'package:flutter/material.dart';
import '../models/student_model.dart';

class StudentDetailsScreen extends StatelessWidget {
  final Student student;

  const StudentDetailsScreen({super.key, required this.student});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("student details")),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name:${student.fullName}"),

            SizedBox(height: 10),

            Text("Email:${student.email}"),

            SizedBox(height: 10),

            Text("Phone:${student.phone}"),

            SizedBox(height: 10),

            Text("Course:${student.course}"),

            SizedBox(height: 10),

            Text("Gender:${student.gender}"),

            SizedBox(height: 10),

            Text("DOB:${student.dob}"),

            SizedBox(height: 10),

            Text("Address:${student.address}"),
          ],
        ),
      ),
    );
  }
}
