import 'dart:async';
import 'dart:math';
import 'speech_recognition_service.dart';

/// Deterministic Mock ASR Pipeline for Reliable Hackathon Demos
/// Simulates: Silero VAD -> WebSocket (16kHz PCM) -> Streaming IndicConformer ASR
class MockSpeechRecognitionService implements SpeechRecognitionService {
  final _eventController = StreamController<SpeechRecognitionEvent>.broadcast();
  final _audioLevelController = StreamController<double>.broadcast();

  bool _isListening = false;
  Timer? _waveformTimer;
  Timer? _sequenceTimer;
  final Random _random = Random();

  @override
  Stream<SpeechRecognitionEvent> get eventStream => _eventController.stream;

  @override
  Stream<double> get audioLevelStream => _audioLevelController.stream;

  @override
  bool get isListening => _isListening;

  @override
  Future<void> startListening({
    required String targetSentence,
    required bool simulateHesitationOnTarget,
  }) async {
    _isListening = true;

    // Start simulated audio waveform fluctuations
    _waveformTimer?.cancel();
    _waveformTimer = Timer.periodic(const Duration(milliseconds: 60), (timer) {
      if (!_isListening) {
        timer.cancel();
        return;
      }
      final base = 0.3 + 0.5 * sin(timer.tick * 0.3).abs();
      final jitter = (_random.nextDouble() - 0.5) * 0.2;
      _audioLevelController.add((base + jitter).clamp(0.05, 1.0));
    });

    if (simulateHesitationOnTarget) {
      // Scenario A: Child attempts reading, hesitates on complex conjunct "विद्यालय"
      _sequenceTimer?.cancel();
      _sequenceTimer = Timer(const Duration(milliseconds: 1400), () {
        if (!_isListening) return;
        _eventController.add(
          const SpeechRecognitionEvent(
            partialTranscript: 'वि... धा...',
            currentWord: 'विद्यालय',
            wordIndex: 0,
            confidence: 0.42,
            isHesitationDetected: true,
            hesitationDurationSeconds: 2.4,
            audioLevel: 0.2,
          ),
        );
      });
    } else {
      // Scenario B: Child retries with scaffolding -> fluent decoding!
      final words = ['विद्यालय', 'में', 'बच्चे', 'नई', 'कहानी', 'पढ़', 'रहे', 'हैं।'];
      var index = 0;
      String accumulated = '';

      _sequenceTimer?.cancel();
      _sequenceTimer = Timer.periodic(const Duration(milliseconds: 700), (timer) {
        if (!_isListening || index >= words.length) {
          timer.cancel();
          return;
        }

        final current = words[index];
        accumulated += (accumulated.isEmpty ? '' : ' ') + current;

        _eventController.add(
          SpeechRecognitionEvent(
            partialTranscript: accumulated,
            currentWord: current,
            wordIndex: index,
            confidence: 0.98,
            isHesitationDetected: false,
            audioLevel: 0.75,
          ),
        );

        index++;
      });
    }
  }

  @override
  Future<void> stopListening() async {
    _isListening = false;
    _waveformTimer?.cancel();
    _sequenceTimer?.cancel();
    _audioLevelController.add(0.0);
  }

  @override
  void dispose() {
    stopListening();
    _eventController.close();
    _audioLevelController.close();
  }
}
