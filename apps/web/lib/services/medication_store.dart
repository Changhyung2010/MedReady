import 'package:shared_preferences/shared_preferences.dart';

import '../models/medication.dart';

class MedicationStore {
  static const _medsKey = 'medready.meds.v1';

  Future<List<Medication>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_medsKey);
    if (jsonString == null || jsonString.isEmpty) return const [];

    try {
      return Medication.decodeList(jsonString);
    } catch (_) {
      // If the stored data is corrupted, return empty for a smoother demo.
      return const [];
    }
  }

  Future<void> save(List<Medication> meds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_medsKey, Medication.encodeList(meds));
  }
}
