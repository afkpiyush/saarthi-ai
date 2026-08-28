import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/demo_data.dart';
import '../../models/reading_lesson.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/glass_card.dart';

class LessonSelectionScreen extends StatefulWidget {
  final Function(ReadingLesson lesson) onSelectLesson;
  final VoidCallback onBackToHome;

  const LessonSelectionScreen({
    super.key,
    required this.onSelectLesson,
    required this.onBackToHome,
  });

  @override
  State<LessonSelectionScreen> createState() => _LessonSelectionScreenState();
}

class _LessonSelectionScreenState extends State<LessonSelectionScreen> {
  String _selectedDifficulty = 'All'; // 'All', 'Beginner', 'Intermediate', 'Advanced'
  String _selectedLanguage = 'Hindi'; // 'Hindi', 'Marathi', 'Kannada', 'Tamil'

  @override
  Widget build(BuildContext context) {
    final lessons = DemoData.lessons.where((lesson) {
      if (_selectedDifficulty != 'All' && lesson.difficultyLevel != _selectedDifficulty) {
        return false;
      }
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Navigation
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                onPressed: widget.onBackToHome,
                                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                                    color: AppColors.textSecondary, size: 20),
                              ),
                              const SizedBox(width: 8),
                              const BrandLogo(iconSize: 26, fontSize: 20, compact: true),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.primaryCyan.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'INDIC PRACTICE LIBRARY',
                              style: AppTypography.badge(color: AppColors.cyanBright, fontSize: 11),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // Screen Title
                      Text(
                        'Select Reading Passage',
                        style: AppTypography.headingLarge(
                          color: AppColors.textPrimary,
                          fontSize: 28,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Choose a level-graded Devanagari passage to start your AI coaching session',
                        style: AppTypography.bodySmall(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Filters Bar (Difficulty & Language)
                      Row(
                        children: [
                          // Difficulty Chips
                          Row(
                            children: ['All', 'Beginner', 'Intermediate', 'Advanced'].map((diff) {
                              final isSelected = _selectedDifficulty == diff;
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(diff),
                                  selected: isSelected,
                                  selectedColor: AppColors.primaryCyan,
                                  backgroundColor: AppColors.surfaceElevated,
                                  labelStyle: TextStyle(
                                    color: isSelected ? Colors.white : AppColors.textSecondary,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    fontSize: 12,
                                  ),
                                  onSelected: (_) {
                                    setState(() => _selectedDifficulty = diff);
                                  },
                                ),
                              );
                            }).toList(),
                          ),

                          const Spacer(),

                          // Language Selector Dropdown
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceElevated,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.surfaceGlassBorder),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.language_rounded,
                                    size: 16, color: AppColors.primaryTeal),
                                const SizedBox(width: 8),
                                Text(
                                  'Active Language: Hindi (हिंदी)',
                                  style: AppTypography.bodySmall(
                                    color: AppColors.textPrimary,
                                    fontSize: 12,
                                  ).copyWith(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Lessons Cards Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 1.15,
                        ),
                        itemCount: lessons.length,
                        itemBuilder: (context, index) {
                          final lesson = lessons[index];
                          return GlassCard(
                            onTap: () => widget.onSelectLesson(lesson),
                            padding: const EdgeInsets.all(20),
                            borderRadius: 20,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding:
                                          const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: _getDifficultyColor(lesson.difficultyLevel)
                                            .withOpacity(0.18),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        '${lesson.difficultyLevel} • ${lesson.gradeTag}',
                                        style: AppTypography.badge(
                                          color: _getDifficultyColor(lesson.difficultyLevel),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '${lesson.wordCount} words',
                                      style: AppTypography.bodySmall(
                                        color: AppColors.textMuted,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  lesson.title,
                                  style: AppTypography.headingMedium(
                                    color: AppColors.textPrimary,
                                    fontSize: 16,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  '"${lesson.sentence.fullText}"',
                                  style: AppTypography.devanagariHero(
                                    color: AppColors.textSecondary,
                                    fontSize: 18,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const Spacer(),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Topic: ${lesson.topic}',
                                      style: AppTypography.bodySmall(
                                        color: AppColors.textMuted,
                                        fontSize: 11,
                                      ),
                                    ),
                                    const Row(
                                      children: [
                                        Text(
                                          'Start Lesson',
                                          style: TextStyle(
                                            color: AppColors.cyanBright,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(width: 4),
                                        Icon(Icons.arrow_forward_rounded,
                                            size: 14, color: AppColors.cyanBright),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 28),

                      // Multi-Language Roadmap Banner
                      GlassCard(
                        padding: const EdgeInsets.all(18),
                        borderRadius: 16,
                        child: Row(
                          children: [
                            const Icon(Icons.travel_explore_rounded,
                                color: AppColors.primaryTeal, size: 24),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Indic Language Engine Roadmap',
                                    style: AppTypography.headingMedium(
                                      color: AppColors.textPrimary,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    'Hindi is fully active in this prototype. Marathi, Kannada, Tamil, and Bengali model packs are in pre-training for future release.',
                                    style: AppTypography.bodySmall(
                                      color: AppColors.textMuted,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceElevated,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'Coming in next model pack',
                                style: AppTypography.badge(
                                    color: AppColors.textMuted, fontSize: 11),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getDifficultyColor(String level) {
    switch (level) {
      case 'Beginner':
        return AppColors.successEmerald;
      case 'Intermediate':
        return AppColors.cyanBright;
      case 'Advanced':
        return AppColors.amberBright;
      default:
        return AppColors.primaryCyan;
    }
  }
}
