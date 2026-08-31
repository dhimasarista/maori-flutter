class AutomationToggle {
  const AutomationToggle({required this.label, required this.isOn});

  final String label;
  final bool isOn;

  factory AutomationToggle.fromJson(Map<String, dynamic> json) {
    return AutomationToggle(
      label: json['label'] as String,
      isOn: json['isOn'] as bool,
    );
  }
}
