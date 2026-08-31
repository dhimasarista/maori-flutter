import 'package:signals/signals.dart';

enum ViewMode { threeD, twoD }

/// Reactive UI state for the digital twin screen — kept as signals so the
/// handful of widgets that care (the toggle, the building stage) rebuild
/// on their own without lifting state into the whole view.
class DigitalTwinState {
  final viewMode = signal<ViewMode>(ViewMode.threeD);
  final selectedFloor = signal<String?>(null);

  void setViewMode(ViewMode mode) => viewMode.value = mode;
  void selectFloor(String label) => selectedFloor.value = label;
}
