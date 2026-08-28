import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/demo_data.dart';
import '../../models/word_token.dart';
import '../../models/reading_session.dart';
import '../../models/reading_lesson.dart';
import '../../models/assessment_metrics.dart';
import '../../models/word_analysis.dart';
import '../../services/speech/speech_recognition_service.dart';
import '../../services/speech/real_speech_service.dart';
import '../../services/tts/tts_service.dart';
import '../../services/tts/indic_parler_adapter.dart';
import '../../services/analysis/difficulty_service.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/privacy_badge.dart';
import '../../widgets/system_status_indicator.dart';
import '../../widgets/demo_control_bar.dart';
import 'widgets/reading_canvas.dart';
import 'widgets/ai_insight_hud.dart';
import 'widgets/ai_explainability_card.dart';
import 'widgets/adaptive_typography_bar.dart';
import 'widgets/audio_waveform_visualizer.dart';
import 'widgets/adaptive_word_card.dart';
import 'widgets/reward_overlay.dart';

class ReadingScreen extends StatefulWidget {
  final ReadingLesson activeLesson;
  final VoidCallback onBackToHome;
  final VoidCallback onOpenLessonSelection;
  final VoidCallback onOpenProgress;
  final VoidCallback onOpenArchitecture;
  final AssessmentMetrics initialMetrics;
  final Function(AssessmentMetrics updated) onUpdateMetrics;

  const ReadingScreen({
    super.key,
    required this.activeLesson,
    required this.onBackToHome,
    required this.onOpenLessonSelection,
    required this.onOpenProgress,
    required this.onOpenArchitecture,
    required this.initialMetrics,
    required this.onUpdateMetrics,
  });

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  late DemoSentence _sentence;
  late SpeechRecognitionService _speechService;
  late TtsService _ttsService;

  ReadingFlowState _flowState = ReadingFlowState.initial;
  int _activeWordIndex = 0;
  bool _isAdaptedMode = false;
  double _audioLevel = 0.0;
  String _streamingTranscript = '';
  late AssessmentMetrics _metrics;

  // Typography & Audio Controls
  double _fontSize = 38.0;
  double _letterSpacing = 1.8;
  bool _isShirorekhaSegmented = true;
  double _speechRate = 0.85;

  // Demo Control Bar State
  DemoScenario _activeScenario = DemoScenario.scenarioC; // Scenario C is Hero Demo
  WordAnalysis? _currentAnalysis;

  StreamSubscription? _speechEventSub;
  StreamSubscription? _audioLevelSub;
  Timer? _autoDemoTimer;
  int _autoDemoStep = 0;
  bool _isAutoDemoRunning = false;

  @override
  void initState() {
    super.initState();
    _sentence = widget.activeLesson.sentence;
    _speechService = RealSpeechRecognitionService();
    _ttsService = IndicParlerAdapter();
    _metrics = widget.initialMetrics;

    _audioLevelSub = _speechService.audioLevelStream.listen((level) {
      if (mounted) setState(() => _audioLevel = level);
    });

    _speechEventSub = _speechService.eventStream.listen((event) {
      if (!mounted) return;
      setState(() {
        _streamingTranscript = event.partialTranscript;
        _activeWordIndex = event.wordIndex;
      });

      if (event.isHesitationDetected) {
        _handleHesitationOrMismatchDetected();
      } else if (event.wordIndex >= _sentence.tokens.length - 1) {
        _handleReadingCompleted();
      }
    });
  }

