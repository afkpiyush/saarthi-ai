import 'dart:async';

Future<void> speakHindiText(String text, {double rate = 0.85}) async {
  // Desktop/native simulation
  final durationMs = (text.length * 200).clamp(400, 1200);
  await Future.delayed(Duration(milliseconds: durationMs));
}

void stopSpeech() {
  // Desktop stub
}
