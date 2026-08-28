import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../models/assessment_metrics.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/privacy_badge.dart';

class ProgressDashboardScreen extends StatelessWidget {
  final AssessmentMetrics metrics;
  final VoidCallback onBackToReading;
  final VoidCallback onBackToHome;

  const ProgressDashboardScreen({
    super.key,
    required this.metrics,
    required this.onBackToReading,
    required this.onBackToHome,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background ambient gradient
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryCyan.withOpacity(0.1),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Navigation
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
                          Row(
                            children: [
                              const PrivacyBadge(compact: true),
                              const SizedBox(width: 12),
                              ElevatedButton.icon(
                                onPressed: onBackToReading,
                                icon: const Icon(Icons.menu_book_rounded, size: 16),
                                label: const Text('Back to Reading'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryCyan,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // Screen Title & Framework Notice
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Learner Progress & Analytics',
                                style: AppTypography.headingLarge(
                                  color: AppColors.textPrimary,
                                  fontSize: 28,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'DALI-Aligned Assessment Framework & NIPUN Bharat Foundational Literacy',
                                style: AppTypography.bodySmall(
                                  color: AppColors.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceElevated,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.surfaceGlassBorder),
                            ),
                            child: Text(
                              'Tracked Evaluation Metrics',
                              style: AppTypography.badge(color: AppColors.cyanBright, fontSize: 11),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // 4 Summary Metrics Cards
                      Row(
                        children: [
                          // CWPM (NIPUN Bharat)
                          Expanded(
                            child: _buildMetricCard(
                              title: 'Reading Fluency',
                              value: '${metrics.cwpm} CWPM',
                              subtitle: 'Benchmark: 35–45 CWPM (Grade 3)',
                              icon: Icons.speed_rounded,
                              accentColor: AppColors.cyanBright,
                            ),
                          ),
                          const SizedBox(width: 14),

                          // Independent Reads Ratio
                          Expanded(
                            child: _buildMetricCard(
                              title: 'Independent Reads',
                              value: '${(metrics.independentRatio * 100).toInt()}%',
                              subtitle:
                                  '${metrics.independentReadsCount} independent / ${metrics.assistedReadsCount} assisted',
                              icon: Icons.military_tech_rounded,
                              accentColor: AppColors.accentAmber,
                            ),
                          ),
                          const SizedBox(width: 14),

                          // Words Practiced
                          Expanded(
                            child: _buildMetricCard(
                              title: 'Total Words Practiced',
                              value: '${metrics.totalWordsPracticed}',
                              subtitle: 'Devanagari script vocabulary',
                              icon: Icons.menu_book_rounded,
                              accentColor: AppColors.primaryTeal,
                            ),
                          ),
                          const SizedBox(width: 14),

                          // Reading Streak
                          Expanded(
                            child: _buildMetricCard(
                              title: 'Active Streak',
                              value: '${metrics.readingStreakDays} Days 🔥',
                              subtitle: '${metrics.readingPoints} Total Reading Points',
                              icon: Icons.local_fire_department_rounded,
                              accentColor: AppColors.warningOrange,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // DALI Framework 4 Core Dimensions
                      GlassCard(
                        padding: const EdgeInsets.all(24),
                        borderRadius: 24,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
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
                                          color: AppColors.cyanBright, size: 20),
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'DALI-Aligned Diagnostic Dimensions',
                                          style: AppTypography.headingMedium(
                                            color: AppColors.textPrimary,
                                            fontSize: 18,
                                          ),
                                        ),
                                        Text(
                                          'Dyslexia Assessment for Languages of India tracking framework',
                                          style: AppTypography.bodySmall(
                                            color: AppColors.textMuted,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryCyan.withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'DALI COMPLIANT',
                                    style: AppTypography.badge(
                                      color: AppColors.cyanBright,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),

                            // Progress bars for 4 dimensions
                            _buildDaliProgressBar(
                              label: 'Phonological Awareness (ध्वन्यात्मक जागरूकता)',
                              description: 'Syllable segmentation & phoneme blending capability',
                              score: metrics.phonologicalAwareness,
                              color: AppColors.syllable1,
                            ),
                            const SizedBox(height: 16),

                            _buildDaliProgressBar(
                              label: 'Decoding & Fluency (अक्षर-ध्वनि डिकोडिंग)',
                              description: 'Accuracy and latency across Indic conjunct clusters',
                              score: metrics.decodingFluency,
                              color: AppColors.syllable2,
                            ),
                            const SizedBox(height: 16),

                            _buildDaliProgressBar(
                              label: 'Rapid Automized Naming - RAN (त्वरित नामकरण)',
                              description: 'Speed of lexical access for Devanagari graphemes',
                              score: metrics.rapidNaming,
                              color: AppColors.syllable3,
                            ),
                            const SizedBox(height: 16),

                            _buildDaliProgressBar(
                              label: 'Reading Comprehension (पठन बोध)',
                              description: 'Contextual retention and semantic understanding',
                              score: metrics.comprehension,
                              color: AppColors.syllable4,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Positive Reinforcement Philosophy & Important Disclaimer Notice
                      GlassCard(
                        padding: const EdgeInsets.all(18),
                        borderRadius: 16,
                        backgroundColor: const Color(0xFF0D172A),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.info_outline, color: AppColors.primaryCyan, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Positive Reinforcement & Evaluation Disclaimer',
                                    style: AppTypography.headingMedium(
                                      color: AppColors.textPrimary,
                                      fontSize: 13,
                                    ).copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Saarthi prioritizes encouraging active decoding attempts and gives stronger weight to independent reading. Metrics displayed here represent tracked developmental indicators within the DALI framework and should not be construed as clinical diagnosis or measured medical outcomes.',
                                    style: AppTypography.bodySmall(
                                      color: AppColors.textMuted,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),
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

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color accentColor,
  }) {
    return GlassCard(
      padding: const EdgeInsets.all(18),
      borderRadius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppTypography.bodySmall(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ).copyWith(fontWeight: FontWeight.w600),
              ),
              Icon(icon, color: accentColor, size: 18),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: AppTypography.headingLarge(
              color: AppColors.textPrimary,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: AppTypography.bodySmall(
              color: AppColors.textMuted,
              fontSize: 11,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildDaliProgressBar({
    required String label,
    required String description,
    required double score,
    required Color color,
  }) {
    final percentage = (score * 100).toInt();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.bodyMedium(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                  ).copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  description,
                  style: AppTypography.bodySmall(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            Text(
              '$percentage%',
              style: AppTypography.headingMedium(
                color: color,
                fontSize: 16,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: score,
            minHeight: 8,
            backgroundColor: const Color(0xFF1E293B),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}
