import 'package:flutter/material.dart';

import '../../../core/constants/app_radius.dart';

class CalendarButton extends StatelessWidget {
  const CalendarButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.05),
        borderRadius: AppRadius.lg,
        border: Border.all(
          color: Colors.white.withOpacity(.08),
        ),
      ),
      child: const Icon(
        Icons.calendar_month_rounded,
        color: Colors.white,
        size: 22,
      ),
    );
  }
}