import 'package:flutter/cupertino.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/constants.dart';
import '../../../data/models/automation_toggle.dart';
import 'dashboard_panel_shell.dart';

class SmartAutomationPanel extends StatefulWidget {
  const SmartAutomationPanel({super.key, required this.toggles});

  final List<AutomationToggle> toggles;

  @override
  State<SmartAutomationPanel> createState() => _SmartAutomationPanelState();
}

class _SmartAutomationPanelState extends State<SmartAutomationPanel> {
  late final Map<String, bool> _state = {
    for (final toggle in widget.toggles) toggle.label: toggle.isOn,
  };

  @override
  Widget build(BuildContext context) {
    return DashboardPanelShell(
      expand: true,
      radius: AppConstants.radiusWidget,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Smart Automation', style: AppTextStyles.headingMedium),
          const SizedBox(height: AppConstants.gapInternal + 2),
          for (final toggle in widget.toggles) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(toggle.label, style: AppTextStyles.bodySmall),
                CupertinoSwitch(
                  value: _state[toggle.label] ?? toggle.isOn,
                  activeTrackColor: AppColors.accentBase,
                  onChanged: (v) => setState(() => _state[toggle.label] = v),
                ),
              ],
            ),
            if (toggle != widget.toggles.last) const SizedBox(height: AppConstants.gapInternal),
          ],
        ],
      ),
    );
  }
}
