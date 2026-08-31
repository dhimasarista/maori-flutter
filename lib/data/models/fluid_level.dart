/// Data behind the fluid-orb widget (e.g. Water Reservoir).
class FluidLevel {
  const FluidLevel({
    required this.percent,
    required this.statusLabel,
    required this.subtitle,
    required this.detail,
  });

  /// 0.0–1.0 fill height.
  final double percent;
  final String statusLabel;
  final String subtitle;
  final String detail;

  factory FluidLevel.fromJson(Map<String, dynamic> json) {
    return FluidLevel(
      percent: (json['percent'] as num).toDouble(),
      statusLabel: json['statusLabel'] as String,
      subtitle: json['subtitle'] as String,
      detail: json['detail'] as String,
    );
  }
}
