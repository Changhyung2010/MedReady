import '../models/medication.dart';
import '../models/safety_issue.dart';
import '../models/schedule_entry.dart';

class SafetyChecker {
  List<SafetyIssue> check({
    required List<Medication> medications,
    required List<DoseEvent> schedule,
  }) {
    final issues = <SafetyIssue>[];

    issues.addAll(_checkSameTimeDoses(schedule));
    issues.addAll(_checkMockInteractions(medications));

    return issues;
  }

  List<SafetyIssue> _checkSameTimeDoses(List<DoseEvent> schedule) {
    // Group by exact timestamp.
    final byTime = <DateTime, List<DoseEvent>>{};
    for (final e in schedule) {
      byTime.putIfAbsent(e.dateTime, () => []).add(e);
    }

    final issues = <SafetyIssue>[];
    for (final entry in byTime.entries) {
      if (entry.value.length < 2) continue;

      final meds = entry.value.map((e) => e.medication.name).toList()..sort();
      issues.add(
        SafetyIssue(
          title: 'Multiple meds scheduled at the same time',
          details: '${_timeLabel(entry.key)}: ${meds.join(', ')}',
          severity: SafetySeverity.info,
        ),
      );
    }

    return issues;
  }

  List<SafetyIssue> _checkMockInteractions(List<Medication> meds) {
    // Small, name-based mock list for demo purposes.
    // (Not medical advice.)
    const interactions = <String>{
      'warfarin|ibuprofen',
      'warfarin|aspirin',
      'lisinopril|ibuprofen',
    };

    final normalized = meds
        .map((m) => m.name.trim().toLowerCase())
        .where((n) => n.isNotEmpty)
        .toList(growable: false);

    final issues = <SafetyIssue>[];
    for (var i = 0; i < normalized.length; i++) {
      for (var j = i + 1; j < normalized.length; j++) {
        final a = normalized[i];
        final b = normalized[j];
        if (interactions.contains('$a|$b') || interactions.contains('$b|$a')) {
          issues.add(
            SafetyIssue(
              title: 'Potential interaction (mock rule)',
              details: 'Check with a pharmacist: "$a" + "$b"',
              severity: SafetySeverity.warning,
            ),
          );
        }
      }
    }

    return issues;
  }

  String _timeLabel(DateTime dt) {
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }
}
