import 'package:flutter/material.dart';
import 'package:flutter_for_college/models/student_model.dart';
import 'package:flutter_for_college/widgets/card_widget.dart';

class CardViewScreen extends StatelessWidget {
  const CardViewScreen({super.key});

  

  @override
  Widget build(BuildContext context) {
    final List<StudentModel> students = [
      StudentModel(fname: "sandesh", lname: "shahi", city: "kathmandu"),
      StudentModel(fname: "sandy", lname: "shahi", city: "pokhara"),
      StudentModel(fname: "ram", lname: "sharma", city: "chitwan"),
      StudentModel(fname: "sita", lname: "thapa", city: "chitwan"),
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
          if (index % 2 == 0) {
          return MyCard(student: student, color: Colors.green,);
          }else{
          return MyCard(student: student, color: Colors.amber,);
          }
        },
      ),
    );
  }
}
