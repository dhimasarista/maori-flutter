import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:signals/signals_flutter.dart';
import 'package:three_js/three_js.dart' as three;

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/constants.dart';
import '../../../data/models/building_alert_badge.dart';
import '../../../data/models/equipment_monitor.dart';
import '../digital_twin_state.dart';
import 'alert_badge.dart';
import 'equipment_monitor_grid.dart';

/// The "Digital Twin" glass card: the real `.glb` model, rendered with the
/// pure Dart `three_js` renderer (no native webview plugin, so it builds
/// cleanly on Windows/Linux/macOS). 3D mode is a free-orbit camera; 2D mode
/// is a fixed, non-interactive front elevation of the same model — with
/// the fire/critical badges and the equipment status grid layered on top
/// either way.
class BuildingCanvas extends StatelessWidget {
  const BuildingCanvas({
    super.key,
    required this.state,
    required this.badges,
    required this.equipment,
  });

  final DigitalTwinState state;
  final List<BuildingAlertBadge> badges;
  final List<EquipmentMonitor> equipment;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppConstants.radiusCard),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: AppShadows.blurGlass, sigmaY: AppShadows.blurGlass),
        child: Container(
          padding: const EdgeInsets.all(AppConstants.cardPaddingSmall + 4),
          decoration: BoxDecoration(
            color: AppColors.surfaceOverlay,
            borderRadius: BorderRadius.circular(AppConstants.radiusCard),
            border: Border.all(color: AppColors.borderBase),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Digital Twin', style: AppTextStyles.headingMedium),
                  const Text('Building A · Live', style: AppTextStyles.label),
                ],
              ),
              const SizedBox(height: AppConstants.gapInternal - 4),
              Expanded(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final viewportSize = Size(constraints.maxWidth, constraints.maxHeight);
                          return SignalBuilder(
                            builder: (context) {
                              final mode = state.viewMode.value;
                              return AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                child: mode == ViewMode.threeD
                                    ? _ThreeDStage(key: const ValueKey('3d'), viewportSize: viewportSize)
                                    : _TwoDStage(key: const ValueKey('2d'), viewportSize: viewportSize),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    for (final badge in badges) _positionedBadge(badge),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: EquipmentMonitorGrid(items: equipment),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.gapInternal),
              Center(child: _InlineToggle(state: state)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _positionedBadge(BuildingAlertBadge badge) {
    final isFire = badge.kind == BuildingAlertKind.fire;
    return Positioned(
      left: isFire ? 0 : null,
      right: isFire ? null : 0,
      top: isFire ? 24 : null,
      bottom: isFire ? null : 8,
      child: AlertBadge(badge: badge),
    );
  }
}

/// The 3D/2D toggle, visually part of this card rather than a layout
/// sibling — kept local instead of reusing view_mode_toggle.dart's
/// version since that one carries an outer border this card doesn't want.
class _InlineToggle extends StatelessWidget {
  const _InlineToggle({required this.state});

  final DigitalTwinState state;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceOverlay,
        borderRadius: BorderRadius.circular(AppConstants.radiusPill),
        border: Border.all(color: AppColors.borderBase),
      ),
      child: SignalBuilder(
        builder: (context) {
          final mode = state.viewMode.value;
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Segment(label: '3D', active: mode == ViewMode.threeD, onTap: () => state.setViewMode(ViewMode.threeD)),
              _Segment(label: '2D', active: mode == ViewMode.twoD, onTap: () => state.setViewMode(ViewMode.twoD)),
            ],
          );
        },
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.label, required this.active, required this.onTap});

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusPill),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        constraints: const BoxConstraints(minWidth: 44),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppColors.accentBase : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.radiusPill),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: active ? AppColors.onInverse : AppColors.onSurfaceSecondary,
          ),
        ),
      ),
    );
  }
}

/// Loaded-model measurements shared by both stages so each can frame its
/// own camera without loading the asset twice.
class _ModelBounds {
  const _ModelBounds({required this.size, required this.center, required this.maxDim});

  final three.Vector3 size;
  final three.Vector3 center;
  final double maxDim;
}

Future<_ModelBounds?> _setupSceneAndLoadModel(three.ThreeJS threeJs) async {
  threeJs.scene = three.Scene();
  threeJs.scene.add(three.AmbientLight(0xffffff, 0.75));
  final sun = three.DirectionalLight(0xffffff, 0.9)..position.setValues(60, 90, 40);
  threeJs.scene.add(sun);
  final fill = three.DirectionalLight(0xffffff, 0.25)..position.setValues(-40, 20, -30);
  threeJs.scene.add(fill);

  final loader = three.GLTFLoader(flipY: true);
  final gltf = await loader.fromAsset(AppConstants.buildingModelAsset);
  if (gltf == null) return null;

  final model = gltf.scene;
  threeJs.scene.add(model);

  final box = three.BoundingBox().setFromObject(model);
  final size = box.getSize(three.Vector3.zero());
  final center = box.getCenter(three.Vector3.zero());
  final maxDim = [size.x, size.y, size.z].reduce((a, b) => a > b ? a : b);
  return _ModelBounds(size: size, center: center, maxDim: maxDim <= 0 ? 20 : maxDim);
}

class _ThreeDStage extends HookWidget {
  const _ThreeDStage({super.key, required this.viewportSize});

  final Size viewportSize;

