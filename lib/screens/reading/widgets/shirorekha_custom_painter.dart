import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Renders visual comparison of continuous Shirorekha (standard)
/// vs Segmented Shirorekha with Syllable Micro-breaks (Saarthi Adaptive)
class ShirorekhaVisualizer extends StatelessWidget {
  final bool isAdapted;
  final double animationValue; // 0.0 to 1.0

  const ShirorekhaVisualizer({
    super.key,
    required this.isAdapted,
    this.animationValue = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.surfaceGlassBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(
                isAdapted ? Icons.auto_awesome : Icons.linear_scale,
                size: 16,
                color: isAdapted ? AppColors.cyanBright : AppColors.textMuted,
              ),
              const SizedBox(width: 8),
              Text(
                isAdapted
                    ? 'Saarthi Adaptive Mode: Shirorekha Micro-breaks Active'
                    : 'Standard Orthography: Continuous Shirorekha',
                style: TextStyle(
                  color: isAdapted ? AppColors.cyanBright : AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          CustomPaint(
            size: const Size(double.infinity, 12),
            painter: _ShirorekhaPainter(
              isAdapted: isAdapted,
              animationValue: animationValue,
            ),
          ),
        ],
      ),
    );
  }
}

class _ShirorekhaPainter extends CustomPainter {
  final bool isAdapted;
  final double animationValue;

  _ShirorekhaPainter({
    required this.isAdapted,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final basePaint = Paint()
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;

    final width = size.width;
    final y = size.height / 2;

    if (!isAdapted) {
      // Standard Continuous Line
      basePaint.color = AppColors.textMuted.withOpacity(0.6);
      canvas.drawLine(Offset(0, y), Offset(width, y), basePaint);
    } else {
      // 4 Syllable Segments: वि | द्या | ल | य
      final segmentCount = 4;
      final gap = 12.0 * animationValue;
      final totalGaps = gap * (segmentCount - 1);
      final segmentWidth = (width - totalGaps) / segmentCount;

      final colors = [
        AppColors.syllable1,
        AppColors.syllable2,
        AppColors.syllable3,
        AppColors.syllable4,
      ];

      for (int i = 0; i < segmentCount; i++) {
        final startX = i * (segmentWidth + gap);
        final endX = startX + segmentWidth;

        basePaint.color = colors[i % colors.length];
        canvas.drawLine(Offset(startX, y), Offset(endX, y), basePaint);

        // Draw micro dot marker
        final dotPaint = Paint()..color = colors[i % colors.length];
        canvas.drawCircle(Offset(startX + segmentWidth / 2, y - 6), 2, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ShirorekhaPainter oldDelegate) {
    return oldDelegate.isAdapted != isAdapted ||
        oldDelegate.animationValue != animationValue;
  }
}
