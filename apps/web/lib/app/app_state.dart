import 'package:flutter/foundation.dart';

import '../ai/ai_client.dart';
import '../ai/mock_ai_client.dart';
import '../models/medication.dart';
import '../models/safety_issue.dart';
import '../models/schedule_entry.dart';
import '../services/medication_store.dart';
import '../services/safety_checker.dart';
import '../services/scheduler.dart';

class MedReadyState extends ChangeNotifier {
  MedReadyState({
    MedicationStore? store,
    Scheduler? scheduler,
    SafetyChecker? safetyChecker,
  }) : _store = store ?? MedicationStore(),
       _scheduler = scheduler ?? Scheduler(),
       _safetyChecker = safetyChecker ?? SafetyChecker();

  final MedicationStore _store;
  final Scheduler _scheduler;
  final SafetyChecker _safetyChecker;

  final DateTime _today = DateTime.now();

  bool _initialized = false;
  bool get initialized => _initialized;

  DateTime _selectedDay = DateTime.now();
  DateTime get selectedDay =>
      DateTime(_selectedDay.year, _selectedDay.month, _selectedDay.day);

  List<Medication> _medications = const [];
  List<Medication> get medications => _medications;

  List<DoseEvent> _schedule = const [];
  List<DoseEvent> get schedule => _schedule;

  List<SafetyIssue> _issues = const [];
  List<SafetyIssue> get issues => _issues;

  late final AiClient aiClient;

  Future<void> init() async {
    if (_initialized) return;

    // Select AI implementation via compile-time env:
    //   flutter run --dart-define=AI_PROVIDER=mock
    const provider = String.fromEnvironment(
      'AI_PROVIDER',
      defaultValue: 'mock',
    );
    aiClient = _selectAiClient(provider);

    _medications = await _store.load();
    _selectedDay = DateTime(_today.year, _today.month, _today.day);

    _recompute();
    _initialized = true;
    notifyListeners();
  }

  void setSelectedDay(DateTime day) {
    _selectedDay = DateTime(day.year, day.month, day.day);
    _recompute();
    notifyListeners();
  }

  Future<void> addMedication(Medication med) async {
    _medications = [..._medications, med];
    await _store.save(_medications);
    _recompute();
    notifyListeners();
  }

  Future<void> updateMedication(Medication med) async {
    _medications = _medications
        .map((m) => m.id == med.id ? med : m)
        .toList(growable: false);
    await _store.save(_medications);
    _recompute();
    notifyListeners();
  }

  Future<void> removeMedication(String id) async {
    _medications = _medications
        .where((m) => m.id != id)
        .toList(growable: false);
    await _store.save(_medications);
    _recompute();
    notifyListeners();
  }

  String exportSummaryText() {
    final buffer = StringBuffer();
    buffer.writeln('MedReady summary (prototype)');
    buffer.writeln(
      'Date: ${_selectedDay.year}-${_selectedDay.month.toString().padLeft(2, '0')}-${_selectedDay.day.toString().padLeft(2, '0')}',
    );
    buffer.writeln();

    buffer.writeln('Medications:');
    if (_medications.isEmpty) {
      buffer.writeln('- (none)');
    } else {
      for (final m in _medications) {
        buffer.writeln('- ${m.name} — ${m.dose} — ${m.timesPerDay}x/day');
        if (m.notes.trim().isNotEmpty) {
          buffer.writeln('  Notes: ${m.notes.trim()}');
        }
      }
    }

    buffer.writeln();
    buffer.writeln('Today\'s schedule:');
    if (_schedule.isEmpty) {
      buffer.writeln('- (none)');
    } else {
      for (final e in _schedule) {
        final hh = e.dateTime.hour.toString().padLeft(2, '0');
        final mm = e.dateTime.minute.toString().padLeft(2, '0');
        buffer.writeln('- $hh:$mm — ${e.medication.name} ${e.medication.dose}');
      }
    }

    buffer.writeln();
    buffer.writeln('Safety notes (prototype):');
    if (_issues.isEmpty) {
      buffer.writeln('- No issues detected by prototype rules');
    } else {
      for (final i in _issues) {
        buffer.writeln('- ${i.title}: ${i.details}');
      }
    }

    return buffer.toString();
  }

  void _recompute() {
    _schedule = _scheduler.generateDailySchedule(
      day: _selectedDay,
      medications: _medications,
    );
    _issues = _safetyChecker.check(
      medications: _medications,
      schedule: _schedule,
    );
  }

  AiClient _selectAiClient(String provider) {
    switch (provider.trim().toLowerCase()) {
      case 'mock':
      default:
        return MockAiClient();
    }
  }
}
