import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/subject_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SubjectProvider>(context);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "Total Subjects",
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 8),

          Text(
            provider.totalSubjects.toString(),
            style: Theme.of(context).textTheme.headlineMedium,
          ),

          const SizedBox(height: 30),

          Text(
            "Average Mark",
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 8),

          Text(
            provider.averageMark.toStringAsFixed(2),
            style: Theme.of(context).textTheme.headlineMedium,
          ),

          const SizedBox(height: 30),

          Text(
            "Overall Grade",
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 8),

          Text(
            provider.overallGrade,
            style: Theme.of(context).textTheme.headlineMedium,
          ),

          const SizedBox(height: 40),

          Text(
            "Passing Subjects",
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView(
              children: provider.passingSubjects
                  .map(
                    (subject) => ListTile(
                      title: Text(subject.name),
                      subtitle: Text(
                        "Mark: ${subject.mark}",
                      ),
                      trailing: Text(subject.grade),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}