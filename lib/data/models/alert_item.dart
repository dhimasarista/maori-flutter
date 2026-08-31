enum AlertSeverity { high, medium, low }

class AlertItem {
  const AlertItem({
    required this.title,
    required this.severity,
    required this.timestamp,
  });

  final String title;
  final AlertSeverity severity;
  final String timestamp;

  factory AlertItem.fromJson(Map<String, dynamic> json) {
    return AlertItem(
      title: json['title'] as String,
      severity: AlertSeverity.values.byName(json['severity'] as String),
      timestamp: json['timestamp'] as String,
    );
  }
}
