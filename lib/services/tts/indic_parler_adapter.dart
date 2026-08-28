import 'package:flutter/foundation.dart';
import 'tts_service.dart';
import 'web_tts_stub.dart' if (dart.library.js_interop) 'web_tts_web.dart' as web_speech;

/// IndicParlerAdapter: Adapts Saarthi's phonetic audio requests to
/// Indic-Parler TTS with programmable pacing (0.75x, 1.0x, 1.25x).
class IndicParlerAdapter implements TtsService {
  bool _isSpeaking = false;
  double _speechRate = 0.85;

  @override
  bool get isSpeaking => _isSpeaking;

  @override
  double get currentSpeechRate => _speechRate;

  @override
  set currentSpeechRate(double rate) {
    _speechRate = rate;
  }

  @override
  Future<void> speakWord(String word, {double? rate}) async {
    _isSpeaking = true;
    final effectiveRate = rate ?? _speechRate;
    debugPrint('[IndicParlerAdapter] Synthesizing word: "$word" at ${effectiveRate}x');
    try {
      await web_speech.speakHindiText(word, rate: effectiveRate);
    } catch (e) {
      debugPrint('[IndicParlerAdapter] Speech error: $e');
    } finally {
      _isSpeaking = false;
    }
  }

  @override
  Future<void> speakSyllable(String syllable, {String? phonemeEn, double? rate}) async {
    _isSpeaking = true;
    final effectiveRate = rate ?? (_speechRate * 0.8).clamp(0.5, 1.0);
    debugPrint('[IndicParlerAdapter] Synthesizing Syllable: "$syllable" ($phonemeEn) at ${effectiveRate}x');
    try {
      await web_speech.speakHindiText(syllable, rate: effectiveRate);
    } catch (e) {
      debugPrint('[IndicParlerAdapter] Syllable error: $e');
    } finally {
      _isSpeaking = false;
    }
  }

  @override
  Future<void> speakSentence(String sentence, {double? rate}) async {
    _isSpeaking = true;
    final effectiveRate = rate ?? _speechRate;
    debugPrint('[IndicParlerAdapter] Synthesizing sentence: "$sentence" at ${effectiveRate}x');
    try {
      await web_speech.speakHindiText(sentence, rate: effectiveRate);
    } catch (e) {
      debugPrint('[IndicParlerAdapter] Sentence error: $e');
    } finally {
      _isSpeaking = false;
    }
  }

  @override
  Future<void> stop() async {
    _isSpeaking = false;
    web_speech.stopSpeech();
  }
}
