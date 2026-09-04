import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/providers/user_provider.dart';
import '../../../shared/widgets/app_icon_button.dart';
import '../../../shared/widgets/glass_card.dart';

class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        final user = userProvider.user;

        return GlassCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Asia Image
              ClipRRect(
                borderRadius: AppRadius.xl,
                child: Image.asset(
                  'assets/images/asia.png',
                  width: 95,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: AppSpacing.lg),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good Morning 👋',
                      style: AppTextStyles.subtitleDark(
                        AppTextStyles.bodyMedium,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      user?.name ?? 'Builder',
                      style: AppTextStyles.onDark(
                        AppTextStyles.displayMedium,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Ready to build a better version of yourself today?',
                      style: AppTextStyles.subtitleDark(
                        AppTextStyles.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                children: [
                  const SizedBox(height: 4),

                  Image.asset(
                    'assets/images/logo.png',
                    width: 40,
                  ),

                  const SizedBox(height: 18),

                  AppIconButton(
                    icon: Icons.notifications_none_rounded,
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}