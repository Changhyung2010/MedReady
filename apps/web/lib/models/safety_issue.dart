enum SafetySeverity { info, warning }

class SafetyIssue {
  const SafetyIssue({
    required this.title,
    required this.details,
    this.severity = SafetySeverity.warning,
  });

  final String title;
  final String details;
  final SafetySeverity severity;
}
