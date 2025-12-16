import 'package:flutter_test/flutter_test.dart';

import 'package:medready/models/medication.dart';
import 'package:medready/services/safety_checker.dart';
import 'package:medready/services/scheduler.dart';

void main() {
  test('Detects same-time dose conflicts', () {
    final scheduler = Scheduler();
    final safety = SafetyChecker();

    const meds = [
      Medication(id: 'a', name: 'Metformin', dose: '500mg', timesPerDay: 1),
      Medication(id: 'b', name: 'Vitamin D', dose: '1000 IU', timesPerDay: 1),
    ];

    final schedule = scheduler.generateDailySchedule(
      day: DateTime(2025, 1, 1),
      medications: meds,
    );

    final issues = safety.check(medications: meds, schedule: schedule);
    expect(
      issues.where((i) => i.title.contains('same time')).isNotEmpty,
      isTrue,
    );
  });

  test('Detects mock interaction pairs', () {
    final scheduler = Scheduler();
    final safety = SafetyChecker();

    const meds = [
      Medication(id: 'a', name: 'Warfarin', dose: '5mg', timesPerDay: 1),
      Medication(id: 'b', name: 'Ibuprofen', dose: '200mg', timesPerDay: 1),
    ];

    final schedule = scheduler.generateDailySchedule(
      day: DateTime(2025, 1, 1),
      medications: meds,
    );

    final issues = safety.check(medications: meds, schedule: schedule);
    expect(
      issues.where((i) => i.title.contains('interaction')).isNotEmpty,
      isTrue,
    );
  });
}
