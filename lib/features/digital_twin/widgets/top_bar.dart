import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/constants.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key, required this.userName});

  final String userName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.cardPaddingLarge, vertical: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.borderBase)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: 0.2, color: AppColors.onSurfacePrimary),
              children: [
                TextSpan(text: 'Smart'),
                TextSpan(text: 'BMS', style: TextStyle(color: AppColors.accentBase)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
            decoration: BoxDecoration(
              color: AppColors.surfaceOverlay,
              borderRadius: BorderRadius.circular(AppConstants.radiusPill),
              border: Border.all(color: AppColors.borderBase),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.accentBase),
                  child: Text(
                    _initials(userName),
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.onInverse),
                  ),
                ),
                const SizedBox(width: 10),
                Text(userName, style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w500)),
                const SizedBox(width: 8),
                const Icon(Icons.keyboard_arrow_down_rounded, size: 16, color: AppColors.onSurfaceSecondary),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1)).toUpperCase();
  }
}
