import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/providers/health_provider.dart';
import '../../../shared/widgets/glass_card.dart';

class InBodyStatsCard extends StatelessWidget {
  const InBodyStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HealthProvider>(
      builder: (context, health, child) {
        final inBody = health.latestInBody;
        if (inBody == null) return const SizedBox.shrink();

        return GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Body Composition",
                style: AppTextStyles.onDark(AppTextStyles.titleLarge),
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _stat("Weight", "${inBody.weight}kg", Colors.blue),
                  _stat("Fat", "${inBody.bodyFatPercentage}%", Colors.orange),
                  _stat("Muscle", "${inBody.skeletalMuscleMass}kg", Colors.green),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                "BMR: ${inBody.bmr.toInt()} kcal/day",
                style: AppTextStyles.subtitleDark(AppTextStyles.bodyMedium),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _stat(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: AppTextStyles.onDark(AppTextStyles.headlineSmall).copyWith(color: color)),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.subtitleDark(AppTextStyles.bodySmall)),
      ],
    );
  }
}
