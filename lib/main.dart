import 'package:flutter/material.dart';
import 'core/theme/app_colors.dart';
import 'core/constants/demo_data.dart';
import 'models/assessment_metrics.dart';
import 'models/user_profile.dart';
import 'models/reading_lesson.dart';
import 'screens/home/home_screen.dart';
import 'screens/practice/lesson_selection_screen.dart';
import 'screens/reading/reading_screen.dart';
import 'screens/progress/progress_dashboard_screen.dart';
import 'screens/educator/educator_dashboard_screen.dart';
import 'screens/architecture/architecture_screen.dart';
import 'screens/privacy/privacy_center_screen.dart';
import 'screens/settings/accessibility_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SaarthiApp());
}

class SaarthiApp extends StatefulWidget {
  const SaarthiApp({super.key});

  @override
  State<SaarthiApp> createState() => _SaarthiAppState();
}

class _SaarthiAppState extends State<SaarthiApp> {
  String _currentRoute = 'home';
  UserProfile _profile = DemoData.defaultProfile;
  AssessmentMetrics _metrics = DemoData.defaultMetrics;
  late ReadingLesson _activeLesson;

  @override
  void initState() {
    super.initState();
    _activeLesson = DemoData.lessons[1]; // Default to Intermediate (Grade 3)
  }

  void _navigateTo(String route) {
    setState(() {
      _currentRoute = route;
    });
  }

  void _selectLesson(ReadingLesson lesson) {
    setState(() {
      _activeLesson = lesson;
      _currentRoute = 'reading';
    });
  }

  void _updateMetrics(AssessmentMetrics updated) {
    setState(() {
      _metrics = updated;
      _profile = _profile.copyWithReward(addedPoints: 10, addedWords: 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SAARTHI - AI Reading Coach for Indic Languages',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primaryCyan,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primaryCyan,
          secondary: AppColors.accentAmber,
          surface: AppColors.surface,
        ),
      ),
      home: _buildCurrentScreen(),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_currentRoute) {
      case 'home':
        return HomeScreen(
          profile: _profile,
          metrics: _metrics,
          onStartReading: () => _navigateTo('reading'),
          onOpenPracticeLibrary: () => _navigateTo('practice_library'),
          onOpenProgress: () => _navigateTo('progress'),
          onOpenEducator: () => _navigateTo('educator'),
          onOpenArchitecture: () => _navigateTo('architecture'),
          onOpenPrivacy: () => _navigateTo('privacy'),
          onOpenAccessibility: () => _navigateTo('accessibility'),
        );

      case 'practice_library':
        return LessonSelectionScreen(
          onSelectLesson: _selectLesson,
          onBackToHome: () => _navigateTo('home'),
        );

      case 'reading':
        return ReadingScreen(
          activeLesson: _activeLesson,
          initialMetrics: _metrics,
          onUpdateMetrics: _updateMetrics,
          onBackToHome: () => _navigateTo('home'),
          onOpenLessonSelection: () => _navigateTo('practice_library'),
          onOpenProgress: () => _navigateTo('progress'),
          onOpenArchitecture: () => _navigateTo('architecture'),
        );

      case 'progress':
        return ProgressDashboardScreen(
          metrics: _metrics,
          onBackToHome: () => _navigateTo('home'),
          onBackToReading: () => _navigateTo('reading'),
        );

      case 'educator':
        return EducatorDashboardScreen(
          profile: _profile,
          metrics: _metrics,
          onBackToHome: () => _navigateTo('home'),
          onSelectRecommendedLesson: () {
            _selectLesson(DemoData.lessons[1]);
          },
        );

      case 'architecture':
        return ArchitectureScreen(
          onBackToHome: () => _navigateTo('home'),
          onBackToReading: () => _navigateTo('reading'),
        );

      case 'privacy':
        return PrivacyCenterScreen(
          onBackToHome: () => _navigateTo('home'),
        );

      case 'accessibility':
        return AccessibilityScreen(
          onBackToHome: () => _navigateTo('home'),
        );

      default:
        return HomeScreen(
          profile: _profile,
          metrics: _metrics,
          onStartReading: () => _navigateTo('reading'),
          onOpenPracticeLibrary: () => _navigateTo('practice_library'),
          onOpenProgress: () => _navigateTo('progress'),
          onOpenEducator: () => _navigateTo('educator'),
          onOpenArchitecture: () => _navigateTo('architecture'),
          onOpenPrivacy: () => _navigateTo('privacy'),
          onOpenAccessibility: () => _navigateTo('accessibility'),
        );
    }
  }
}
