import '../models/medication.dart';
import '../models/schedule_entry.dart';

class Scheduler {
  /// For the prototype, schedule doses at fixed times based only on `timesPerDay`.
  ///
  /// This keeps demos deterministic and offline.
  List<DoseEvent> generateDailySchedule({
    required DateTime day,
    required List<Medication> medications,
  }) {
    final normalizedDay = DateTime(day.year, day.month, day.day);

    final events = <DoseEvent>[];

    for (final med in medications) {
      final times = _timesFor(med.timesPerDay);
      for (final t in times) {
        events.add(
          DoseEvent(
            dateTime: DateTime(
              normalizedDay.year,
              normalizedDay.month,
              normalizedDay.day,
              t.hour,
              t.minute,
            ),
            medication: med,
          ),
        );
      }
    }

    events.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return events;
  }

  List<_Time> _timesFor(int timesPerDay) {
    final clamped = timesPerDay.clamp(1, 6);
    switch (clamped) {
      case 1:
        return const [_Time(9, 0)];
      case 2:
        return const [_Time(9, 0), _Time(21, 0)];
      case 3:
        return const [_Time(9, 0), _Time(15, 0), _Time(21, 0)];
      case 4:
        return const [_Time(9, 0), _Time(13, 0), _Time(17, 0), _Time(21, 0)];
      case 5:
        return const [
          _Time(8, 0),
          _Time(11, 0),
          _Time(14, 0),
          _Time(17, 0),
          _Time(20, 0),
        ];
      default:
        return const [
          _Time(8, 0),
          _Time(12, 0),
          _Time(16, 0),
          _Time(20, 0),
          _Time(23, 0),
          _Time(2, 0),
        ];
    }
  }
}

class _Time {
  const _Time(this.hour, this.minute);
  final int hour;
  final int minute;
}
