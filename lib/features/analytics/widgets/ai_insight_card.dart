import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../shared/providers/app_provider.dart';
import '../../../shared/providers/task_provider.dart';
import '../../../shared/providers/health_provider.dart';

class AIInsightCard extends StatelessWidget {
  const AIInsightCard({super.key});

  void _showInsightDetails(BuildContext context, String insightText) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF181829),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (bottomSheetContext) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_awesome_rounded, color: AppColors.primary, size: 28),
                  const SizedBox(width: 10),
                  Text(
                    "Asia's Deep Analysis",
                    style: AppTextStyles.onDark(AppTextStyles.headlineSmall),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                insightText,
                style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.5),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: AppRadius.md),
                  ),
                  icon: const Icon(Icons.chat_bubble_outline_rounded, color: Colors.white),
                  label: const Text("Discuss with Asia", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  onPressed: () {
                    Navigator.pop(bottomSheetContext);
                    context.read<AppProvider>().setTab(2); // التوجه لشاشة آسيا
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = context.watch<TaskProvider>();
    final healthProvider = context.watch<HealthProvider>();

    final rate = (taskProvider.completionRate * 100).toInt();
    final water = healthProvider.waterIntakeMl;

    final dynamicInsight = "إنجازك اليوم $rate% مع استهلاك $water مل من الماء. نمطك يُظهر إنتاجية متصاعدة في فترات الصباح؛ حافظ على هذا الزخم لتتجاوز أهدافك الأسبوعية!";

    return GlassCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: AppRadius.xl,
            child: Image.asset(
              "assets/images/asia.png",
              width: 75,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "AI Insight",
                      style: AppTextStyles.onDark(
                        AppTextStyles.titleLarge,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  dynamicInsight,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(50, 30),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () => _showInsightDetails(context, dynamicInsight),
                      child: const Text("Explain More", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 13)),
                    ),
                    const SizedBox(width: 16),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(50, 30),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () => _showInsightDetails(context, "$dynamicInsight\n\nتوصية إضافية: قم بجدولة المهام ذات الأولوية العالية قبل صلاة الظهر مباشرة لضمان أعلى مستويات التركيز الذهني."),
                      child: const Text("View Full Analysis", style: TextStyle(color: Colors.white60, fontSize: 13)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
