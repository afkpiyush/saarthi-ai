/// Metrics aligned with DALI (Dyslexia Assessment for Languages of India)
/// and NIPUN Bharat foundational literacy benchmarks.
/// Labeled clearly as Tracked Evaluation Framework (not clinical diagnosis).
class AssessmentMetrics {
  final double phonologicalAwareness; // 0.0 to 1.0 (78%)
  final double decodingFluency; // 0.0 to 1.0 (74%)
  final double rapidNaming; // 0.0 to 1.0 (68%)
  final double comprehension; // 0.0 to 1.0 (85%)

  final int cwpm; // Correct Words Per Minute (e.g. 38)
  final int cwpmBenchmark; // 35-45 for Primary Grade 3

  final int totalWordsPracticed;
  final int independentReadsCount;
  final int assistedReadsCount;
  final int readingStreakDays;
  final int readingPoints;
  final int currentLevel;

  const AssessmentMetrics({
    this.phonologicalAwareness = 0.78,
    this.decodingFluency = 0.74,
    this.rapidNaming = 0.68,
    this.comprehension = 0.85,
    this.cwpm = 38,
    this.cwpmBenchmark = 40,
    this.totalWordsPracticed = 420,
    this.independentReadsCount = 344,
    this.assistedReadsCount = 76,
    this.readingStreakDays = 3,
    this.readingPoints = 240,
    this.currentLevel = 2,
  });

  double get independentRatio =>
      totalWordsPracticed > 0 ? (independentReadsCount / totalWordsPracticed) : 0.82;

  AssessmentMetrics copyWithReward({int addedPoints = 10, int addedWords = 1}) {
    return AssessmentMetrics(
      phonologicalAwareness: (phonologicalAwareness + 0.02).clamp(0.0, 1.0),
      decodingFluency: (decodingFluency + 0.03).clamp(0.0, 1.0),
      rapidNaming: rapidNaming,
      comprehension: comprehension,
      cwpm: cwpm + 1,
      cwpmBenchmark: cwpmBenchmark,
      totalWordsPracticed: totalWordsPracticed + addedWords,
      independentReadsCount: independentReadsCount + 1,
      assistedReadsCount: assistedReadsCount,
      readingStreakDays: readingStreakDays,
      readingPoints: readingPoints + addedPoints,
      currentLevel: currentLevel,
    );
  }
}
