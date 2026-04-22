import 'package:batch_1/views/armstrong_view.dart';
import 'package:batch_1/views/automorphic_view.dart';
import 'package:batch_1/views/even_odd_view.dart';
import 'package:batch_1/views/palindrome_view.dart';
import 'package:batch_1/views/student_detail_view.dart';
import 'package:flutter/material.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 141, 129, 93),
      appBar: AppBar(title: const Text("Dashboard View")),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ArmstrongView()),
                  );
                },
                child: Text("Armstrong View"),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AutomorphicView()),
                  );
                },
                child: Text("Automorphic View"),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => OddEvenView()),
                  );
                },
                child: Text("Even Odd View"),
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PalindromeView()),
                  );
                },
                child: Text("Palindrome View"),
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => StudentView()),
                  );
                },
                child: Text("Student Details"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
