import 'package:flutter/material.dart';
import 'package:flutter_for_college/models/student_model.dart';

class MyCard extends StatelessWidget {
  MyCard({super.key, required this.student, required this.color});

  final StudentModel student;
  var color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: Card(
        color: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
        elevation: 13,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'First name: ${student.fname}',
              style: TextStyle(fontSize: 20),
            ),

            Text('Last name: ${student.lname}', style: TextStyle(fontSize: 20)),
            Text('City: ${student.city}', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
