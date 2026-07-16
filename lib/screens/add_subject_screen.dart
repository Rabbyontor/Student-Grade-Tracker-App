import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/subject_provider.dart';

class AddSubjectScreen extends StatelessWidget {
  const AddSubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    final nameController = TextEditingController();
    final markController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Subject Name",
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Please enter subject name";
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: markController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Mark",
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter mark";
                }

                final mark = double.tryParse(value);

                if (mark == null) {
                  return "Invalid number";
                }

                if (mark < 0 || mark > 100) {
                  return "Mark must be between 0 and 100";
                }

                return null;
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Provider.of<SubjectProvider>(
                    context,
                    listen: false,
                  ).addSubject(
                    nameController.text.trim(),
                    double.parse(markController.text),
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Subject Added"),
                    ),
                  );

                  nameController.clear();
                  markController.clear();
                }
              },
              child: const Text("Add Subject"),
            ),
          ],
        ),
      ),
    );
  }
}