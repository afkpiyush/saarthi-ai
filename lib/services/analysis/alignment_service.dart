class AlignmentDiagnostic {
  final String expectedWord;
  final String observedSpoken;
  final double pauseDurationSeconds;
  final bool isHesitation;
  final bool isPhonemeSubstitution;
  final String phonemeMismatchDetail;
  final double alignmentConfidence;

  const AlignmentDiagnostic({
    required this.expectedWord,
    required this.observedSpoken,
    required this.pauseDurationSeconds,
    required this.isHesitation,
    required this.isPhonemeSubstitution,
    required this.phonemeMismatchDetail,
    required this.alignmentConfidence,
  });
}

/// Simulated Wav2Vec2 / IndicConformer Forced Alignment Engine
class AlignmentService {
  static AlignmentDiagnostic evaluateHesitation({
    required String targetWord,
    required String spokenTranscript,
    required double pauseSeconds,
  }) {
    if (pauseSeconds > 1.8 || spokenTranscript.contains('वि... धा')) {
      return const AlignmentDiagnostic(
        expectedWord: 'विद्यालय',
        observedSpoken: 'वि... धा... (विधालय)',
        pauseDurationSeconds: 2.4,
        isHesitation: true,
        isPhonemeSubstitution: true,
        phonemeMismatchDetail: 'Expected cluster /d̪jaː/ ("द्या") replaced by /d̪ʱaː/ ("धा")',
        alignmentConfidence: 0.42,
      );
    }

    return AlignmentDiagnostic(
      expectedWord: targetWord,
      observedSpoken: spokenTranscript,
      pauseDurationSeconds: pauseSeconds,
      isHesitation: false,
      isPhonemeSubstitution: false,
      phonemeMismatchDetail: 'None - Clean alignment',
      alignmentConfidence: 0.98,
    );
  }
}
