import '../models/medication.dart';

abstract class AiClient {
  Future<String> explainMedicationInstruction(Medication medication);
  Future<List<String>> suggestedQuestions(List<Medication> medications);
}
