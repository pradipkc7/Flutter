import 'package:batch_1/models/student_detail_model.dart';
import 'package:flutter/material.dart';

class OutputView extends StatelessWidget {
  final StudentDetailsModel studentModel;
  const OutputView({super.key, required this.studentModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Output View')),
      body: Text(
        'Student Details: ${studentModel.fullName},Age: ${studentModel.age}, ${studentModel.department}, ${studentModel.gender}',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
