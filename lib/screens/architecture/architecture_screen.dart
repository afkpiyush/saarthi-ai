import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/privacy_badge.dart';

class ArchitectureScreen extends StatelessWidget {
  final VoidCallback onBackToReading;
  final VoidCallback onBackToHome;

  const ArchitectureScreen({
    super.key,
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
            bottom: -100,
            left: -100,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryCyan.withOpacity(0.08),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1040),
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
                              const PrivacyBadge(),
                              const SizedBox(width: 12),
                              ElevatedButton.icon(
                                onPressed: onBackToReading,
                                icon: const Icon(Icons.play_arrow_rounded, size: 18),
                                label: const Text('Back to Demo'),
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

                      // Screen Title
                      Text(
                        'Saarthi AI Architecture & Pipeline',
                        style: AppTypography.headingLarge(
                          color: AppColors.textPrimary,
                          fontSize: 28,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Multimodal Indic Speech Processing, Orthographic NLP & Real-Time Adaptive Feedback',
                        style: AppTypography.bodySmall(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Prototype vs Proposed Production Banner
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F1E36),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.primaryCyan.withOpacity(0.4)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline, color: AppColors.cyanBright, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Architecture Specification: Below is the dual-pipeline design from the Saarthi research report. In this hackathon prototype, models run in deterministic simulation/browser fallback mode to ensure presentation stability.',
                                style: AppTypography.bodySmall(
                                  color: AppColors.textPrimary,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Dual Pipeline Architecture (Speech Stream & Text Stream)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left Column: Streaming Audio Speech Recognition Pipeline
                          Expanded(
                            child: GlassCard(
                              padding: const EdgeInsets.all(22),
                              borderRadius: 20,
                              borderColor: AppColors.primaryCyan.withOpacity(0.35),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryCyan.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: const Icon(Icons.mic_rounded,
                                            color: AppColors.cyanBright, size: 20),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        'Voice & ASR Pipeline',
                                        style: AppTypography.headingMedium(
                                          color: AppColors.cyanBright,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 18),

                                  _buildPipelineStep(
                                    stepNum: '1',
                                    title: 'Microphone Stream (16kHz PCM)',
                                    description: 'Captures raw child speech in real-time.',
                                    tag: 'Edge Audio',
                                  ),
                                  _buildConnector(),
                                  _buildPipelineStep(
                                    stepNum: '2',
                                    title: 'Silero VAD (Voice Activity Detection)',
                                    description: 'Filters ambient noise and detects child speech onset & prolonged pauses (>1.5s).',
                                    tag: 'VAD Filter',
                                  ),
                                  _buildConnector(),
                                  _buildPipelineStep(
                                    stepNum: '3',
                                    title: 'Streaming IndicConformer ASR',
                                    description: 'Acoustic model fine-tuned on Indic speech (Hindi) emitting CTC character-level tokens.',
                                    tag: 'IndicConformer',
                                  ),
                                  _buildConnector(),
                                  _buildPipelineStep(
                                    stepNum: '4',
                                    title: 'Forced Alignment & Hesitation Detector',
                                    description: 'Aligns spoken phonemes with expected text; flags hesitation/mispronunciation on "विद्यालय".',
                                    tag: 'CTC Alignment',
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(width: 20),

                          // Right Column: IndicBERT & Adaptive Intervention Pipeline
                          Expanded(
                            child: GlassCard(
                              padding: const EdgeInsets.all(22),
                              borderRadius: 20,
                              borderColor: AppColors.accentAmber.withOpacity(0.35),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: AppColors.accentAmber.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: const Icon(Icons.auto_stories_rounded,
                                            color: AppColors.amberBright, size: 20),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        'NLP & Adaptive Engine',
                                        style: AppTypography.headingMedium(
                                          color: AppColors.amberBright,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 18),

                                  _buildPipelineStep(
                                    stepNum: '1',
                                    title: 'IndicBERT Orthographic Analysis',
                                    description: 'Pre-computes grapheme complexity, conjunct density (द्+य), and matra inversions.',
                                    tag: 'IndicBERT',
                                    accentColor: AppColors.amberBright,
                                  ),
                                  _buildConnector(),
                                  _buildPipelineStep(
                                    stepNum: '2',
                                    title: 'Adaptive Shirorekha Engine',
                                    description: 'Dynamically segments headline into syllable micro-breaks: "वि · द्या · ल · य".',
                                    tag: 'Typography UI',
                                    accentColor: AppColors.amberBright,
                                  ),
                                  _buildConnector(),
                                  _buildPipelineStep(
                                    stepNum: '3',
                                    title: 'Indic-Parler TTS Audio Synthesis',
                                    description: 'Generates 24kHz multi-speaker Hindi phonetic guidance on demand for syllables & words.',
                                    tag: 'Indic-Parler',
                                    accentColor: AppColors.amberBright,
                                  ),
                                  _buildConnector(),
                                  _buildPipelineStep(
                                    stepNum: '4',
                                    title: 'Gamification & DALI Tracker',
                                    description: 'Awards +10 points on independent decoding retry; updates CWPM & foundational fluency metrics.',
                                    tag: 'DALI / NIPUN',
                                    accentColor: AppColors.amberBright,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Edge Privacy & Security Architecture Box
                      GlassCard(
                        padding: const EdgeInsets.all(22),
                        borderRadius: 20,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.primaryTeal.withOpacity(0.18),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.lock_outline_rounded,
                                  color: AppColors.primaryTeal, size: 24),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Privacy-First Edge Inference Design',
                                    style: AppTypography.headingMedium(
                                      color: AppColors.textPrimary,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Proposed edge-inference architecture: The complete voice analysis pipeline (Silero VAD & 4-bit INT quantized IndicConformer) is architected to run directly on the learner\'s local hardware. No raw child voice recordings are persisted or transmitted across public networks.',
                                    style: AppTypography.bodySmall(
                                      color: AppColors.textMuted,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 36),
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

  Widget _buildPipelineStep({
    required String stepNum,
    required String title,
    required String description,
    required String tag,
    Color accentColor = AppColors.cyanBright,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.surfaceGlassBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                stepNum,
                style: TextStyle(
                  color: accentColor,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: AppTypography.bodyMedium(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                      ).copyWith(fontWeight: FontWeight.w600),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          color: accentColor,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: AppTypography.bodySmall(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConnector() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 22),
      height: 12,
      width: 2,
      color: AppColors.surfaceGlassBorder,
    );
  }
}
