import 'package:flutter/material.dart';

import '../../core/constants/app_gradients.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';

class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final double height;
  final bool expanded;

  const GradientButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.height = AppSpacing.buttonHeight,
    this.expanded = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget button = Container(
      height: height,
      decoration: BoxDecoration(
        gradient: AppGradients.primary,
        borderRadius: AppRadius.lg,
        boxShadow: const [
          AppShadows.button,
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppRadius.lg,
          onTap: onPressed,
          child: Center(
            child: Row(
              mainAxisSize:
              expanded ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    color: Colors.white,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                ],
                Text(
                  text,
                  style: AppTextStyles.button.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (expanded) {
      return SizedBox(
        width: double.infinity,
        child: button,
      );
    }

    return button;
  }
}