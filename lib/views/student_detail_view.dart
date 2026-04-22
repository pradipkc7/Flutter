// import 'package:flutter/material.dart';

// class StudentDetailsView extends StatefulWidget {
//   const StudentDetailsView({super.key});

//   @override
//   State<StudentDetailsView> createState() => _StudentDetailsViewState();
// }

// class _StudentDetailsViewState extends State<StudentDetailsView> {
//   final nameController = TextEditingController();
//   final ageController = TextEditingController();
//   final departmentController = TextEditingController();
//   final genderController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Student Details View")),
//       body: Padding(
//         padding: EdgeInsets.all(10),
//         child: Column(
//           children: [
//             Form(
//               key: _formKey,
//               child: Column(
//                 children: [
//                   TextFormField(
//                     controller: nameController,
//                     decoration: InputDecoration(
//                       labelText: "Enter your fullName",
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return "Please enter your full name";
//                       }
//                       return null;
//                     },
//                   ),
//                   SizedBox(height: 10),
//                   TextFormField(
//                     controller: ageController,
//                     decoration: InputDecoration(
//                       labelText: "Enter your Age",
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return "Please enter your age";
//                       }
//                       return null;
//                     },
//                   ),
//                   SizedBox(height: 10),
//                 ],
//               ),
//             ),
//             Column(),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:batch_1/models/student_detail_model.dart';
import 'package:batch_1/views/output_view.dart';
import 'package:flutter/material.dart';

class StudentView extends StatefulWidget {
  const StudentView({super.key});

  @override
  State<StudentView> createState() => _StudentViewState();
}

class _StudentViewState extends State<StudentView> {
  StudentDetailsModel? studentModel;
  final fullnameController = TextEditingController();
  final ageController = TextEditingController();

  String? selectedDepartment;
  String? selectedGender;
  final List<String> departments = [
    'Computer Science',
    'Engineering',
    'Mathematics',
    'Physics',
  ];
  final List<String> genders = ['Male', 'Female', 'Other'];

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Student View')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,

            child: Column(
              children: [
                TextFormField(
                  controller: fullnameController,
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter full name';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 8),
                TextFormField(
                  controller: ageController,
                  decoration: InputDecoration(
                    labelText: 'Age',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter age';
                    }

                    return null;
                  },
                ),

                SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: selectedDepartment,
                  decoration: InputDecoration(
                    labelText: 'Department',
                    border: OutlineInputBorder(),
                  ),
                  items: departments.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedDepartment = newValue;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select a department';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 8),
                FormField<String>(
                  validator: (value) {
                    if (selectedGender == null) {
                      return 'Please select gender';
                    }
                    return null;
                  },
                  builder: (FormFieldState<String> state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Gender', style: TextStyle(fontSize: 16)),
                        Row(
                          children: genders
                              .expand(
                                (gender) => [
                                  Radio<String>(
                                    value: gender,
                                    groupValue: selectedGender,
                                    onChanged: (value) {
                                      setState(() {
                                        selectedGender = value;
                                        state.didChange(value);
                                      });
                                    },
                                  ),
                                  Text(gender),
                                ],
                              )
                              .toList(),
                        ),
                      ],
                    );
                  },
                ),

                SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // Handle save action
                        setState(() {
                          studentModel = StudentDetailsModel(
                            fullName: fullnameController.text,
                            department: selectedDepartment!,
                            gender: selectedGender!,
                            age: int.parse(ageController.text),
                          );
                        });
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                OutputView(studentModel: studentModel!),
                          ),
                        );
                      }
                    },
                    child: Text('Save'),
                  ),
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
