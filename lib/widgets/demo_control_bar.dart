import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_typography.dart';

enum DemoScenario {
  scenarioA, // Successful Reading
  scenarioB, // Hesitation Pause
  scenarioC, // Pronunciation Mismatch (Hero Hackathon Scenario)
}

class DemoControlBar extends StatefulWidget {
  final bool isAutoRunning;
  final int currentStep;
  final DemoScenario activeScenario;
  final ValueChanged<DemoScenario> onScenarioChanged;
  final VoidCallback onStartAutoDemo;
  final VoidCallback onStopAutoDemo;
  final Function(int step) onJumpToStep;
  final VoidCallback onReset;

  const DemoControlBar({
    super.key,
    required this.isAutoRunning,
    required this.currentStep,
    required this.activeScenario,
    required this.onScenarioChanged,
    required this.onStartAutoDemo,
    required this.onStopAutoDemo,
    required this.onJumpToStep,
    required this.onReset,
  });

  @override
  State<DemoControlBar> createState() => _DemoControlBarState();
}

class _DemoControlBarState extends State<DemoControlBar> {
  bool _isMinimized = false;

  final List<String> _stepLabels = [
    '1. Ready',
    '2. Child Reads',
    '3. AI Detection',
    '4. Adapt Text',
    '5. Phonetic Help',
    '6. Retry Decoded',
    '7. Reward +10',
  ];

  @override
  Widget build(BuildContext context) {
    if (_isMinimized) {
      return Positioned(
        bottom: 16,
        right: 16,
        child: FloatingActionButton.extended(
          onPressed: () => setState(() => _isMinimized = false),
          backgroundColor: const Color(0xFF0F1B30),
          icon: const Icon(Icons.videocam_rounded, color: AppColors.cyanBright, size: 20),
          label: Text(
            'Demo Control Bar',
            style: AppTypography.badge(color: AppColors.cyanBright),
          ),
        ),
      );
    }

    return Positioned(
      bottom: 16,
      left: 20,
      right: 20,
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1000),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xEE0B1528),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.cyanBright.withOpacity(0.5), width: 1.5),
            boxShadow: const [
              BoxShadow(
                color: Colors.black54,
                blurRadius: 20,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Top Bar: Demo Mode Indicator & Scenario Selectors
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Demo Indicator & Mode Badge
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryCyan.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppColors.cyanBright.withOpacity(0.4),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: const BoxDecoration(
                                color: AppColors.cyanBright,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'DEMO INFERENCE MODE',
                              style: AppTypography.badge(
                                color: AppColors.cyanBright,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // 3 Scenario Selector Buttons
                      Row(
                        children: [
                          _buildScenarioChip(
                            label: 'Scenario A: Fluent',
                            scenario: DemoScenario.scenarioA,
                          ),
                          _buildScenarioChip(
                            label: 'Scenario B: Hesitation',
                            scenario: DemoScenario.scenarioB,
                          ),
                          _buildScenarioChip(
                            label: 'Scenario C: Mismatch (Hero)',
                            scenario: DemoScenario.scenarioC,
                            isHero: true,
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Actions: Auto Play, Reset, Minimize
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: widget.isAutoRunning
                            ? widget.onStopAutoDemo
                            : widget.onStartAutoDemo,
                        icon: Icon(
                          widget.isAutoRunning ? Icons.pause : Icons.play_arrow_rounded,
                          size: 16,
                        ),
                        label: Text(
                          widget.isAutoRunning ? 'Pause Flow' : '▶ Play 60s Flow',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: widget.isAutoRunning
                              ? AppColors.accentAmber
                              : AppColors.primaryCyan,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: widget.onReset,
                        tooltip: 'Reset Demo State',
                        icon: const Icon(Icons.refresh, color: AppColors.textSecondary, size: 20),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _isMinimized = true),
                        tooltip: 'Minimize Demo Control',
                        icon: const Icon(Icons.keyboard_arrow_down,
                            color: AppColors.textMuted, size: 20),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Step Jump Bar
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_stepLabels.length, (index) {
                    final isCurrent = widget.currentStep == index;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: ActionChip(
                        label: Text(
                          _stepLabels[index],
                          style: TextStyle(
                            color: isCurrent ? Colors.white : AppColors.textSecondary,
                            fontSize: 11,
                            fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                        backgroundColor:
                            isCurrent ? AppColors.primaryCyan : AppColors.surfaceElevated,
                        side: BorderSide(
                          color: isCurrent ? AppColors.cyanBright : AppColors.surfaceGlassBorder,
                          width: 1,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 0),
                        onPressed: () => widget.onJumpToStep(index),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScenarioChip({
    required String label,
    required DemoScenario scenario,
    bool isHero = false,
  }) {
    final isSelected = widget.activeScenario == scenario;
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: InkWell(
        onTap: () => widget.onScenarioChanged(scenario),
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isSelected
                ? (isHero ? AppColors.accentAmber : AppColors.primaryCyan)
                : AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: isSelected
                  ? (isHero ? AppColors.amberBright : AppColors.cyanBright)
                  : Colors.transparent,
              width: 1,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.textMuted,
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
