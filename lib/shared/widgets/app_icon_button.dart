import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';

class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color? iconColor;

  const AppIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 52,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: AppRadius.lg,
        onTap: onTap,
        child: Ink(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.darkCard,
            borderRadius: AppRadius.lg,
            border: Border.all(
              color: AppColors.border,
            ),
            boxShadow: const [
              AppShadows.soft,
            ],
          ),
          child: Icon(
            icon,
            color: iconColor ?? AppColors.darkText,
            size: 22,
          ),
        ),
      ),
    );
  }
}