import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/glass_card.dart';

class PrivacyCenterScreen extends StatelessWidget {
  final VoidCallback onBackToHome;

  const PrivacyCenterScreen({
    super.key,
    required this.onBackToHome,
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
                  constraints: const BoxConstraints(maxWidth: 960),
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
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.primaryTeal.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'PRIVACY CENTER',
                              style: AppTypography.badge(
                                  color: AppColors.primaryTeal, fontSize: 11),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      Text(
                        'Privacy-First Edge Inference Design',
                        style: AppTypography.headingLarge(
                          color: AppColors.textPrimary,
                          fontSize: 28,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Child Voice Protection Architecture & Data Minimization Policy',
                        style: AppTypography.bodySmall(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Edge Workflow Card
                      GlassCard(
                        padding: const EdgeInsets.all(24),
                        borderRadius: 24,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryTeal.withOpacity(0.2),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.shield_rounded,
                                      color: AppColors.primaryTeal, size: 24),
                                ),
                                const SizedBox(width: 14),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Proposed Local Edge-Inference Architecture',
                                      style: AppTypography.headingMedium(
                                        color: AppColors.textPrimary,
                                        fontSize: 18,
                                      ),
                                    ),
                                    Text(
                                      'Raw audio never leaves the learner\'s physical device',
                                      style: AppTypography.bodySmall(
                                        color: AppColors.textMuted,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            _buildPrivacyRule(
                              title: '1. On-Device Voice Activity Detection (Silero VAD)',
                              description: 'Audio input is filtered locally on device to segment speech onset. Silent gaps are immediately discarded.',
                            ),
                            const SizedBox(height: 12),

                            _buildPrivacyRule(
                              title: '2. 4-bit Quantized IndicConformer Inference',
                              description: 'Voice recognition runs on local device hardware using quantized neural weights. No raw PCM stream is uploaded to cloud servers.',
                            ),
                            const SizedBox(height: 12),

                            _buildPrivacyRule(
                              title: '3. Zero PII & Voice Retention Policy',
                              description: 'Child voice telemetry is processed transiently in volatile RAM and deleted immediately after forced alignment evaluation.',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Notice Box
                      GlassCard(
                        padding: const EdgeInsets.all(16),
                        borderRadius: 16,
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline, color: AppColors.primaryTeal, size: 18),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Proposed Privacy Architecture • This specification outlines Saarthi\'s edge privacy strategy. This prototype simulates local ASR pipeline execution and does not store audio.',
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

  Widget _buildPrivacyRule({required String title, required String description}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.bodyMedium(
              color: AppColors.textPrimary,
              fontSize: 14,
            ).copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: AppTypography.bodySmall(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
