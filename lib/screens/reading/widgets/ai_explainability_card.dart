import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../models/word_analysis.dart';

class AiExplainabilityCard extends StatelessWidget {
  final WordAnalysis analysis;
  final VoidCallback? onClose;

  const AiExplainabilityCard({
    super.key,
    required this.analysis,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF0F1E38),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: analysis.difficultyTag == DifficultyTag.high
              ? AppColors.accentAmber
              : AppColors.primaryCyan,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.primaryCyan.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.psychology_rounded,
                        color: AppColors.cyanBright, size: 18),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'WHY WAS THIS WORD FLAGGED?',
                    style: AppTypography.badge(
                      color: AppColors.cyanBright,
                      fontSize: 12,
                    ).copyWith(fontWeight: FontWeight.w800, letterSpacing: 0.8),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: analysis.difficultyTag == DifficultyTag.high
                      ? AppColors.accentAmber.withOpacity(0.2)
                      : AppColors.primaryCyan.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'DIFFICULTY: ${analysis.difficultyLabel}',
                  style: TextStyle(
                    color: analysis.difficultyTag == DifficultyTag.high
                        ? AppColors.amberBright
                        : AppColors.cyanBright,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Diagnostic Target Word & Mismatch Detail
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Target Word: "${analysis.targetWord}"',
                      style: AppTypography.bodyMedium(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                      ).copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Complexity Score: ${(analysis.complexityScore * 100).toInt()}%',
                      style: AppTypography.bodySmall(
                        color: AppColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                if (analysis.isTargetMismatch) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.compare_arrows_rounded,
                          size: 14, color: AppColors.warningOrange),
                      const SizedBox(width: 6),
                      Text(
                        'Expected: /d̪jaː/ ("${analysis.targetWord}")  •  Spoken: /d̪ʱaː/ ("${analysis.observedPhoneme.isEmpty ? 'विधालय' : analysis.observedPhoneme}")',
                        style: AppTypography.bodySmall(
                          color: AppColors.warningOrange,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Detected Orthographic Bottlenecks List
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(analysis.detectedBottlenecks.length, (index) {
              final challenge = analysis.detectedBottlenecks[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_outline_rounded,
                        size: 12, color: AppColors.primaryTeal),
                    const SizedBox(width: 6),
                    Text(
                      challenge,
                      style: AppTypography.bodySmall(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),

          const SizedBox(height: 8),

          // Prototype Notice
          Text(
            'Prototype difficulty model • Aligned with IndicBERT grapheme density & forced alignment metrics',
            style: AppTypography.bodySmall(
              color: AppColors.textMuted,
              fontSize: 10,
            ).copyWith(fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }
}
