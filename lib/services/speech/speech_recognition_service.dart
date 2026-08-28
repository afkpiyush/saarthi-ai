import 'dart:async';

/// Speech Recognition Pipeline Event
class SpeechRecognitionEvent {
  final String partialTranscript;
  final String currentWord;
  final int wordIndex;
  final double confidence;
  final bool isHesitationDetected;
  final double hesitationDurationSeconds;
  final double audioLevel; // 0.0 - 1.0 for waveform animation

  const SpeechRecognitionEvent({
    required this.partialTranscript,
    required this.currentWord,
    required this.wordIndex,
    this.confidence = 0.95,
    this.isHesitationDetected = false,
    this.hesitationDurationSeconds = 0.0,
    this.audioLevel = 0.5,
  });
}

/// Abstract Speech Recognition Interface
/// Allows seamless hot-swapping between:
/// 1. MockSpeechRecognitionService (Deterministic hackathon demo mode)
/// 2. IndicConformerStreamingService (Proposed production architecture)
/// 3. WebSpeechRecognitionService (Browser Web Speech API)
abstract class SpeechRecognitionService {
  Stream<SpeechRecognitionEvent> get eventStream;
  Stream<double> get audioLevelStream;
  bool get isListening;

  Future<void> startListening({
    required String targetSentence,
    required bool simulateHesitationOnTarget,
  });

  Future<void> stopListening();
  void dispose();
}
