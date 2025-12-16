import 'package:flutter/material.dart';

import '../../app/app_state_scope.dart';
import '../../models/safety_issue.dart';

class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final issues = state.issues;

    return Scaffold(
      appBar: AppBar(title: const Text('MedReady — Safety')),
      body: issues.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'No issues detected by prototype rules.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              itemCount: issues.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final issue = issues[i];
                final icon = switch (issue.severity) {
                  SafetySeverity.info => Icons.info_outline,
                  SafetySeverity.warning => Icons.warning_amber,
                };

                return ListTile(
                  leading: Icon(icon),
                  title: Text(issue.title),
                  subtitle: Text(issue.details),
                );
              },
            ),
    );
  }
}
