import 'results_screen.dart';

import 'package:material_ui/material_ui.dart';

class GradeCalculator extends StatefulWidget {
  const GradeCalculator({super.key});
  @override
  State<GradeCalculator> createState() => _GradeCalculator();
}

class _GradeCalculator extends State<GradeCalculator> {
  final formKey = GlobalKey<FormState>();

  final subjects = <String>[];
  final marks = <int>[];
  final subjectControler = TextEditingController();
  final marksControllers = <TextEditingController>[];
  final studentName = TextEditingController();
  List<String> academicYear = List.generate(
    21,
    (index) {
      int startYear = DateTime.now().year - 15 + index;
      return '$startYear-${startYear + 1}';
    },
  );

  late String? selectedAcademicYear = academicYear[15];

  String? validateField(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter $fieldName';
    }
    return null;
  }

  String? validateMarks(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter marks';
    }
    final convertedValue = int.tryParse(value);
    print('Entered marks: $value');
    if (convertedValue == null) {
      return 'Please enter valid numeric marks';
    }
    if (convertedValue < 0 || convertedValue > 100) {
      return 'Marks must be between 0 and 100';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Grade Calculator'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Text(
                  'Grade Overview',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Enter student details and subject to calculate the final grade.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.normal,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Text(
                          'Student Details',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        TextFormField(
                          controller: studentName,

                          validator: (value) =>
                              validateField(value, 'student name'),
                          decoration: InputDecoration(
                            labelText: 'Student Name',
                            hintText: 'Enter your full name',
                            contentPadding: EdgeInsets.all(12),
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        DropdownButtonFormField<String>(
                          items: [
                            for (var year in academicYear)
                              DropdownMenuItem<String>(
                                value: year,
                                child: Text(year),
                              ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              selectedAcademicYear = value;
                            });
                          },
                          decoration: InputDecoration(
                            labelText: 'Academic Year',
                          ),
                          validator: (value) =>
                              validateField(value, 'Academic Year'),
                          initialValue: selectedAcademicYear,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Text(
                          'Subject Details',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        TextFormField(
                          controller: subjectControler,
                          decoration: InputDecoration(
                            labelText: 'Enter Subject',
                            hintText: 'Enter full subject name',
                            contentPadding: EdgeInsets.all(12),
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (subjectControler.text.trim().isEmpty) {
                              return;
                            }
                            if (subjects.any(
                              (item) =>
                                  item.toLowerCase() ==
                                  subjectControler.text.trim().toLowerCase(),
                            )) {
                              return;
                            }
                            subjects.add(subjectControler.text.trim());
                            marksControllers.add(TextEditingController());
                            subjectControler.clear();
                            setState(() {});
                          },

                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(
                              double.infinity,
                              48,
                            ),
                            backgroundColor: Colors.deepPurple,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text('Add Subject'),
                        ),
                        ...subjects.asMap().entries.map((entry) {
                          return Card(
                            margin: const EdgeInsetsDirectional.all(12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    child: Text((entry.key + 1).toString()),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(entry.value),
                                  Spacer(),
                                  IconButton(
                                    onPressed: () {
                                      subjects.removeAt(entry.key);
                                      marksControllers.removeAt(entry.key);
                                      setState(() {});
                                    },
                                    icon: Icon(Icons.delete_outline),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Text(
                          'Subject Marks',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        ...subjects.asMap().entries.map((entry) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: TextFormField(
                              controller: marksControllers[entry.key],
                              validator: validateMarks,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: '${entry.value} Marks',
                                hintText: 'Enter your marks',
                                contentPadding: EdgeInsets.all(12),
                              ),
                            ),
                          );
                        }).toList(),
                        SizedBox(
                          height: 15,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              marks.clear();
                              marksControllers.forEach((controller) {
                                marks.add(int.tryParse(controller.text)!);
                              });
                              final totalMarks = marks.reduce((a, b) => a + b);
                              final totalPossibleMarks = subjects.length * 100;
                              final percentage =
                                  (totalMarks / totalPossibleMarks) * 100;
                              String grade = '';
                              if (percentage >= 90) {
                                grade = 'A+';
                              } else if (percentage >= 80) {
                                grade = 'A';
                              } else if (percentage >= 70) {
                                grade = 'B';
                              } else if (percentage >= 60) {
                                grade = 'C';
                              } else {
                                grade = 'D';
                              }
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ResultsScreen(
                                    studentName: studentName.text,
                                    academicYear: selectedAcademicYear!,
                                    totalMarks: totalMarks,
                                    grade: grade,
                                    percentage: percentage,
                                    totalPossibleMarks: totalPossibleMarks,
                                  ),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(
                              double.infinity,
                              48,
                            ),
                            backgroundColor: Colors.deepPurple,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text('Calculate Grade'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
