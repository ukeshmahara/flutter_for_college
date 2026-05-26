import 'package:flutter/material.dart';
import 'package:flutter_for_college/models/student_model.dart';

import 'package:flutter_for_college/widgets/my_card.dart';

class CardViewScreen extends StatelessWidget {
  const CardViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // create 4 StudentModel objects
    final List<StudentModel> students = [
      StudentModel(fname: "John", lname: "Doe", city: "New York"),
      StudentModel(fname: "Harry", lname: "Brooke", city: "London"),
      StudentModel(fname: "Ram", lname: "Sharma", city: "Chitwan"),
      StudentModel(fname: "Sita", lname: "Thapa", city: "Kathmandu"),
      StudentModel(fname: "John", lname: "Doe", city: "New York"),
      StudentModel(fname: "Harry", lname: "Brooke", city: "London"),
      StudentModel(fname: "Ram", lname: "Sharma", city: "Chitwan"),
      StudentModel(fname: "Sita", lname: "Thapa", city: "Kathmandu"),
      StudentModel(fname: "John", lname: "Doe", city: "New York"),
      StudentModel(fname: "Harry", lname: "Brooke", city: "London"),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('CardView'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return MyCard(
            student: student,
            color: index % 2 == 0 ? Colors.green : Colors.amber,
          );
        },
      ),
    );
  }
}