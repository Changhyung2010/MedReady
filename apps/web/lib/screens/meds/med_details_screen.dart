import 'package:flutter/material.dart';

import '../../app/app_state_scope.dart';
import '../../models/medication.dart';
import 'med_edit_screen.dart';

class MedDetailsScreen extends StatelessWidget {
  const MedDetailsScreen({required this.medication, super.key});

  final Medication medication;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(medication.name),
        actions: [
          IconButton(
            tooltip: 'Edit',
            onPressed: () async {
              final updated = await Navigator.of(context).push<Medication>(
                MaterialPageRoute(
                  builder: (_) => MedEditScreen(existing: medication),
                ),
              );
              if (updated != null) {
                await state.updateMedication(updated);
                if (context.mounted) Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.edit),
          ),
          IconButton(
            tooltip: 'Delete',
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Remove medication?'),
                    content: Text(
                      'Remove "${medication.name}" from your list?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        child: const Text('Remove'),
                      ),
                    ],
                  );
                },
              );

              if (confirmed == true) {
                await state.removeMedication(medication.id);
                if (context.mounted) Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${medication.dose} • ${medication.timesPerDay}x/day',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (medication.notes.trim().isNotEmpty) ...[
            const SizedBox(height: 8),
            Text('Notes: ${medication.notes.trim()}'),
          ],
          const SizedBox(height: 24),
          Text(
            'AI assist (mock by default)',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          FutureBuilder<String>(
            future: state.aiClient.explainMedicationInstruction(medication),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: LinearProgressIndicator(),
                );
              }
              return Text(snapshot.data ?? '');
            },
          ),
        ],
      ),
    );
  }
}
