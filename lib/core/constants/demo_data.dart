import '../../models/word_token.dart';
import '../../models/reading_session.dart';
import '../../models/assessment_metrics.dart';
import '../../models/reading_lesson.dart';
import '../../models/user_profile.dart';
import '../theme/app_colors.dart';

class DemoData {
  static const UserProfile defaultProfile = UserProfile();
  static const AssessmentMetrics defaultMetrics = AssessmentMetrics();

  /// 1. Intermediate Primary Hackathon Passage (Grade 3)
  static DemoSentence get intermediateDemoSentence {
    return DemoSentence(
      fullText: 'विद्यालय में बच्चे नई कहानी पढ़ रहे हैं।',
      translation: 'Children are reading a new story in school.',
      level: 'Level 2 • Complex Conjuncts Practice',
      targetIndex: 0,
      tokens: [
        HindiWordToken.vidyalaya(),
        HindiWordToken(
          text: 'में',
          cleanText: 'में',
          complexityScore: 0.15,
          englishMeaning: 'in',
          syllables: [
            const SyllableInfo(
              text: 'में',
              phonemeEn: 'Mein',
              ipa: 'mẽː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'बच्चे',
          cleanText: 'बच्चे',
          complexityScore: 0.65,
          englishMeaning: 'children',
          syllables: [
            const SyllableInfo(
              text: 'ब',
              phonemeEn: 'Ba',
              ipa: 'bə',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'च्चे',
              phonemeEn: 'Cche',
              ipa: 'ccʰeː',
              color: AppColors.accentAmber,
              isConjunct: true,
            ),
          ],
        ),
        HindiWordToken(
          text: 'नई',
          cleanText: 'नई',
          complexityScore: 0.10,
          englishMeaning: 'new',
          syllables: [
            const SyllableInfo(
              text: 'न',
              phonemeEn: 'Na',
              ipa: 'nə',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'ई',
              phonemeEn: 'Ee',
              ipa: 'iː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'कहानी',
          cleanText: 'कहानी',
          complexityScore: 0.25,
          englishMeaning: 'story',
          syllables: [
            const SyllableInfo(
              text: 'क',
              phonemeEn: 'Ka',
              ipa: 'kə',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'हा',
              phonemeEn: 'Haa',
              ipa: 'haː',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'नी',
              phonemeEn: 'Nee',
              ipa: 'niː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'पढ़',
          cleanText: 'पढ़',
          complexityScore: 0.35,
          englishMeaning: 'reading',
          syllables: [
            const SyllableInfo(
              text: 'प',
              phonemeEn: 'Pa',
              ipa: 'pə',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'ढ़',
              phonemeEn: 'Dha',
              ipa: 'ɽʱə',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'रहे',
          cleanText: 'रहे',
          complexityScore: 0.15,
          englishMeaning: 'are',
          syllables: [
            const SyllableInfo(
              text: 'र',
              phonemeEn: 'Ra',
              ipa: 'rə',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'हे',
              phonemeEn: 'He',
              ipa: 'heː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'हैं।',
          cleanText: 'हैं',
          complexityScore: 0.10,
          englishMeaning: 'are (aux)',
          syllables: [
            const SyllableInfo(
              text: 'हैं',
              phonemeEn: 'Hain',
              ipa: 'hɛ̃ː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
      ],
    );
  }

  /// 2. Beginner Passage (Grade 1-2)
  static DemoSentence get beginnerDemoSentence {
    return DemoSentence(
      fullText: 'सूरज पूर्व में उगता है।',
      translation: 'The sun rises in the east.',
      level: 'Level 1 • Foundational Vowel Matras',
      targetIndex: 0,
      tokens: [
        HindiWordToken(
          text: 'सूरज',
          cleanText: 'सूरज',
          isComplexTarget: true,
          englishMeaning: 'sun',
          matraDetails: 'दीर्घ ऊ matra (Long oo)',
          complexityScore: 0.45,
          syllables: [
            const SyllableInfo(
              text: 'सू',
              phonemeEn: 'Soo',
              ipa: 'suː',
              color: AppColors.syllable1,
            ),
            const SyllableInfo(
              text: 'र',
              phonemeEn: 'Ra',
              ipa: 'rə',
              color: AppColors.syllable2,
            ),
            const SyllableInfo(
              text: 'ज',
              phonemeEn: 'Ja',
              ipa: 'dʒə',
              color: AppColors.syllable3,
            ),
          ],
        ),
        HindiWordToken(
          text: 'पूर्व',
          cleanText: 'पूर्व',
          complexityScore: 0.60,
          englishMeaning: 'east',
          syllables: [
            const SyllableInfo(
              text: 'पूर्',
              phonemeEn: 'Poor',
              ipa: 'puːr',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'व',
              phonemeEn: 'Va',
              ipa: 'və',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'में',
          cleanText: 'में',
          complexityScore: 0.15,
          englishMeaning: 'in',
          syllables: [
            const SyllableInfo(
              text: 'में',
              phonemeEn: 'Mein',
              ipa: 'mẽː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'उगता',
          cleanText: 'उगता',
          complexityScore: 0.30,
          englishMeaning: 'rises',
          syllables: [
            const SyllableInfo(
              text: 'उ',
              phonemeEn: 'U',
              ipa: 'ʊ',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'ग',
              phonemeEn: 'Ga',
              ipa: 'ɡə',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'ता',
              phonemeEn: 'Taa',
              ipa: 't̪aː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'है।',
          cleanText: 'है',
          complexityScore: 0.10,
          englishMeaning: 'is',
          syllables: [
            const SyllableInfo(
              text: 'है',
              phonemeEn: 'Hai',
              ipa: 'hɛː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
      ],
    );
  }

  /// 3. Advanced Passage (Grade 4-5)
  static DemoSentence get advancedDemoSentence {
    return DemoSentence(
      fullText: 'पुस्तकालय में अनेक महत्वपूर्ण ग्रंथ रखे हैं।',
      translation: 'Many important manuscripts are kept in the library.',
      level: 'Level 3 • Advanced Multi-Conjuncts',
      targetIndex: 0,
      tokens: [
        HindiWordToken(
          text: 'पुस्तकालय',
          cleanText: 'पुस्तकालय',
          isComplexTarget: true,
          englishMeaning: 'library',
          matraDetails: 'ह्रस्व उ + संयुक्ताक्षर (स्+त) + दीर्घ आ',
          complexityScore: 0.92,
          syllables: [
            const SyllableInfo(
              text: 'पुस्',
              phonemeEn: 'Pus',
              ipa: 'pʊs',
              color: AppColors.syllable1,
            ),
            const SyllableInfo(
              text: 'ता',
              phonemeEn: 'Taa',
              ipa: 't̪aː',
              color: AppColors.syllable2,
              isConjunct: true,
            ),
            const SyllableInfo(
              text: 'का',
              phonemeEn: 'Kaa',
              ipa: 'kaː',
              color: AppColors.syllable3,
            ),
            const SyllableInfo(
              text: 'ल',
              phonemeEn: 'La',
              ipa: 'lə',
              color: AppColors.syllable4,
            ),
            const SyllableInfo(
              text: 'य',
              phonemeEn: 'Ya',
              ipa: 'jə',
              color: AppColors.syllable1,
            ),
          ],
        ),
        HindiWordToken(
          text: 'में',
          cleanText: 'में',
          complexityScore: 0.15,
          englishMeaning: 'in',
          syllables: [
            const SyllableInfo(
              text: 'में',
              phonemeEn: 'Mein',
              ipa: 'mẽː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'अनेक',
          cleanText: 'अनेक',
          complexityScore: 0.20,
          englishMeaning: 'many',
          syllables: [
            const SyllableInfo(
              text: 'अ',
              phonemeEn: 'A',
              ipa: 'ə',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'ने',
              phonemeEn: 'Ne',
              ipa: 'neː',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'क',
              phonemeEn: 'Ka',
              ipa: 'kə',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'महत्वपूर्ण',
          cleanText: 'महत्वपूर्ण',
          complexityScore: 0.95,
          englishMeaning: 'important',
          syllables: [
            const SyllableInfo(
              text: 'म',
              phonemeEn: 'Ma',
              ipa: 'mə',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'हत्',
              phonemeEn: 'Hat',
              ipa: 'hət̪',
              color: AppColors.accentAmber,
              isConjunct: true,
            ),
            const SyllableInfo(
              text: 'व',
              phonemeEn: 'Va',
              ipa: 'və',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'पूर्',
              phonemeEn: 'Poor',
              ipa: 'puːr',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'ण',
              phonemeEn: 'Nna',
              ipa: 'ɳə',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'ग्रंथ',
          cleanText: 'ग्रंथ',
          complexityScore: 0.70,
          englishMeaning: 'manuscripts',
          syllables: [
            const SyllableInfo(
              text: 'ग्रं',
              phonemeEn: 'Gran',
              ipa: 'ɡrə̃',
              color: AppColors.accentAmber,
              isConjunct: true,
            ),
            const SyllableInfo(
              text: 'थ',
              phonemeEn: 'Tha',
              ipa: 't̪ʰə',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'रखे',
          cleanText: 'रखे',
          complexityScore: 0.20,
          englishMeaning: 'kept',
          syllables: [
            const SyllableInfo(
              text: 'र',
              phonemeEn: 'Ra',
              ipa: 'rə',
              color: AppColors.primaryCyan,
            ),
            const SyllableInfo(
              text: 'खे',
              phonemeEn: 'Khe',
              ipa: 'kʰeː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
        HindiWordToken(
          text: 'हैं।',
          cleanText: 'हैं',
          complexityScore: 0.10,
          englishMeaning: 'are',
          syllables: [
            const SyllableInfo(
              text: 'हैं',
              phonemeEn: 'Hain',
              ipa: 'hɛ̃ː',
              color: AppColors.primaryCyan,
            ),
          ],
        ),
      ],
    );
  }

  /// All 3 Practice Lessons
  static List<ReadingLesson> get lessons {
    return [
      ReadingLesson(
        id: 'lesson_beg_01',
        title: 'Morning Sunrise (सुबह का सूरज)',
        difficultyLevel: 'Beginner',
        gradeTag: 'Grade 1-2',
        language: 'Hindi (हिंदी)',
        topic: 'Nature',
        sentence: beginnerDemoSentence,
        estimatedDurationSeconds: 45,
        wordCount: 5,
      ),
      ReadingLesson(
        id: 'lesson_inter_01',
        title: 'School Story (कहानी: विद्यालय)',
        difficultyLevel: 'Intermediate',
        gradeTag: 'Grade 3',
        language: 'Hindi (हिंदी)',
        topic: 'Education',
        sentence: intermediateDemoSentence,
        estimatedDurationSeconds: 60,
        wordCount: 8,
      ),
      ReadingLesson(
        id: 'lesson_adv_01',
        title: 'Library Exploration (पुस्तकालय का रहस्य)',
        difficultyLevel: 'Advanced',
        gradeTag: 'Grade 4-5',
        language: 'Hindi (हिंदी)',
        topic: 'Literature',
        sentence: advancedDemoSentence,
        estimatedDurationSeconds: 90,
        wordCount: 7,
      ),
    ];
  }
}
