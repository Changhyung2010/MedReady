import '../models/medication.dart';
import 'ai_client.dart';

class MockAiClient implements AiClient {
  @override
  Future<String> explainMedicationInstruction(Medication medication) async {
    // Deterministic, offline response.
    final times = medication.timesPerDay;
    final timesText = times == 1 ? 'once per day' : '$times times per day';

    return '"${medication.name} ${medication.dose}" is scheduled $timesText in this prototype. '
        'If you have questions about timing, food, or side effects, ask a pharmacist.';
  }

  @override
  Future<List<String>> suggestedQuestions(List<Medication> medications) async {
    if (medications.isEmpty) {
      return const [
        'What should I track when I start a new medication?',
        'What should I do if I miss a dose?',
      ];
    }

    return const [
      'Are any of these medications unsafe together?',
      'Are there foods or supplements I should avoid?',
      'What should I do if I miss a dose?',
      'What side effects should I watch for?',
    ];
  }
}
