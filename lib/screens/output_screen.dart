import 'package:flutter/material.dart';
import 'package:flutter_for_college/models/student_model.dart';

class OutputScreen extends StatelessWidget {
  // to get value through constructor
  final List<StudentModel> lstStudents;

  const OutputScreen({super.key, required this.lstStudents});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Output Screen'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: lstStudents.isNotEmpty
          ? ListView.separated(
              separatorBuilder: (context, index) => const Divider(),
              shrinkWrap: true,
              // physics: const NeverScrollableScrollPhysics(),
              itemCount: lstStudents.length,
              itemBuilder: (context, index) {
                final student = lstStudents[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(student.fname[0].toUpperCase()),
                    ),
                    title: Text("${student.fname} ${student.lname}"),
                    subtitle: Text(student.city),
                    trailing: Wrap(
                      spacing: 12,
                      children: [
                        IconButton(
                          onPressed: () {
                            // setState(() {
                            //   lstStudents.removeAt(index);
                            // });
                          },
                          icon: Icon(Icons.delete),
                        ),
                        IconButton(onPressed: () {}, icon: Icon(Icons.code)),
                      ],
                    ),
                  ),
                );
              },
            )
          : Text("No data"),
    );
  }
}
