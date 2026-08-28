import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../models/word_token.dart';
import '../../../models/reading_session.dart';

class ReadingCanvas extends StatelessWidget {
  final DemoSentence sentence;
  final int activeWordIndex;
  final bool isAdaptedMode;
  final Function(HindiWordToken token, int index) onWordTap;

  const ReadingCanvas({
    super.key,
    required this.sentence,
    required this.activeWordIndex,
    required this.isAdaptedMode,
    required this.onWordTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 820),
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
      decoration: BoxDecoration(
        color: AppColors.surfaceGlass,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isAdaptedMode ? AppColors.cyanBright.withOpacity(0.6) : AppColors.surfaceGlassBorder,
          width: isAdaptedMode ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isAdaptedMode ? AppColors.cyanGlow.withOpacity(0.2) : Colors.black26,
            blurRadius: isAdaptedMode ? 32 : 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Mode Indicator Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  sentence.level,
                  style: AppTypography.bodySmall(
                    color: AppColors.textMuted,
                    fontSize: 12,
                  ),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: isAdaptedMode
                      ? AppColors.primaryCyan.withOpacity(0.2)
                      : AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isAdaptedMode ? AppColors.cyanBright : AppColors.surfaceGlassBorder,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isAdaptedMode ? Icons.auto_awesome : Icons.menu_book_rounded,
                      size: 14,
                      color: isAdaptedMode ? AppColors.cyanBright : AppColors.textSecondary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isAdaptedMode ? 'Saarthi Adaptive Reading' : 'Normal Reading',
                      style: AppTypography.badge(
                        color: isAdaptedMode ? AppColors.cyanBright : AppColors.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Main Hindi Devanagari Text Sentence
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 20,
            children: List.generate(sentence.tokens.length, (index) {
              final token = sentence.tokens[index];
              final isCurrent = index == activeWordIndex;
              final isTarget = token.isComplexTarget;

              if (isTarget && isAdaptedMode) {
                // Adaptive breakdown of "विद्यालय" -> "वि · द्या · ल · य"
                return _buildAdaptedToken(token);
              }

              return _buildStandardToken(token, isCurrent, index);
            }),
          ),

          const SizedBox(height: 28),

          // English Translation Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated.withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Translation: "${sentence.translation}"',
              style: AppTypography.bodySmall(
                color: AppColors.textMuted,
                fontSize: 13,
              ).copyWith(fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdaptedToken(HindiWordToken token) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primaryCyan.withOpacity(0.12),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.cyanBright, width: 2),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cyanGlow,
            blurRadius: 16,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ...List.generate(token.syllables.length, (sIdx) {
            final s = token.syllables[sIdx];
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: s.color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: s.color.withOpacity(0.5), width: 1),
                  ),
                  child: Text(
                    s.text,
                    style: AppTypography.devanagariAdapted(
                      color: s.color,
                      fontSize: 38,
                    ),
                  ),
                ),
                if (sIdx < token.syllables.length - 1)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text(
                      '·',
                      style: TextStyle(
                        color: AppColors.cyanBright.withOpacity(0.8),
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildStandardToken(HindiWordToken token, bool isCurrent, int index) {
    Color textColor = AppColors.textDevanagari;
    Color? bgColor;
    Color borderColor = Colors.transparent;

    if (token.status == WordStatus.decoded) {
      textColor = AppColors.successEmerald;
      bgColor = AppColors.successEmerald.withOpacity(0.12);
      borderColor = AppColors.successEmerald.withOpacity(0.4);
    } else if (token.status == WordStatus.hesitated) {
      textColor = AppColors.amberBright;
      bgColor = AppColors.accentAmber.withOpacity(0.15);
      borderColor = AppColors.amberBright;
    } else if (isCurrent) {
      textColor = AppColors.cyanBright;
      bgColor = AppColors.primaryCyan.withOpacity(0.12);
      borderColor = AppColors.cyanBright.withOpacity(0.5);
    }

    return GestureDetector(
      onTap: () => onWordTap(token, index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Text(
          token.text,
          style: AppTypography.devanagariHero(
            color: textColor,
            fontSize: 38,
          ),
        ),
      ),
    );
  }
}
