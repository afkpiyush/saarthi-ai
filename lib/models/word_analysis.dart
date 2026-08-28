enum DifficultyTag {
  low,
  medium,
  high,
}

class WordAnalysis {
  final String targetWord;
  final DifficultyTag difficultyTag;
  final double complexityScore; // 0.0 to 1.0
  final List<String> detectedBottlenecks;
  final bool isTargetMismatch;
  final String expectedPhoneme;
  final String observedPhoneme;
  final String recommendation;

  const WordAnalysis({
    required this.targetWord,
    required this.difficultyTag,
    required this.complexityScore,
    required this.detectedBottlenecks,
    this.isTargetMismatch = false,
    this.expectedPhoneme = '',
    this.observedPhoneme = '',
    required this.recommendation,
  });

  String get difficultyLabel {
    switch (difficultyTag) {
      case DifficultyTag.low:
        return 'LOW';
      case DifficultyTag.medium:
        return 'MEDIUM';
      case DifficultyTag.high:
        return 'HIGH';
    }
  }
}
