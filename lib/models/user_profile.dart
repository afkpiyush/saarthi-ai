class UserProfile {
  final String id;
  final String name;
  final String avatarUrl;
  final int currentLevel;
  final String levelTitle;
  final int totalPoints;
  final int streakDays;
  final int totalWordsPracticed;
  final int independentReadsCount;
  final int assistedReadsCount;
  final String currentGoal;
  final String recommendedLessonId;

  const UserProfile({
    this.id = 'user_001',
    this.name = 'Aarav Sharma',
    this.avatarUrl = '',
    this.currentLevel = 2,
    this.levelTitle = 'Primary Indic Explorer',
    this.totalPoints = 250,
    this.streakDays = 3,
    this.totalWordsPracticed = 420,
    this.independentReadsCount = 344,
    this.assistedReadsCount = 76,
    this.currentGoal = 'Master 5 Conjunct Words this week',
    this.recommendedLessonId = 'lesson_inter_01',
  });

  double get independentRatio =>
      totalWordsPracticed > 0 ? (independentReadsCount / totalWordsPracticed) : 0.82;

  UserProfile copyWithReward({int addedPoints = 10, int addedWords = 1}) {
    return UserProfile(
      id: id,
      name: name,
      avatarUrl: avatarUrl,
      currentLevel: currentLevel,
      levelTitle: levelTitle,
      totalPoints: totalPoints + addedPoints,
      streakDays: streakDays,
      totalWordsPracticed: totalWordsPracticed + addedWords,
      independentReadsCount: independentReadsCount + 1,
      assistedReadsCount: assistedReadsCount,
      currentGoal: currentGoal,
      recommendedLessonId: recommendedLessonId,
    );
  }
}
