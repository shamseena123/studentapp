import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/primary_button.dart';
import '../models/student_model.dart';
import 'student_list_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  String? selectedCourse;
  String gender = "Male";
  String dob = "Select date of birth";

  List<Student> students = [];

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(" Student Registration ")),

      body: Padding(
        padding: EdgeInsets.all(15),

        child: Form(
          key: _formKey,

          child: ListView(
            children: [
              CustomTextField(
                controller: nameController,
                label: "Full name",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "please enter name";
                  }
                  return null;
                },
              ),

              CustomTextField(
                controller: emailController,
                label: "Email",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter email";
                  }

                  if (!value.contains("@")) {
                    return "enter valid email";
                  }
                  return null;
                },
              ),

              CustomTextField(
                controller: phoneController,
                label: "Phone",

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter phone no";
                  }
                  return null;
                },
              ),

              DropdownButtonFormField(
                value: selectedCourse,
                decoration: InputDecoration(
                  labelText: "Course",
                  border: OutlineInputBorder(),
                ),

                items: ["flutter", "python", "java"]
                    .map(
                      (course) =>
                          DropdownMenuItem(value: course, child: Text(course)),
                    )
                    .toList(),

                onChanged: (value) {
                  setState(() {
                    selectedCourse = value!;
                  });
                },
              ),
              SizedBox(height: 15),

              Text("Gender"),

              RadioListTile<String>(
                title: Text("Male"),
                value: "Male",
                groupValue: gender,
                onChanged: (value) {
                  setState(() {
                    gender = value!;
                  });
                },
              ),

              RadioListTile<String>(
                title: Text("Female"),
                value: "Female",
                groupValue: gender,
                onChanged: (value) {
                  setState(() {
                    gender = value!;
                  });
                },
              ),

              SizedBox(height: 15),

              ListTile(
                title: Text(dob),
                trailing: Icon(Icons.calendar_month),
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1990),
                    lastDate: DateTime.now(),
                  );

                  if (pickedDate != null) {
                    setState(() {
                      dob =
                          "${pickedDate.day}/"
                          "${pickedDate.month}/"
                          "${pickedDate.year}";
                    });
                  }
                },
              ),
              SizedBox(height: 15),

              CustomTextField(controller: addressController, label: "Address"),

              SizedBox(height: 15),

              PrimaryButton(
                text: "Submit",
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Student student = Student(
                      fullName: nameController.text,
                      email: emailController.text,
                      phone: phoneController.text,
                      course: selectedCourse ?? "",
                      gender: gender,
                      dob: dob,
                      address: addressController.text,
                    );

                    students.add(student);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("student added successfully")),
                    );

                    nameController.clear();
                    emailController.clear();
                    phoneController.clear();
                    addressController.clear();

                    setState(() {
                      selectedCourse = null;
                      gender = "Male";
                      dob = "Select date of birth";
                    });

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StudentListScreen(students: students),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
