import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../models/word_token.dart';
import '../../../services/tts/tts_service.dart';
import 'shirorekha_custom_painter.dart';

class AdaptiveWordCard extends StatefulWidget {
  final HindiWordToken token;
  final TtsService ttsService;
  final VoidCallback onRetryPressed;
  final bool autoPlayPrompt;

  const AdaptiveWordCard({
    super.key,
    required this.token,
    required this.ttsService,
    required this.onRetryPressed,
    this.autoPlayPrompt = false,
  });

  @override
  State<AdaptiveWordCard> createState() => _AdaptiveWordCardState();
}

class _AdaptiveWordCardState extends State<AdaptiveWordCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;
  int? _activeSyllableIndex;
  bool _isSpeakingFullWord = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutBack,
    );
    _animController.forward();

    if (widget.autoPlayPrompt) {
      Future.delayed(const Duration(milliseconds: 400), () {
        _playFullWord();
      });
    }
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _playSyllable(int index, SyllableInfo syllable) async {
    setState(() {
      _activeSyllableIndex = index;
    });
    await widget.ttsService.speakSyllable(
      syllable.text,
      phonemeEn: syllable.phonemeEn,
    );
    if (mounted) {
      setState(() {
        _activeSyllableIndex = null;
      });
    }
  }

  Future<void> _playFullWord() async {
    setState(() {
      _isSpeakingFullWord = true;
    });
    await widget.ttsService.speakWord(widget.token.cleanText);
    if (mounted) {
      setState(() {
        _isSpeakingFullWord = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: const Color(0xFF0F1B30),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.primaryCyan, width: 2),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryCyan.withOpacity(0.25),
              blurRadius: 30,
              spreadRadius: 2,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header: Saarthi Adaptive Scaffolding Badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.accentAmber.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.auto_awesome,
                        color: AppColors.amberBright,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Saarthi Adaptive Scaffolding',
                      style: AppTypography.headingMedium(
                        color: AppColors.amberBright,
                        fontSize: 14,
                      ).copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryCyan.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.primaryCyan.withOpacity(0.4),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    'Need a little help? थोड़ी मदद चाहिए?',
                    style: AppTypography.bodySmall(
                      color: AppColors.cyanBright,
                      fontSize: 11,
                    ).copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Shirorekha Micro-break Visualizer
            const ShirorekhaVisualizer(isAdapted: true),

            const SizedBox(height: 20),

            // Syllable Breakdown Grid: वि · द्या · ल · य
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: List.generate(widget.token.syllables.length, (index) {
                final syllable = widget.token.syllables[index];
                final isPlaying = _activeSyllableIndex == index;

                return GestureDetector(
                  onTap: () => _playSyllable(index, syllable),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isPlaying
                          ? syllable.color.withOpacity(0.3)
                          : const Color(0xFF162544),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isPlaying ? syllable.color : syllable.color.withOpacity(0.6),
                        width: isPlaying ? 2.5 : 1.5,
                      ),
                      boxShadow: isPlaying
                          ? [
                              BoxShadow(
                                color: syllable.color.withOpacity(0.4),
                                blurRadius: 16,
                                spreadRadius: 2,
                              ),
                            ]
                          : [],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Devanagari Syllable
                        Text(
                          syllable.text,
                          style: AppTypography.devanagariSyllable(
                            color: syllable.color,
                            fontSize: 34,
                          ),
                        ),
                        const SizedBox(height: 4),
                        // English Phoneme Pronunciation
                        Text(
                          syllable.phonemeEn,
                          style: AppTypography.badge(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        // Mini Audio Tap Icon
                        Icon(
                          isPlaying ? Icons.volume_up : Icons.volume_down_outlined,
                          size: 14,
                          color: isPlaying ? syllable.color : AppColors.textMuted,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 14),

            // Matra & Conjunct Insight Note
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.surfaceElevated.withOpacity(0.6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.info_outline, size: 14, color: AppColors.cyanBright),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Ligature: "द्" + "य" = "द्य" (Dya)  •  Meaning: School / पाठशाला',
                      style: AppTypography.bodySmall(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Action Row: [ 🔊 Hear Full Word ] and [ 🔄 Try It Again! ]
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Hear Full Word CTA
                OutlinedButton.icon(
                  onPressed: _playFullWord,
                  icon: Icon(
                    _isSpeakingFullWord ? Icons.volume_up : Icons.headphones_rounded,
                    color: AppColors.cyanBright,
                    size: 18,
                  ),
                  label: Text(
                    'Hear Word / उच्चारण सुनें',
                    style: AppTypography.buttonText(
                      color: AppColors.cyanBright,
                      fontSize: 14,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primaryCyan, width: 1.5),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                // Try It Again (Primary Encouraging CTA)
                ElevatedButton.icon(
                  onPressed: widget.onRetryPressed,
                  icon: const Icon(Icons.mic_rounded, color: Colors.white, size: 20),
                  label: Text(
                    'Try it again! अब आप बोलिए!',
                    style: AppTypography.buttonText(
                      color: Colors.white,
                      fontSize: 14,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentAmber,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    elevation: 6,
                    shadowColor: AppColors.accentAmber.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
