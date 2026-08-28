import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

class AdaptiveTypographyBar extends StatelessWidget {
  final double fontSize;
  final ValueChanged<double> onFontSizeChanged;
  final double letterSpacing;
  final ValueChanged<double> onLetterSpacingChanged;
  final bool isShirorekhaSegmented;
  final ValueChanged<bool> onShirorekhaToggled;
  final double speechRate;
  final ValueChanged<double> onSpeechRateChanged;

  const AdaptiveTypographyBar({
    super.key,
    required this.fontSize,
    required this.onFontSizeChanged,
    required this.letterSpacing,
    required this.onLetterSpacingChanged,
    required this.isShirorekhaSegmented,
    required this.onShirorekhaToggled,
    required this.speechRate,
    required this.onSpeechRateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceGlass,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.surfaceGlassBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Font Size Scale Control
          Row(
            children: [
              const Icon(Icons.format_size_rounded, size: 16, color: AppColors.cyanBright),
              const SizedBox(width: 6),
              Text(
                'Text Size: ${fontSize.toInt()}px',
                style: AppTypography.bodySmall(color: AppColors.textSecondary, fontSize: 12),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 100,
                child: SliderTheme(
                  data: SliderThemeData(
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                    overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                    trackHeight: 3,
                    activeTrackColor: AppColors.cyanBright,
                    inactiveTrackColor: AppColors.surfaceElevated,
                  ),
                  child: Slider(
                    value: fontSize,
                    min: 32,
                    max: 52,
                    onChanged: onFontSizeChanged,
                  ),
                ),
              ),
            ],
          ),

          // Shirorekha Micro-break Toggle Switch
          Row(
            children: [
              const Icon(Icons.auto_awesome, size: 14, color: AppColors.amberBright),
              const SizedBox(width: 6),
              Text(
                'Shirorekha Micro-breaks',
                style: AppTypography.bodySmall(color: AppColors.textSecondary, fontSize: 12),
              ),
              const SizedBox(width: 6),
              Switch(
                value: isShirorekhaSegmented,
                activeColor: AppColors.cyanBright,
                activeTrackColor: AppColors.primaryCyan.withOpacity(0.3),
                onChanged: onShirorekhaToggled,
              ),
            ],
          ),

          // Audio Speed Selector (0.75x, 1.0x, 1.25x)
          Row(
            children: [
              const Icon(Icons.speed_rounded, size: 16, color: AppColors.primaryTeal),
              const SizedBox(width: 6),
              Text(
                'TTS Speed:',
                style: AppTypography.bodySmall(color: AppColors.textSecondary, fontSize: 12),
              ),
              const SizedBox(width: 8),
              Row(
                children: [0.75, 1.0, 1.25].map((rate) {
                  final isSelected = (speechRate - rate).abs() < 0.05;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: InkWell(
                      onTap: () => onSpeechRateChanged(rate),
                      borderRadius: BorderRadius.circular(6),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryTeal.withOpacity(0.25)
                              : AppColors.surfaceElevated,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: isSelected ? AppColors.primaryTeal : Colors.transparent,
                            width: 1,
                          ),
                        ),
                        child: Text(
                          '${rate}x',
                          style: TextStyle(
                            color: isSelected ? AppColors.primaryTeal : AppColors.textMuted,
                            fontSize: 11,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
