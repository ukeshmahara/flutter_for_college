import 'package:flutter/material.dart';
import 'package:flutter_for_college/models/student_model.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key, required this.student, required this.color});

  final StudentModel student;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: Card(
        color: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 50,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "First Name: ${student.fname}",
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
            Text(
              "Last Name: ${student.lname}",
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
            Text(
              "City: ${student.city}",
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}