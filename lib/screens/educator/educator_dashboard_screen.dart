import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../models/user_profile.dart';
import '../../models/assessment_metrics.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/glass_card.dart';

class EducatorDashboardScreen extends StatelessWidget {
  final UserProfile profile;
  final AssessmentMetrics metrics;
  final VoidCallback onBackToHome;
  final VoidCallback onSelectRecommendedLesson;

  const EducatorDashboardScreen({
    super.key,
    required this.profile,
    required this.metrics,
    required this.onBackToHome,
    required this.onSelectRecommendedLesson,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Navigation Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                onPressed: onBackToHome,
                                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                                    color: AppColors.textSecondary, size: 20),
                              ),
                              const SizedBox(width: 8),
                              const BrandLogo(iconSize: 26, fontSize: 20, compact: true),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.accentAmber.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.accentAmber.withOpacity(0.4)),
                            ),
                            child: Text(
                              'PARENT & EDUCATOR INSIGHTS',
                              style: AppTypography.badge(
                                  color: AppColors.amberBright, fontSize: 11),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // Student Profile Banner
                      GlassCard(
                        padding: const EdgeInsets.all(24),
                        borderRadius: 24,
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 32,
                              backgroundColor: AppColors.primaryCyan.withOpacity(0.2),
                              child: Text(
                                profile.name.substring(0, 1),
                                style: AppTypography.headingLarge(
                                  color: AppColors.cyanBright,
                                  fontSize: 28,
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        profile.name,
                                        style: AppTypography.headingMedium(
                                          color: AppColors.textPrimary,
                                          fontSize: 22,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: AppColors.surfaceElevated,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          'Level ${profile.currentLevel} • ${profile.levelTitle}',
                                          style: AppTypography.badge(
                                              color: AppColors.textSecondary, fontSize: 11),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Active Reading Goal: "${profile.currentGoal}"',
                                    style: AppTypography.bodySmall(
                                      color: AppColors.cyanBright,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Challenging Words & Analytics Row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left Column: Top Challenging Words
                          Expanded(
                            flex: 3,
                            child: GlassCard(
                              padding: const EdgeInsets.all(22),
                              borderRadius: 20,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.warning_amber_rounded,
                                              color: AppColors.accentAmber, size: 20),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Most Challenging Words',
                                            style: AppTypography.headingMedium(
                                              color: AppColors.textPrimary,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        'Based on recent sessions',
                                        style: AppTypography.bodySmall(
                                            color: AppColors.textMuted, fontSize: 11),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),

                                  _buildChallengingWordItem(
                                    rank: '1',
                                    word: 'विद्यालय',
                                    meaning: 'School',
                                    bottleneck: 'Conjunct Ligature "द्+य" + Short i matra',
                                    hesitationSec: 2.4,
                                    assistedTimes: 3,
                                  ),
                                  const SizedBox(height: 10),

                                  _buildChallengingWordItem(
                                    rank: '2',
                                    word: 'पुस्तकालय',
                                    meaning: 'Library',
                                    bottleneck: 'Conjunct Ligature "स्+त" + Short u matra',
                                    hesitationSec: 1.8,
                                    assistedTimes: 2,
                                  ),
                                  const SizedBox(height: 10),

                                  _buildChallengingWordItem(
                                    rank: '3',
                                    word: 'महत्वपूर्ण',
                                    meaning: 'Important',
                                    bottleneck: 'Triple Ligature "त्+व" + Reph "र्"',
                                    hesitationSec: 1.5,
                                    assistedTimes: 2,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(width: 20),

                          // Right Column: Recommended Practice Actions
                          Expanded(
                            flex: 2,
                            child: GlassCard(
                              padding: const EdgeInsets.all(22),
                              borderRadius: 20,
                              borderColor: AppColors.cyanBright.withOpacity(0.4),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.auto_awesome,
                                          color: AppColors.cyanBright, size: 20),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Suggested Practice',
                                        style: AppTypography.headingMedium(
                                          color: AppColors.cyanBright,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Recommended based on Aarav\'s conjunct hesitation trends:',
                                    style: AppTypography.bodySmall(
                                      color: AppColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 16),

                                  Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: AppColors.surfaceElevated,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Focus Module: "द्+य" Conjuncts',
                                          style: AppTypography.bodyMedium(
                                            color: AppColors.textPrimary,
                                            fontSize: 14,
                                          ).copyWith(fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Target words: विद्यालय, विद्यार्थी, विद्या',
                                          style: AppTypography.bodySmall(
                                            color: AppColors.textMuted,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        ElevatedButton.icon(
                                          onPressed: onSelectRecommendedLesson,
                                          icon: const Icon(Icons.play_arrow_rounded, size: 16),
                                          label: const Text('Start Focused Lesson'),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.primaryCyan,
                                            foregroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Prototype Educator Disclaimer Notice
                      GlassCard(
                        padding: const EdgeInsets.all(16),
                        borderRadius: 16,
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline, color: AppColors.textMuted, size: 18),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Prototype Educator Insights • Recommendations are generated based on local session hesitation markers and orthographic analysis rules.',
                                style: AppTypography.bodySmall(
                                  color: AppColors.textMuted,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChallengingWordItem({
    required String rank,
    required String word,
    required String meaning,
    required String bottleneck,
    required double hesitationSec,
    required int assistedTimes,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.accentAmber.withOpacity(0.18),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                rank,
                style: const TextStyle(
                  color: AppColors.amberBright,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            word,
            style: AppTypography.devanagariHero(
              color: AppColors.textPrimary,
              fontSize: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Meaning: $meaning',
                  style: AppTypography.bodySmall(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ).copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  bottleneck,
                  style: AppTypography.bodySmall(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${hesitationSec}s pause',
                style: AppTypography.badge(color: AppColors.amberBright, fontSize: 11),
              ),
              Text(
                'Assisted $assistedTimes×',
                style: AppTypography.bodySmall(color: AppColors.textMuted, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
