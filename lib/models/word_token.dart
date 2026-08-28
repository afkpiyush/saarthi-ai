import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

enum WordStatus {
  normal,
  reading,
  hesitated,
  adapted,
  decoded,
}

class SyllableInfo {
  final String text; // e.g. "वि", "द्या", "ल", "य"
  final String phonemeEn; // "Vi", "Dyaa", "La", "Ya"
  final String ipa; // "vɪ", "d̪jaː", "lə", "jə"
  final Color color;
  final bool isConjunct; // true for "द्या" (द् + य)
  final String? ruleExplanation; // "Conjunct of 'द्' and 'य' with long 'आ' vowel"

  const SyllableInfo({
    required this.text,
    required this.phonemeEn,
    required this.ipa,
    required this.color,
    this.isConjunct = false,
    this.ruleExplanation,
  });
}

class HindiWordToken {
  final String text;
  final String cleanText;
  final List<SyllableInfo> syllables;
  final bool isComplexTarget;
  final String englishMeaning;
  final String matraDetails;
  final double complexityScore; // 0.0 - 1.0 (IndicBERT difficulty metric)
  WordStatus status;

  HindiWordToken({
    required this.text,
    required this.cleanText,
    required this.syllables,
    this.isComplexTarget = false,
    this.englishMeaning = '',
    this.matraDetails = '',
    this.complexityScore = 0.2,
    this.status = WordStatus.normal,
  });

  /// Factory helper for the demo scenario
  static HindiWordToken vidyalaya() {
    return HindiWordToken(
      text: 'विद्यालय',
      cleanText: 'विद्यालय',
      isComplexTarget: true,
      englishMeaning: 'School',
      matraDetails: 'ह्रस्व इ (Short i) + संयुक्ताक्षर (द्+य) + दीर्घ आ (Long aa)',
      complexityScore: 0.89,
      syllables: [
        const SyllableInfo(
          text: 'वि',
          phonemeEn: 'Vi',
          ipa: 'vɪ',
          color: AppColors.syllable1,
          ruleExplanation: 'व + इ (Short i matra preceding the letter)',
        ),
        const SyllableInfo(
          text: 'द्या',
          phonemeEn: 'Dyaa',
          ipa: 'd̪jaː',
          color: AppColors.syllable2,
          isConjunct: true,
          ruleExplanation: 'अर्ध-द् + य + आ (Complex Ligature / Conjunct)',
        ),
        const SyllableInfo(
          text: 'ल',
          phonemeEn: 'La',
          ipa: 'lə',
          color: AppColors.syllable3,
          ruleExplanation: 'व्यंजन ल with inherent vowel schwa',
        ),
        const SyllableInfo(
          text: 'य',
          phonemeEn: 'Ya',
          ipa: 'jə',
          color: AppColors.syllable4,
          ruleExplanation: 'व्यंजन य with inherent vowel schwa',
        ),
      ],
    );
  }
}
