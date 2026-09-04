import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import 'suggestion_chip.dart';

class QuickPrompt extends StatelessWidget {
  const QuickPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: const [
        SuggestionChip(
          title: "Plan my day",
        ),
        SuggestionChip(
          title: "Analyze today",
        ),
        SuggestionChip(
          title: "Build a habit",
        ),
        SuggestionChip(
          title: "Motivate me",
        ),
        SuggestionChip(
          title: "Weekly report",
        ),
        SuggestionChip(
          title: "Focus mode",
        ),
      ],
    );
  }
}