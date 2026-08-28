import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../models/user_profile.dart';
import '../../models/assessment_metrics.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/privacy_badge.dart';

class HomeScreen extends StatelessWidget {
  final UserProfile profile;
  final AssessmentMetrics metrics;
  final VoidCallback onStartReading;
  final VoidCallback onOpenPracticeLibrary;
  final VoidCallback onOpenProgress;
  final VoidCallback onOpenEducator;
  final VoidCallback onOpenArchitecture;
  final VoidCallback onOpenPrivacy;
  final VoidCallback onOpenAccessibility;

  const HomeScreen({
    super.key,
    required this.profile,
    required this.metrics,
    required this.onStartReading,
    required this.onOpenPracticeLibrary,
    required this.onOpenProgress,
    required this.onOpenEducator,
    required this.onOpenArchitecture,
    required this.onOpenPrivacy,
    required this.onOpenAccessibility,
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
            left: -100,
            child: Container(
              width: 420,
              height: 420,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryCyan.withOpacity(0.12),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1040),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Top Nav Bar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const BrandLogo(iconSize: 32, fontSize: 24),
                          Row(
                            children: [
                              const PrivacyBadge(),
                              const SizedBox(width: 10),
                              IconButton(
                                onPressed: onOpenAccessibility,
                                tooltip: 'Accessibility Settings',
                                icon: const Icon(Icons.accessibility_new_rounded,
                                    color: AppColors.cyanBright, size: 20),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton.icon(
                                onPressed: onOpenArchitecture,
                                icon: const Icon(Icons.hub_outlined,
                                    size: 16, color: AppColors.cyanBright),
                                label: Text(
                                  'How Saarthi Works',
                                  style: AppTypography.badge(color: AppColors.cyanBright),
                                ),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: AppColors.surfaceGlassBorder),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 36),

                      // Hero Header Card
                      GlassCard(
                        padding: const EdgeInsets.all(36),
                        borderRadius: 32,
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.primaryCyan.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                    color: AppColors.cyanBright.withOpacity(0.4), width: 1),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.auto_awesome,
                                      size: 14, color: AppColors.cyanBright),
                                  const SizedBox(width: 6),
                                  Text(
                                    'AI-Assisted Reading Coach for Dyslexic Learners',
                                    style: AppTypography.badge(
                                        color: AppColors.cyanBright, fontSize: 12),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 18),

                            Text(
                              'SAARTHI',
                              style: AppTypography.headingLarge(
                                color: AppColors.textPrimary,
                                fontSize: 52,
                              ).copyWith(fontWeight: FontWeight.w900, letterSpacing: 2),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Your AI Reading Coach',
                              style: AppTypography.headingMedium(
                                color: AppColors.cyanBright,
                                fontSize: 22,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '“Read. Listen. Learn. Grow.”',
                              style: AppTypography.bodyMedium(
                                color: AppColors.textSecondary,
                                fontSize: 15,
                              ).copyWith(fontStyle: FontStyle.italic),
                            ),

                            const SizedBox(height: 28),

                            // Primary CTA & Practice Library Button
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ElevatedButton.icon(
                                  onPressed: onStartReading,
                                  icon: const Icon(Icons.play_circle_fill_rounded,
                                      size: 26, color: Colors.white),
                                  label: Text(
                                    'START READING',
                                    style: AppTypography.buttonText(
                                      color: Colors.white,
                                      fontSize: 18,
                                    ).copyWith(fontWeight: FontWeight.w800, letterSpacing: 1.0),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primaryCyan,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 38, vertical: 18),
                                    elevation: 12,
                                    shadowColor: AppColors.primaryCyan.withOpacity(0.6),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                OutlinedButton.icon(
                                  onPressed: onOpenPracticeLibrary,
                                  icon: const Icon(Icons.library_books_rounded,
                                      size: 20, color: AppColors.amberBright),
                                  label: Text(
                                    'Practice Passages',
                                    style: AppTypography.buttonText(
                                      color: AppColors.amberBright,
                                      fontSize: 16,
                                    ),
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(
                                        color: AppColors.accentAmber, width: 1.5),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24, vertical: 18),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Learner Profile & Demo Stats Cards
                      Row(
                        children: [
                          Expanded(
                            child: GlassCard(
                              padding: const EdgeInsets.all(18),
                              borderRadius: 18,
                              child: Row(
                                children: [
                                  const Text('🔥', style: TextStyle(fontSize: 24)),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${profile.streakDays} Days',
                                        style: AppTypography.headingMedium(
                                            color: AppColors.textPrimary, fontSize: 18),
                                      ),
                                      Text('Active Streak',
                                          style: AppTypography.bodySmall(
                                              color: AppColors.textMuted, fontSize: 11)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: GlassCard(
                              padding: const EdgeInsets.all(18),
                              borderRadius: 18,
                              child: Row(
                                children: [
                                  const Icon(Icons.menu_book_rounded,
                                      color: AppColors.cyanBright, size: 24),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${profile.totalWordsPracticed}',
                                        style: AppTypography.headingMedium(
                                            color: AppColors.textPrimary, fontSize: 18),
                                      ),
                                      Text('Words Practiced',
                                          style: AppTypography.bodySmall(
                                              color: AppColors.textMuted, fontSize: 11)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: GlassCard(
                              padding: const EdgeInsets.all(18),
                              borderRadius: 18,
                              child: Row(
                                children: [
                                  const Icon(Icons.military_tech_rounded,
                                      color: AppColors.amberBright, size: 26),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Level ${profile.currentLevel}',
                                        style: AppTypography.headingMedium(
                                            color: AppColors.textPrimary, fontSize: 18),
                                      ),
                                      Text('Primary Explorer',
                                          style: AppTypography.bodySmall(
                                              color: AppColors.textMuted, fontSize: 11)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Navigation Grid (My Progress, Parent Insights, Privacy)
                      Row(
                        children: [
                          Expanded(
                            child: GlassCard(
                              onTap: onOpenProgress,
                              padding: const EdgeInsets.all(18),
                              borderRadius: 18,
                              child: Row(
                                children: [
                                  const Icon(Icons.insights_rounded,
                                      color: AppColors.primaryCyan, size: 24),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('My Progress & DALI',
                                          style: AppTypography.headingMedium(
                                              color: AppColors.textPrimary, fontSize: 15)),
                                      Text('CWPM & Fluency metrics',
                                          style: AppTypography.bodySmall(
                                              color: AppColors.textMuted, fontSize: 11)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: GlassCard(
                              onTap: onOpenEducator,
                              padding: const EdgeInsets.all(18),
                              borderRadius: 18,
                              child: Row(
                                children: [
                                  const Icon(Icons.supervisor_account_rounded,
                                      color: AppColors.amberBright, size: 24),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Parent / Educator Insights',
                                          style: AppTypography.headingMedium(
                                              color: AppColors.textPrimary, fontSize: 15)),
                                      Text('Challenging words & practice',
                                          style: AppTypography.bodySmall(
                                              color: AppColors.textMuted, fontSize: 11)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: GlassCard(
                              onTap: onOpenPrivacy,
                              padding: const EdgeInsets.all(18),
                              borderRadius: 18,
                              child: Row(
                                children: [
                                  const Icon(Icons.shield_outlined,
                                      color: AppColors.primaryTeal, size: 24),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Privacy Center',
                                          style: AppTypography.headingMedium(
                                              color: AppColors.textPrimary, fontSize: 15)),
                                      Text('Edge inference security',
                                          style: AppTypography.bodySmall(
                                              color: AppColors.textMuted, fontSize: 11)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // Demo Notice Footer
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceElevated.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Demo Environment • Profile data for ${profile.name} (Grade 3 Devanagari Learner)',
                          style: AppTypography.bodySmall(
                            color: AppColors.textMuted,
                            fontSize: 11,
                          ),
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
}
