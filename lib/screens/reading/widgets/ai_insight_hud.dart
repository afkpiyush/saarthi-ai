import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../models/reading_session.dart';

class AiInsightHud extends StatefulWidget {
  final ReadingFlowState flowState;
  final String? spokenTranscript;
  final String? difficultyReason;
  final bool isExpandedDefault;

  const AiInsightHud({
    super.key,
    required this.flowState,
    this.spokenTranscript,
    this.difficultyReason,
    this.isExpandedDefault = false,
  });

  @override
  State<AiInsightHud> createState() => _AiInsightHudState();
}

class _AiInsightHudState extends State<AiInsightHud> {
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.isExpandedDefault;
  }

  @override
  Widget build(BuildContext context) {
    String statusTitle;
    String statusSubtitle;
    Color indicatorColor;
    IconData statusIcon;

    switch (widget.flowState) {
      case ReadingFlowState.initial:
        statusTitle = 'AI Coach Ready';
        statusSubtitle = 'Silero VAD & IndicConformer ready to stream';
        indicatorColor = AppColors.primaryCyan;
        statusIcon = Icons.sensors;
        break;
      case ReadingFlowState.listening:
        statusTitle = 'Saarthi is listening & aligning...';
        statusSubtitle = 'VOICE INPUT → VAD → INDIC ASR → ALIGNMENT';
        indicatorColor = AppColors.cyanBright;
        statusIcon = Icons.graphic_eq;
        break;
      case ReadingFlowState.difficultyDetected:
        statusTitle = 'Hesitation & Conjunct Difficulty Detected';
        statusSubtitle = 'Orthographic load on "विद्यालय" (द्+य conjunct cluster)';
        indicatorColor = AppColors.accentAmber;
        statusIcon = Icons.psychology_alt_outlined;
        break;
      case ReadingFlowState.adapting:
      case ReadingFlowState.phoneticSupport:
        statusTitle = 'Saarthi Adaptive Scaffolding Active';
        statusSubtitle = 'Shirorekha micro-break + Indic-Parler TTS ready';
        indicatorColor = AppColors.primaryTeal;
        statusIcon = Icons.auto_awesome;
        break;
      case ReadingFlowState.retrying:
        statusTitle = 'Listening to retry attempt...';
        statusSubtitle = 'Evaluating phoneme decoding fluency';
        indicatorColor = AppColors.cyanBright;
        statusIcon = Icons.hearing;
        break;
      case ReadingFlowState.decodedSuccess:
      case ReadingFlowState.rewardShown:
        statusTitle = '✓ Word Decoded Successfully!';
        statusSubtitle = 'Positive reinforcement: +10 Points awarded';
        indicatorColor = AppColors.successEmerald;
        statusIcon = Icons.check_circle_outline;
        break;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceGlass,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: indicatorColor.withOpacity(0.4),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: indicatorColor.withOpacity(0.12),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Bar (Always visible)
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: indicatorColor.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      statusIcon,
                      color: indicatorColor,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              statusTitle,
                              style: AppTypography.headingMedium(
                                color: AppColors.textPrimary,
                                fontSize: 14,
                              ).copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                              decoration: BoxDecoration(
                                color: indicatorColor.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'AI INSIGHT',
                                style: TextStyle(
                                  color: indicatorColor,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          statusSubtitle,
                          style: AppTypography.bodySmall(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: AppColors.textMuted,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),

          // Expanded Pipeline Diagnostics
          if (_isExpanded)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Color(0x2238BDF8), width: 1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  // Pipeline Node Flow
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildPipelineNode('VOICE IN', Icons.mic, true),
                        _buildPipelineArrow(),
                        _buildPipelineNode('SILERO VAD', Icons.graphic_eq,
                            widget.flowState != ReadingFlowState.initial),
                        _buildPipelineArrow(),
                        _buildPipelineNode('INDIC CONFORMER', Icons.memory,
                            widget.flowState != ReadingFlowState.initial),
                        _buildPipelineArrow(),
                        _buildPipelineNode('CTC ALIGNMENT', Icons.sync_alt,
                            widget.flowState != ReadingFlowState.initial),
                        _buildPipelineArrow(),
                        _buildPipelineNode(
                            'INDICBERT SCORER',
                            Icons.auto_awesome,
                            widget.flowState == ReadingFlowState.difficultyDetected ||
                                widget.flowState == ReadingFlowState.adapting ||
                                widget.flowState == ReadingFlowState.phoneticSupport),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Spoken Transcript preview
                  if (widget.spokenTranscript != null && widget.spokenTranscript!.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceElevated,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.record_voice_over, size: 14, color: AppColors.cyanBright),
                          const SizedBox(width: 8),
                          Text(
                            'Streaming Transcript: ',
                            style: AppTypography.bodySmall(
                              color: AppColors.textMuted,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            widget.spokenTranscript!,
                            style: AppTypography.bodySmall(
                              color: AppColors.textPrimary,
                              fontSize: 12,
                            ).copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPipelineNode(String label, IconData icon, bool isActive) {
    final color = isActive ? AppColors.cyanBright : AppColors.textMuted;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryCyan.withOpacity(0.15) : AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isActive ? AppColors.primaryCyan.withOpacity(0.5) : Colors.transparent,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPipelineArrow() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: Icon(Icons.arrow_forward_ios, size: 8, color: AppColors.textMuted),
    );
  }
}
