/// Data behind a radial gauge widget (e.g. Zone Temperature).
class GaugeMetric {
  const GaugeMetric({
    required this.value,
    required this.percent,
    required this.statusLabel,
    required this.subtitle,
    required this.detail,
  });

  final String value;

  /// 0.0–1.0 fill of the ring.
  final double percent;
  final String statusLabel;
  final String subtitle;
  final String detail;

  factory GaugeMetric.fromJson(Map<String, dynamic> json) {
    return GaugeMetric(
      value: json['value'] as String,
      percent: (json['percent'] as num).toDouble(),
      statusLabel: json['statusLabel'] as String,
      subtitle: json['subtitle'] as String,
      detail: json['detail'] as String,
    );
  }
}
