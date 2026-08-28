import 'word_token.dart';

enum ReadingFlowState {
  initial,
  listening,
  difficultyDetected,
  adapting,
  phoneticSupport,
  retrying,
  decodedSuccess,
  rewardShown,
}

class DemoSentence {
  final String fullText;
  final List<HindiWordToken> tokens;
  final int targetIndex;
  final String translation;
  final String level;

  const DemoSentence({
    required this.fullText,
    required this.tokens,
    required this.targetIndex,
    required this.translation,
    this.level = 'Level 2 • Primary Indic',
  });
}