  @override
  Widget build(BuildContext context) {
    final failed = useState(false);
    final ready = useState(false);

    // Lock the size the controller was actually built with — viewportSize
    // as a live prop can change on later rebuilds (e.g. the window resizing
    // shortly after launch), but the ThreeJS controller below is only ever
    // constructed once, so everything downstream must keep using that
    // original value instead of drifting out of sync with it (a mismatch
    // here previously crashed the ANGLE render loop on launch).
    final lockedSize = useMemoized(() => viewportSize, const []);

    final threeJs = useMemoized(() {
      late three.ThreeJS controller;
      controller = three.ThreeJS(
        settings: three.Settings(clearColor: 0x1E1E1E),
        size: lockedSize,
        onSetupComplete: () => ready.value = true,
        setup: () => _load(controller, failed),
      );
      return controller;
    }, const []);

    useEffect(() {
      return () => threeJs.dispose();
    }, [threeJs]);

    if (failed.value) {
      return const _StageMessage(
        icon: Icons.domain_rounded,
        message: 'Building model could not be loaded',
      );
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: lockedSize.width,
          height: lockedSize.height,
          child: threeJs.build(),
        ),
        if (!ready.value)
          const Positioned(
            bottom: 12,
            child: Text('Loading digital twin…', style: AppTextStyles.label),
          ),
      ],
    );
  }

  static Future<void> _load(three.ThreeJS threeJs, ValueNotifier<bool> failed) async {
    threeJs.camera = three.PerspectiveCamera(45, threeJs.width / threeJs.height, 0.1, 5000);
    threeJs.camera.position.setValues(30, 24, 42);

    try {
      final bounds = await _setupSceneAndLoadModel(threeJs);
      if (bounds == null) {
        failed.value = true;
        return;
      }

      // Auto-frame the camera to whatever scale the model was exported at —
      // the clip planes must scale with it too, or a model exported in
      // small units (cm, or just a big scene) sits past the far plane and
      // renders as nothing.
      final distance = bounds.maxDim * 1.7;
      threeJs.camera.near = math.max(0.01, bounds.maxDim * 0.001);
      threeJs.camera.far = distance * 4;
      threeJs.camera.updateProjectionMatrix();
      threeJs.camera.position.setValues(
        bounds.center.x + distance * 0.55,
        bounds.center.y + distance * 0.5,
        bounds.center.z + distance * 0.65,
      );
      threeJs.camera.lookAt(bounds.center);

      final controls = three.OrbitControls(threeJs.camera, threeJs.globalKey);
      controls.target.setFrom(bounds.center);
      controls.enableDamping = true;
      controls.dampingFactor = 0.08;
      controls.minDistance = distance * 0.25;
      controls.maxDistance = distance * 3;
      controls.maxPolarAngle = math.pi * 0.49;
      controls.update();

      threeJs.addAnimationEvent((dt) => controls.update());
    } catch (e, st) {
      debugPrint('BuildingCanvas: failed to load digital twin model: $e\n$st');
      failed.value = true;
    }
  }
}

/// Static front elevation — same model, orthographic camera fixed on the
/// building's front face, no OrbitControls attached so it can't be dragged,
/// rotated or zoomed.
class _TwoDStage extends HookWidget {
  const _TwoDStage({super.key, required this.viewportSize});

  final Size viewportSize;

  @override
  Widget build(BuildContext context) {
    final failed = useState(false);
    final ready = useState(false);

    final lockedSize = useMemoized(() => viewportSize, const []);

    final threeJs = useMemoized(() {
      late three.ThreeJS controller;
      controller = three.ThreeJS(
        settings: three.Settings(clearColor: 0x1E1E1E),
        size: lockedSize,
        onSetupComplete: () => ready.value = true,
        setup: () => _load(controller, failed, lockedSize),
      );
      return controller;
    }, const []);

    useEffect(() {
      return () => threeJs.dispose();
    }, [threeJs]);

    if (failed.value) {
      return const _StageMessage(
        icon: Icons.domain_rounded,
        message: 'Building model could not be loaded',
      );
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        IgnorePointer(
          child: SizedBox(
            width: lockedSize.width,
            height: lockedSize.height,
            child: threeJs.build(),
          ),
        ),
        if (!ready.value)
          const Positioned(
            bottom: 12,
            child: Text('Loading front view…', style: AppTextStyles.label),
          ),
      ],
    );
  }

  static Future<void> _load(
    three.ThreeJS threeJs,
    ValueNotifier<bool> failed,
    Size viewportSize,
  ) async {
    try {
      final bounds = await _setupSceneAndLoadModel(threeJs);
      if (bounds == null) {
        failed.value = true;
        return;
      }

      final aspect = viewportSize.width / viewportSize.height;
      const padding = 1.15; // 15% breathing room around the building.
      var halfHeight = (bounds.size.y / 2) * padding;
      var halfWidth = halfHeight * aspect;
      final neededHalfWidth = (bounds.size.x / 2) * padding;
      if (neededHalfWidth > halfWidth) {
        halfWidth = neededHalfWidth;
        halfHeight = halfWidth / aspect;
      }

      threeJs.camera = three.OrthographicCamera(
        -halfWidth,
        halfWidth,
        halfHeight,
        -halfHeight,
        0.1,
        bounds.maxDim * 10,
      );
      // Front face by convention sits toward +Z in glTF; stand back on
      // that axis and look straight at the building — no orbit, no drag.
      threeJs.camera.position.setValues(
        bounds.center.x,
        bounds.center.y,
        bounds.center.z + bounds.maxDim * 2,
      );
      threeJs.camera.lookAt(bounds.center);
    } catch (e, st) {
      debugPrint('BuildingCanvas: failed to load front view: $e\n$st');
      failed.value = true;
    }
  }
}

class _StageMessage extends StatelessWidget {
  const _StageMessage({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 40, color: AppColors.onSurfaceSecondary),
        const SizedBox(height: 10),
        Text(message, style: AppTextStyles.label),
      ],
    );
  }
}
