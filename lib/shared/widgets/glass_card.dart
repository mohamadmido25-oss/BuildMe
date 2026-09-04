import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/constants/app_spacing.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final double blur;
  final BorderRadius? borderRadius;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.blur = 20,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    Widget card = ClipRRect(
      borderRadius: borderRadius ?? AppRadius.xl,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: blur,
          sigmaY: blur,
        ),
        child: Container(
          padding: padding ??
              const EdgeInsets.all(
                AppSpacing.cardPadding,
              ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.06),
            borderRadius: borderRadius ?? AppRadius.xl,
            border: Border.all(
              color: Colors.white.withOpacity(.10),
              width: 1,
            ),
            boxShadow: const [
              AppShadows.card,
            ],
          ),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      return InkWell(
        borderRadius: borderRadius ?? AppRadius.xl,
        onTap: onTap,
        child: card,
      );
    }

    return card;
  }
}