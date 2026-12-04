import 'package:flutter/material.dart';
import 'package:study_session_planner/utils/app_assets.dart';
import 'package:study_session_planner/utils/app_colors.dart';

/// Screen 2b - shown on Home when there are no sessions.
class EmptyContent extends StatelessWidget {
  const EmptyContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(
                color: AppColors.lavender,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                AppAssets.emptyState,
                size: 44,
                color: AppColors.deepPurple,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No study sessions yet',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tap the + button to plan your first session.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                color: AppColors.mutedText,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}