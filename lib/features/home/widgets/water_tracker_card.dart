import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/providers/health_provider.dart';
import '../../../shared/widgets/glass_card.dart';

class WaterTrackerCard extends StatelessWidget {
  const WaterTrackerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HealthProvider>(
      builder: (context, health, child) {
        return GlassCard(
          child: Row(
            children: [
              // Icon/Visual
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    width: 50,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white24),
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    width: 50,
                    height: 70 * health.waterProgress,
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 20),
                    child: Icon(Icons.water_drop_rounded, color: Colors.white, size: 24),
                  ),
                ],
              ),

              const SizedBox(width: AppSpacing.lg),

              // Text Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hydration Goal",
                      style: AppTextStyles.subtitleDark(AppTextStyles.bodySmall),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${health.waterIntakeMl} / ${health.dailyWaterGoalMl} ml",
                      style: AppTextStyles.onDark(AppTextStyles.headlineSmall),
                    ),
                  ],
                ),
              ),

              // Add Button
              GestureDetector(
                onTap: () => health.addWater(250),
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.2),
                    borderRadius: AppRadius.lg,
                  ),
                  child: const Icon(Icons.add_rounded, color: AppColors.primary),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}