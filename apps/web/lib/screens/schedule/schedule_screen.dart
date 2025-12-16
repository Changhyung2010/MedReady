import 'package:flutter/material.dart';

import '../../app/app_state_scope.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    final day = state.selectedDay;
    final schedule = state.schedule;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MedReady — Schedule'),
        actions: [
          IconButton(
            tooltip: 'Pick date',
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: day,
                firstDate: DateTime(day.year - 1),
                lastDate: DateTime(day.year + 1),
              );
              if (picked != null) state.setSelectedDay(picked);
            },
            icon: const Icon(Icons.calendar_today),
          ),
        ],
      ),
      body: schedule.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'No scheduled doses yet. Add medications first.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              itemCount: schedule.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final e = schedule[i];
                return ListTile(
                  leading: const Icon(Icons.alarm),
                  title: Text(e.timeLabel(context)),
                  subtitle: Text('${e.medication.name} • ${e.medication.dose}'),
                );
              },
            ),
    );
  }
}
