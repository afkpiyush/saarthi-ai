import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

class AudioWaveformVisualizer extends StatefulWidget {
  final bool isListening;
  final double audioLevel; // 0.0 to 1.0
  final VoidCallback onMicTap;
  final String label;

  const AudioWaveformVisualizer({
    super.key,
    required this.isListening,
    required this.audioLevel,
    required this.onMicTap,
    this.label = 'START READING',
  });

  @override
  State<AudioWaveformVisualizer> createState() => _AudioWaveformVisualizerState();
}

class _AudioWaveformVisualizerState extends State<AudioWaveformVisualizer>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Waveform Bar Animation
        if (widget.isListening)
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: List.generate(24, (index) {
                    final phase = (index / 24) * 2 * pi;
                    final animatedHeight = (sin(_pulseController.value * 2 * pi + phase).abs() *
                                32 *
                                widget.audioLevel +
                            6)
                        .clamp(4.0, 42.0);

                    final isCenter = (index >= 8 && index <= 15);
                    final barColor = isCenter
                        ? AppColors.cyanBright
                        : AppColors.primaryCyan.withOpacity(0.5);

                    return Container(
                      width: 4,
                      height: animatedHeight,
                      margin: const EdgeInsets.symmetric(horizontal: 2.5),
                      decoration: BoxDecoration(
                        color: barColor,
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: isCenter
                            ? [
                                BoxShadow(
                                  color: AppColors.cyanGlow,
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                ),
                              ]
                            : null,
                      ),
                    );
                  }),
                );
              },
            ),
          )
        else
          const SizedBox(height: 48),

        const SizedBox(height: 12),

        // Glowing Microphone Action Button
        GestureDetector(
          onTap: widget.onMicTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            decoration: BoxDecoration(
              gradient: widget.isListening
                  ? const LinearGradient(
                      colors: [Color(0xFF06B6D4), Color(0xFF2563EB)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : const LinearGradient(
                      colors: [Color(0xFF0284C7), Color(0xFF0EA5E9)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
              borderRadius: BorderRadius.circular(100),
              boxShadow: [
                BoxShadow(
                  color: widget.isListening
                      ? AppColors.primaryCyan.withOpacity(0.55)
                      : AppColors.primaryCyan.withOpacity(0.25),
                  blurRadius: widget.isListening ? 26 : 14,
                  spreadRadius: widget.isListening ? 4 : 1,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Icon(
                    widget.isListening ? Icons.mic_rounded : Icons.mic_none_rounded,
                    key: ValueKey(widget.isListening),
                    color: Colors.white,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  widget.label,
                  style: AppTypography.buttonText(
                    color: Colors.white,
                    fontSize: 17,
                  ).copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 10),

        // Subtle AI Status Text
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: widget.isListening ? AppColors.cyanBright : AppColors.textMuted,
                shape: BoxShape.circle,
                boxShadow: widget.isListening
                    ? const [
                        BoxShadow(
                          color: AppColors.cyanBright,
                          blurRadius: 6,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              widget.isListening
                  ? '● Saarthi is listening in real-time...'
                  : 'Tap to begin voice reading session',
              style: AppTypography.bodySmall(
                color: widget.isListening ? AppColors.cyanBright : AppColors.textMuted,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
