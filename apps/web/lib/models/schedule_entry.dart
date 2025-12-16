import 'package:flutter/material.dart';

import 'medication.dart';

class DoseEvent {
  const DoseEvent({required this.dateTime, required this.medication});

  final DateTime dateTime;
  final Medication medication;

  TimeOfDay get timeOfDay => TimeOfDay.fromDateTime(dateTime);

  String timeLabel(BuildContext context) {
    return timeOfDay.format(context);
  }
}
