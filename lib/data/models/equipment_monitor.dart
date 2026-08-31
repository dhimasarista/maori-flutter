enum EquipmentStatus { online, warning, alarm }

class EquipmentMonitor {
  const EquipmentMonitor({required this.label, required this.status});

  final String label;
  final EquipmentStatus status;

  factory EquipmentMonitor.fromJson(Map<String, dynamic> json) {
    return EquipmentMonitor(
      label: json['label'] as String,
      status: EquipmentStatus.values.byName(json['status'] as String),
    );
  }
}
