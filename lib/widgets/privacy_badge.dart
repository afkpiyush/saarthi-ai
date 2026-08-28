import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_typography.dart';

class PrivacyBadge extends StatelessWidget {
  final bool compact;

  const PrivacyBadge({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message:
          'Proposed Edge-Inference Architecture: Voice processing is designed for on-device quantized neural inference (IndicConformer & Silero VAD), ensuring zero child voice data leaves the local device.',
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 12, vertical: compact ? 4 : 6),
        decoration: BoxDecoration(
          color: const Color(0xFF0F2236),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: AppColors.primaryTeal.withOpacity(0.4), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.shield_outlined,
              size: 14,
              color: AppColors.primaryTeal,
            ),
            const SizedBox(width: 6),
            Text(
              compact ? 'Edge Privacy' : 'Privacy First • Proposed Edge Inference',
              style: AppTypography.badge(
                color: AppColors.primaryTeal,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
