import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/glass_card.dart';

class AccessibilityScreen extends StatefulWidget {
  final VoidCallback onBackToHome;

  const AccessibilityScreen({
    super.key,
    required this.onBackToHome,
  });

  @override
  State<AccessibilityScreen> createState() => _AccessibilityScreenState();
}

class _AccessibilityScreenState extends State<AccessibilityScreen> {
  bool _highContrastMode = false;
  bool _reducedMotion = false;
  bool _audioFirstAssistance = true;
  double _fontScaleFactor = 1.0;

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
                                onPressed: widget.onBackToHome,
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
                              color: AppColors.primaryCyan.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'ACCESSIBILITY SETTINGS',
                              style: AppTypography.badge(
                                  color: AppColors.cyanBright, fontSize: 11),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      Text(
                        'Learner Accessibility & Visual Comfort',
                        style: AppTypography.headingLarge(
                          color: AppColors.textPrimary,
                          fontSize: 28,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Customize Devanagari typography, audio assistance, and motion settings for dyslexic learners',
                        style: AppTypography.bodySmall(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 24),

                      GlassCard(
                        padding: const EdgeInsets.all(22),
                        borderRadius: 20,
                        child: Column(
                          children: [
                            // Font Scale Factor Slider
                            _buildSettingRow(
                              icon: Icons.text_fields_rounded,
                              title: 'Global Font Scaling',
                              subtitle: 'Increase Devanagari text size across all reading screens',
                              trailing: Row(
                                children: [
                                  Text(
                                    '${(_fontScaleFactor * 100).toInt()}%',
                                    style: AppTypography.badge(
                                        color: AppColors.cyanBright, fontSize: 12),
                                  ),
                                  const SizedBox(width: 10),
                                  SizedBox(
                                    width: 120,
                                    child: Slider(
                                      value: _fontScaleFactor,
                                      min: 0.9,
                                      max: 1.4,
                                      onChanged: (val) =>
                                          setState(() => _fontScaleFactor = val),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(color: Color(0x2238BDF8), height: 28),

                            // High Contrast Mode Toggle
                            _buildSettingRow(
                              icon: Icons.contrast_rounded,
                              title: 'High-Contrast Dyslexia Palette',
                              subtitle: 'Enhance syllable color badges and text outlines',
                              trailing: Switch(
                                value: _highContrastMode,
                                activeColor: AppColors.cyanBright,
                                onChanged: (val) => setState(() => _highContrastMode = val),
                              ),
                            ),
                            const Divider(color: Color(0x2238BDF8), height: 28),

                            // Reduced Motion Toggle
                            _buildSettingRow(
                              icon: Icons.motion_photos_off_rounded,
                              title: 'Reduced Motion',
                              subtitle: 'Minimize background gradient pulses and wave transitions',
                              trailing: Switch(
                                value: _reducedMotion,
                                activeColor: AppColors.cyanBright,
                                onChanged: (val) => setState(() => _reducedMotion = val),
                              ),
                            ),
                            const Divider(color: Color(0x2238BDF8), height: 28),

                            // Audio-First Assistance Toggle
                            _buildSettingRow(
                              icon: Icons.volume_up_rounded,
                              title: 'Audio-First Assistance',
                              subtitle: 'Automatically play TTS audio when syllable breakdown opens',
                              trailing: Switch(
                                value: _audioFirstAssistance,
                                activeColor: AppColors.cyanBright,
                                onChanged: (val) =>
                                    setState(() => _audioFirstAssistance = val),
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

  Widget _buildSettingRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.cyanBright, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.bodyMedium(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ).copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                subtitle,
                style: AppTypography.bodySmall(
                  color: AppColors.textMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        trailing,
      ],
    );
  }
}
