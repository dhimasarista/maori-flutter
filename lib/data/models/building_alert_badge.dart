enum BuildingAlertKind { fire, critical }

class BuildingAlertBadge {
  const BuildingAlertBadge({
    required this.kind,
    required this.title,
    this.subtitle,
  });

  final BuildingAlertKind kind;
  final String title;
  final String? subtitle;

  factory BuildingAlertBadge.fromJson(Map<String, dynamic> json) {
    return BuildingAlertBadge(
      kind: BuildingAlertKind.values.byName(json['kind'] as String),
      title: json['title'] as String,
      subtitle: json['subtitle'] as String?,
    );
  }
}
