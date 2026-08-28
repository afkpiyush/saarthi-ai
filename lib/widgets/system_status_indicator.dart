import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_typography.dart';

class SystemStatusIndicator extends StatelessWidget {
  final bool isReady;
  final String mode; // "EDGE / DEMO"
  final String network; // "OPTIONAL"

  const SystemStatusIndicator({
    super.key,
    this.isReady = true,
    this.mode = 'EDGE / DEMO',
    this.network = 'OPTIONAL',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1C30),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.primaryTeal.withOpacity(0.4), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: isReady ? AppColors.successEmerald : AppColors.warningOrange,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: isReady ? AppColors.successEmerald : AppColors.warningOrange,
                  blurRadius: 6,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Text(
            'AI ENGINE: READY  •  MODE: $mode  •  NETWORK: $network',
            style: AppTypography.badge(
              color: AppColors.primaryTeal,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
