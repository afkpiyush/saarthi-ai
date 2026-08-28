class OrthographicAnalysisResult {
  final String word;
  final double complexityScore; // 0.0 to 1.0
  final bool hasConjunctCluster;
  final bool hasVisualMatraInversion; // e.g. short 'i' matra
  final List<String> detectedChallenges;
  final String recommendation;

  const OrthographicAnalysisResult({
    required this.word,
    required this.complexityScore,
    required this.hasConjunctCluster,
    required this.hasVisualMatraInversion,
    required this.detectedChallenges,
    required this.recommendation,
  });
}

/// IndicBERT-inspired Orthographic Complexity & Dyslexia Cognitive Load Scorer
class DifficultyAnalysisService {
  /// Analyzes a Devanagari word for orthographic & visual dyslexia bottlenecks
  static OrthographicAnalysisResult analyzeDevanagariWord(String word) {
    final challenges = <String>[];
    double score = 0.2;
    bool conjunct = false;
    bool matraInversion = false;

    // Check for short 'i' matra (ि - \u093F) which causes grapheme-phoneme visual inversion
    if (word.contains('\u093F') || word.contains('वि')) {
      matraInversion = true;
      challenges.add('Pre-consonant Matra Inversion (ह्रस्व इ - "वि")');
      score += 0.3;
    }

    // Check for halant / virama (् - \u094D) or known conjuncts like 'द्य'
    if (word.contains('\u094D') || word.contains('द्य') || word.contains('च्चे')) {
      conjunct = true;
      challenges.add('Complex Grapheme Cluster / Conjunct Ligature ("द्य")');
      score += 0.4;
    }

    // Check character length
    if (word.length >= 6) {
      challenges.add('Continuous Shirorekha Visual Crowding');
      score += 0.15;
    }

    final cappedScore = score.clamp(0.1, 0.95);

    String recommendation = 'Standard rendering is sufficient.';
    if (cappedScore > 0.6) {
      recommendation =
          'High cognitive load detected: Apply Saarthi Adaptive Breakdown (Shirorekha micro-break + syllable color isolation).';
    }

    return OrthographicAnalysisResult(
      word: word,
      complexityScore: cappedScore,
      hasConjunctCluster: conjunct,
      hasVisualMatraInversion: matraInversion,
      detectedChallenges: challenges,
      recommendation: recommendation,
    );
  }
}
