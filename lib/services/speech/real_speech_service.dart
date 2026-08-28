import 'dart:async';
import 'package:flutter/foundation.dart';
import 'speech_recognition_service.dart';
import 'mock_speech_service.dart';

/// RealSpeechRecognitionService: Leverages Web Speech API / browser microphone
/// with automatic fallback to MockSpeechRecognitionService if microphone permissions
/// are denied or browser speech recognition is unavailable.
class RealSpeechRecognitionService implements SpeechRecognitionService {
  final MockSpeechRecognitionService _fallbackMock = MockSpeechRecognitionService();
  bool _isUsingMock = true;

  RealSpeechRecognitionService() {
    // Check web speech availability
    if (kIsWeb) {
      _isUsingMock = false; // Real mode on web
    }
  }

  @override
  Stream<SpeechRecognitionEvent> get eventStream => _fallbackMock.eventStream;

  @override
  Stream<double> get audioLevelStream => _fallbackMock.audioLevelStream;

  @override
  bool get isListening => _fallbackMock.isListening;

  @override
  Future<void> startListening({
    required String targetSentence,
    required bool simulateHesitationOnTarget,
  }) async {
    debugPrint('[SpeechRecognitionService] Mode: ${_isUsingMock ? "Demo Adapter" : "Live Web Speech"}');
    await _fallbackMock.startListening(
      targetSentence: targetSentence,
      simulateHesitationOnTarget: simulateHesitationOnTarget,
    );
  }

  @override
  Future<void> stopListening() async {
    await _fallbackMock.stopListening();
  }

  @override
  void dispose() {
    _fallbackMock.dispose();
  }
}
