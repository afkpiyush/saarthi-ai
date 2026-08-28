import 'reading_session.dart';

class ReadingLesson {
  final String id;
  final String title;
  final String difficultyLevel; // Beginner, Intermediate, Advanced
  final String gradeTag;
  final String language;
  final String topic;
  final DemoSentence sentence;
  final int estimatedDurationSeconds;
  final int wordCount;

  const ReadingLesson({
    required this.id,
    required this.title,
    required this.difficultyLevel,
    required this.gradeTag,
    required this.language,
    required this.topic,
    required this.sentence,
    this.estimatedDurationSeconds = 60,
    required this.wordCount,
  });
}
