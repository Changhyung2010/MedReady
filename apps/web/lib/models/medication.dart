import 'dart:convert';

/// A simple medication record for the prototype.
///
/// Notes:
/// - `timesPerDay` is intentionally coarse for the prototype.
/// - IDs are client-generated since this app is offline-first.
class Medication {
  const Medication({
    required this.id,
    required this.name,
    required this.dose,
    required this.timesPerDay,
    this.notes = '',
  });

  final String id;
  final String name;
  final String dose;
  final int timesPerDay;
  final String notes;

  Medication copyWith({
    String? id,
    String? name,
    String? dose,
    int? timesPerDay,
    String? notes,
  }) {
    return Medication(
      id: id ?? this.id,
      name: name ?? this.name,
      dose: dose ?? this.dose,
      timesPerDay: timesPerDay ?? this.timesPerDay,
      notes: notes ?? this.notes,
    );
  }

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'name': name,
      'dose': dose,
      'timesPerDay': timesPerDay,
      'notes': notes,
    };
  }

  static Medication fromJson(Map<String, Object?> json) {
    return Medication(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      dose: json['dose'] as String? ?? '',
      timesPerDay: (json['timesPerDay'] as num?)?.toInt() ?? 1,
      notes: json['notes'] as String? ?? '',
    );
  }

  static List<Medication> decodeList(String jsonString) {
    final decoded = jsonDecode(jsonString);
    if (decoded is! List) return const [];

    return decoded
        .whereType<Map<String, Object?>>()
        .map(Medication.fromJson)
        .toList(growable: false);
  }

  static String encodeList(List<Medication> meds) {
    return jsonEncode(meds.map((m) => m.toJson()).toList(growable: false));
  }
}

String newMedicationId() {
  // Good enough for a local prototype.
  return DateTime.now().microsecondsSinceEpoch.toString();
}