  @override
  void didUpdateWidget(covariant ReadingScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activeLesson.id != widget.activeLesson.id) {
      setState(() {
        _sentence = widget.activeLesson.sentence;
        _resetToInitialState();
      });
    }
  }

  @override
  void dispose() {
    _autoDemoTimer?.cancel();
    _speechEventSub?.cancel();
    _audioLevelSub?.cancel();
    _speechService.dispose();
    super.dispose();
  }

  // --- Core Flow Handlers ---

  void _startInitialReading() {
    setState(() {
      _flowState = ReadingFlowState.listening;
      _activeWordIndex = 0;
      _isAdaptedMode = false;
      _streamingTranscript = '';
      _sentence.tokens[0].status = WordStatus.reading;
    });

    final shouldSimulate = _activeScenario != DemoScenario.scenarioA;

    _speechService.startListening(
      targetSentence: _sentence.fullText,
      simulateHesitationOnTarget: shouldSimulate,
    );
  }

  void _handleHesitationOrMismatchDetected() {
    _speechService.stopListening();
    final targetWord = _sentence.tokens[0].cleanText;

    // Generate explainability analysis
    final orthographic = DifficultyAnalysisService.analyzeDevanagariWord(targetWord);
    setState(() {
      _flowState = ReadingFlowState.difficultyDetected;
      _sentence.tokens[0].status = WordStatus.hesitated;

      _currentAnalysis = WordAnalysis(
        targetWord: targetWord,
        difficultyTag: DifficultyTag.high,
        complexityScore: orthographic.complexityScore,
        detectedBottlenecks: orthographic.detectedChallenges,
        isTargetMismatch: _activeScenario == DemoScenario.scenarioC,
        expectedPhoneme: 'vɪ.d̪jaː.lə.jə',
        observedPhoneme: _activeScenario == DemoScenario.scenarioC ? 'विधालय' : 'वि... धा...',
        recommendation: orthographic.recommendation,
      );
    });

    // Dynamic morphing animation after brief delay
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        _flowState = ReadingFlowState.adapting;
        _isAdaptedMode = true;
      });

      Future.delayed(const Duration(milliseconds: 600), () {
        if (!mounted) return;
        setState(() {
          _flowState = ReadingFlowState.phoneticSupport;
        });
      });
    });
  }

  void _handleRetryReading() {
    setState(() {
      _flowState = ReadingFlowState.retrying;
      _sentence.tokens[0].status = WordStatus.reading;
    });

    _speechService.startListening(
      targetSentence: _sentence.fullText,
      simulateHesitationOnTarget: false, // Retry succeeds!
    );
  }

  void _handleReadingCompleted() {
    _speechService.stopListening();
    setState(() {
      _flowState = ReadingFlowState.decodedSuccess;
      for (var token in _sentence.tokens) {
        token.status = WordStatus.decoded;
      }
      _metrics = _metrics.copyWithReward(addedPoints: 10, addedWords: 1);
    });
    widget.onUpdateMetrics(_metrics);

    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      setState(() {
        _flowState = ReadingFlowState.rewardShown;
      });
    });
  }

  void _resetToInitialState() {
    _autoDemoTimer?.cancel();
    _speechService.stopListening();
    setState(() {
      _isAutoDemoRunning = false;
      _autoDemoStep = 0;
      _flowState = ReadingFlowState.initial;
      _activeWordIndex = 0;
      _isAdaptedMode = false;
      _audioLevel = 0.0;
      _streamingTranscript = '';
      _currentAnalysis = null;
      for (var token in _sentence.tokens) {
        token.status = WordStatus.normal;
      }
    });
  }

  // --- Automated 60s Demo Director ---

  void _start60sAutoDemo() {
    _resetToInitialState();
    setState(() => _isAutoDemoRunning = true);
    _runDemoSequenceStep(0);
  }

  void _stopAutoDemo() {
    _autoDemoTimer?.cancel();
    setState(() => _isAutoDemoRunning = false);
  }

  void _runDemoSequenceStep(int step) {
    if (!_isAutoDemoRunning || !mounted) return;

    setState(() => _autoDemoStep = step);

    switch (step) {
      case 0:
        _autoDemoTimer = Timer(const Duration(milliseconds: 1000), () {
          _runDemoSequenceStep(1);
        });
        break;
      case 1:
        _startInitialReading();
        _autoDemoTimer = Timer(const Duration(milliseconds: 2600), () {
          _runDemoSequenceStep(2);
        });
        break;
      case 2:
        _autoDemoTimer = Timer(const Duration(milliseconds: 2400), () {
          _runDemoSequenceStep(3);
        });
        break;
      case 3:
        setState(() {
          _flowState = ReadingFlowState.adapting;
          _isAdaptedMode = true;
        });
        _autoDemoTimer = Timer(const Duration(milliseconds: 1400), () {
          _runDemoSequenceStep(4);
        });
        break;
      case 4:
        setState(() {
          _flowState = ReadingFlowState.phoneticSupport;
        });
        _ttsService.speakWord(_sentence.tokens[0].cleanText, rate: _speechRate);
        _autoDemoTimer = Timer(const Duration(milliseconds: 3800), () {
          _runDemoSequenceStep(5);
        });
        break;
      case 5:
        _handleRetryReading();
        _autoDemoTimer = Timer(const Duration(milliseconds: 4000), () {
          _runDemoSequenceStep(6);
        });
        break;
      case 6:
        break;
    }
  }

  void _jumpToDemoStep(int step) {
    _autoDemoTimer?.cancel();
    setState(() {
      _isAutoDemoRunning = false;
      _autoDemoStep = step;
    });

    switch (step) {
      case 0:
        _resetToInitialState();
        break;
      case 1:
        _startInitialReading();
        break;
      case 2:
        _handleHesitationOrMismatchDetected();
        break;
      case 3:
        setState(() {
          _flowState = ReadingFlowState.adapting;
          _isAdaptedMode = true;
        });
        break;
      case 4:
        setState(() {
          _flowState = ReadingFlowState.phoneticSupport;
          _isAdaptedMode = true;
        });
        _ttsService.speakWord(_sentence.tokens[0].cleanText, rate: _speechRate);
        break;
      case 5:
        _handleRetryReading();
        break;
      case 6:
        _handleReadingCompleted();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background ambient gradient
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.3),
                radius: 1.2,
                colors: [Color(0xFF0F1E38), Color(0xFF080E1A)],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Top Navigation Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: widget.onBackToHome,
                            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                                color: AppColors.textSecondary, size: 20),
                          ),
                          const SizedBox(width: 4),
                          const BrandLogo(iconSize: 24, fontSize: 18, compact: true),
                          const SizedBox(width: 12),
                          OutlinedButton.icon(
                            onPressed: widget.onOpenLessonSelection,
                            icon: const Icon(Icons.library_books_rounded,
                                size: 14, color: AppColors.cyanBright),
                            label: Text(
                              'Passage: ${widget.activeLesson.difficultyLevel}',
                              style: AppTypography.badge(color: AppColors.cyanBright, fontSize: 11),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppColors.surfaceGlassBorder),
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const SystemStatusIndicator(),
                          const SizedBox(width: 10),
                          const PrivacyBadge(compact: true),
                          const SizedBox(width: 10),
                          // Streak badge
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.accentOrange.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '🔥 ${_metrics.readingStreakDays}d',
                              style: AppTypography.badge(
                                  color: AppColors.warningOrange, fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // AI Insight Streaming Pipeline HUD
                AiInsightHud(
                  flowState: _flowState,
                  spokenTranscript: _streamingTranscript,
                ),

                // Adaptive Typography Controls Bar
                AdaptiveTypographyBar(
                  fontSize: _fontSize,
                  onFontSizeChanged: (val) => setState(() => _fontSize = val),
                  letterSpacing: _letterSpacing,
                  onLetterSpacingChanged: (val) => setState(() => _letterSpacing = val),
                  isShirorekhaSegmented: _isShirorekhaSegmented,
                  onShirorekhaToggled: (val) => setState(() => _isShirorekhaSegmented = val),
                  speechRate: _speechRate,
                  onSpeechRateChanged: (val) {
                    setState(() => _speechRate = val);
                    _ttsService.currentSpeechRate = val;
                  },
                ),

                // Main Reading Canvas & Interactive Widgets
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 120),
                    child: Center(
                      child: Column(
                        children: [
                          const SizedBox(height: 10),

                          // Hindi Passage Reading Canvas
                          ReadingCanvas(
                            sentence: _sentence,
                            activeWordIndex: _activeWordIndex,
                            isAdaptedMode: _isAdaptedMode,
                            onWordTap: (token, index) {
                              _ttsService.speakWord(token.cleanText, rate: _speechRate);
                            },
                          ),

                          // AI Explainability Diagnostic Card (When flagged)
                          if (_currentAnalysis != null &&
                              (_flowState == ReadingFlowState.difficultyDetected ||
                                  _flowState == ReadingFlowState.adapting ||
                                  _flowState == ReadingFlowState.phoneticSupport))
                            AiExplainabilityCard(analysis: _currentAnalysis!),

                          // Adaptive Syllable Scaffolding Card
                          if (_flowState == ReadingFlowState.phoneticSupport ||
                              _flowState == ReadingFlowState.adapting)
                            AdaptiveWordCard(
                              token: _sentence.tokens[0],
                              ttsService: _ttsService,
                              onRetryPressed: _handleRetryReading,
                            )
                          else if (_flowState == ReadingFlowState.initial ||
                              _flowState == ReadingFlowState.listening ||
                              _flowState == ReadingFlowState.difficultyDetected ||
                              _flowState == ReadingFlowState.retrying)
                            AudioWaveformVisualizer(
                              isListening: _speechService.isListening,
                              audioLevel: _audioLevel,
                              label: _speechService.isListening
                                  ? 'Listening to Child Reading...'
                                  : 'START READING',
                              onMicTap: () {
                                if (_speechService.isListening) {
                                  _speechService.stopListening();
                                  setState(() => _flowState = ReadingFlowState.initial);
                                } else {
                                  _startInitialReading();
                                }
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Reward Celebration Overlay Modal
          if (_flowState == ReadingFlowState.rewardShown)
            RewardOverlay(
              metrics: _metrics,
              onContinue: _resetToInitialState,
              onViewProgress: widget.onOpenProgress,
            ),

          // Floating Demo Director (Scenario A, B, C controller)
          DemoControlBar(
            isAutoRunning: _isAutoDemoRunning,
            currentStep: _autoDemoStep,
            activeScenario: _activeScenario,
            onScenarioChanged: (sc) => setState(() {
              _activeScenario = sc;
              _resetToInitialState();
            }),
            onStartAutoDemo: _start60sAutoDemo,
            onStopAutoDemo: _stopAutoDemo,
            onJumpToStep: _jumpToDemoStep,
            onReset: _resetToInitialState,
          ),
        ],
      ),
    );
  }
}
