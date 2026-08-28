import 'dart:async';
import 'dart:js_interop';
import 'package:web/web.dart' as web;

Future<void> speakHindiText(String text, {double rate = 0.85}) async {
  try {
    final synth = web.window.speechSynthesis;
    final utterance = web.SpeechSynthesisUtterance(text);
    utterance.lang = 'hi-IN';
    utterance.rate = rate;
    utterance.pitch = 1.05;

    final completer = Completer<void>();

    utterance.onend = ((web.SpeechSynthesisEvent _) {
      if (!completer.isCompleted) completer.complete();
    }).toJS;

    utterance.onerror = ((web.SpeechSynthesisErrorEvent _) {
      if (!completer.isCompleted) completer.complete();
    }).toJS;

    synth.speak(utterance);

    // Timeout safety fallback
    Future.delayed(const Duration(seconds: 2), () {
      if (!completer.isCompleted) completer.complete();
    });

    await completer.future;
  } catch (e) {
    // If Web Speech API is blocked or unavailable, graceful fallback
    await Future.delayed(const Duration(milliseconds: 500));
  }
}

void stopSpeech() {
  try {
    web.window.speechSynthesis.cancel();
  } catch (_) {}
}
