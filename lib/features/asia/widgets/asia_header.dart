import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

class AsiaHeader extends StatelessWidget {
  const AsiaHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Asia AI",
                style: AppTextStyles.onDark(
                  AppTextStyles.headlineMedium,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Your personal productivity coach",
                style: AppTextStyles.subtitleDark(
                  AppTextStyles.bodyMedium,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.05),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.more_vert,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}