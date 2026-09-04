import 'package:flutter/material.dart';

import '../../shared/widgets/app_scaffold.dart';
import '../../core/constants/app_spacing.dart';

import 'widgets/analytics_header.dart';
import 'widgets/analytics_hero_card.dart';
import 'widgets/analytics_tabs.dart';

import 'widgets/completion_rate_card.dart';
import 'widgets/weekly_tasks_card.dart';
import 'widgets/productivity_gauge_card.dart';

import 'widgets/category_progress_card.dart';
import 'widgets/donut_chart_card.dart';

import 'widgets/heatmap_card.dart';
import 'widgets/productivity_chart_card.dart';
import 'widgets/in_body_stats_card.dart';

import 'widgets/ai_insight_card.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AnalyticsHeader(),

            const SizedBox(height: 24),

            const AnalyticsHeroCard(),

            const SizedBox(height: 20),

            const InBodyStatsCard(),

            const SizedBox(height: 20),

            const AnalyticsTabs(),

            const SizedBox(height: 24),

            LayoutBuilder(
              builder: (context, constraints) {
                final mobile = constraints.maxWidth < 850; // زيادة العتبة لـ 850 لضمان مساحة أكبر للكروت

                if (mobile) {
                  return Column(
                    children: [
                      const CompletionRateCard(),
                      const SizedBox(height: 18),

                      const WeeklyTasksCard(),
                      const SizedBox(height: 18),

                      const ProductivityGaugeCard(),
                      const SizedBox(height: 18),

                      const CategoryProgressCard(),
                      const SizedBox(height: 18),

                      const DonutChartCard(),
                      const SizedBox(height: 18),

                      const HeatmapCard(),
                      const SizedBox(height: 18),

                      const ProductivityChartCard(),
                    ],
                  );
                }

                return Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Expanded(child: CompletionRateCard()),
                        SizedBox(width: AppSpacing.lg),
                        Expanded(child: WeeklyTasksCard()),
                        SizedBox(width: AppSpacing.lg),
                        Expanded(child: ProductivityGaugeCard()),
                      ],
                    ),

                    SizedBox(height: AppSpacing.xl),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Expanded(
                          flex: 2,
                          child: CategoryProgressCard(),
                        ),
                        SizedBox(width: AppSpacing.lg),
                        Expanded(
                          child: DonutChartCard(),
                        ),
                      ],
                    ),

                    SizedBox(height: AppSpacing.xl),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Expanded(child: HeatmapCard()),
                        SizedBox(width: AppSpacing.lg),
                        Expanded(child: ProductivityChartCard()),
                      ],
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),

            const AIInsightCard(),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}