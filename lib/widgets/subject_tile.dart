import 'package:flutter/material.dart';

import '../models/subject.dart';

class SubjectTile extends StatelessWidget {
  final Subject subject;

  const SubjectTile({
    super.key,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: ListTile(
        leading: const Icon(Icons.book),

        title: Text(subject.name),

        subtitle: Text(
          "Mark: ${subject.mark}",
        ),

        trailing: Text(
          subject.grade,
          style: Theme.of(context)
              .textTheme
              .titleMedium,
        ),
      ),
    );
  }
}