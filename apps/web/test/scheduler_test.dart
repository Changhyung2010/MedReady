import 'package:flutter_test/flutter_test.dart';

import 'package:medready/models/medication.dart';
import 'package:medready/services/scheduler.dart';

void main() {
  test('Scheduler generates the correct number of events', () {
    final scheduler = Scheduler();
    final day = DateTime(2025, 1, 1);

    const meds = [
      Medication(id: 'a', name: 'A', dose: '10mg', timesPerDay: 1),
      Medication(id: 'b', name: 'B', dose: '20mg', timesPerDay: 2),
      Medication(id: 'c', name: 'C', dose: '30mg', timesPerDay: 3),
    ];

    final schedule = scheduler.generateDailySchedule(
      day: day,
      medications: meds,
    );
    expect(schedule.length, 1 + 2 + 3);

    // Should be sorted by time.
    for (var i = 1; i < schedule.length; i++) {
      expect(
        schedule[i - 1].dateTime.isBefore(schedule[i].dateTime) ||
            schedule[i - 1].dateTime.isAtSameMomentAs(schedule[i].dateTime),
        isTrue,
      );
    }
  });
}
