import 'package:flutter/material.dart';

import '../../app/app_state_scope.dart';
import '../../models/medication.dart';
import 'med_edit_screen.dart';
import 'med_details_screen.dart';

class MedListScreen extends StatelessWidget {
  const MedListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final meds = state.medications;

    return Scaffold(
      appBar: AppBar(title: const Text('MedReady — Medications')),
      body: meds.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'No medications yet. Tap + to add one.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              itemCount: meds.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final m = meds[i];
                return ListTile(
                  title: Text(m.name),
                  subtitle: Text('${m.dose} • ${m.timesPerDay}x/day'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => MedDetailsScreen(medication: m),
                      ),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final created = await Navigator.of(context).push<Medication>(
            MaterialPageRoute(builder: (_) => const MedEditScreen()),
          );
          if (created != null) {
            await state.addMedication(created);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
