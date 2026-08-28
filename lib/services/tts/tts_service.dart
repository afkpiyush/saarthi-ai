/// Abstract TTS Service Interface with programmable pacing & prosody
abstract class TtsService {
  Future<void> speakWord(String word, {double rate = 0.85});
  Future<void> speakSyllable(String syllable, {String? phonemeEn, double rate = 0.70});
  Future<void> speakSentence(String sentence, {double rate = 0.90});
  Future<void> stop();
  bool get isSpeaking;
  double get currentSpeechRate;
  set currentSpeechRate(double rate);
}
