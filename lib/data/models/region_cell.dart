enum RegionStatus { good, warning, critical, selected }

class RegionCell {
  const RegionCell(this.status);

  final RegionStatus status;

  factory RegionCell.fromCode(String code) {
    switch (code) {
      case 'w':
        return const RegionCell(RegionStatus.warning);
      case 'c':
        return const RegionCell(RegionStatus.critical);
      case 's':
        return const RegionCell(RegionStatus.selected);
      default:
        return const RegionCell(RegionStatus.good);
    }
  }
}

class FloorOption {
  const FloorOption(this.label);
  final String label;
}
