import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/subject_provider.dart';
import '../widgets/subject_tile.dart';

class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SubjectProvider>(context);

    if (provider.subjects.isEmpty) {
      return const Center(
        child: Text(
          "No subjects added yet.",
        ),
      );
    }

    return ListView.builder(
      itemCount: provider.subjects.length,
      itemBuilder: (context, index) {
        final subject = provider.subjects[index];

        return Dismissible(
          key: Key(subject.name + index.toString()),
          background: Container(
            color: Theme.of(context).colorScheme.error,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: Icon(
              Icons.delete,
              color: Theme.of(context).colorScheme.onError,
            ),
          ),
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
            provider.removeSubject(index);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Subject Deleted"),
              ),
            );
          },
          child: SubjectTile(subject: subject),
        );
      },
    );
  }
}