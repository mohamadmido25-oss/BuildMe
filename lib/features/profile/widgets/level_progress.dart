import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

import 'package:provider/provider.dart';
import '../../../shared/providers/user_provider.dart';

class LevelProgress extends StatelessWidget {
  const LevelProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        final user = userProvider.user;
        final level = user?.level ?? 1;
        final xp = user?.xp ?? 0;
        final nextLevelXp = level * 1000; // مثال بسيط لحساب الـ XP
        final progress = xp / nextLevelXp;

        return GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Level Progress",
                style: AppTextStyles.onDark(
                  AppTextStyles.titleLarge,
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withOpacity(.12),
                    ),
                    child: Center(
                      child: Text(
                        level.toString(),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: AppSpacing.lg),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Level $level",
                          style: AppTextStyles.onDark(
                            AppTextStyles.titleMedium,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          "$xp / $nextLevelXp XP",
                          style: AppTextStyles.subtitleDark(
                            AppTextStyles.bodyMedium,
                          ),
                        ),

                        const SizedBox(height: 12),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 10,
                            backgroundColor: Colors.white12,
                            valueColor:
                            const AlwaysStoppedAnimation(
                              AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.md),

              Text(
                "${nextLevelXp - xp} XP remaining to reach Level ${level + 1} 🚀",
                style: AppTextStyles.subtitleDark(
                  AppTextStyles.bodySmall,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}