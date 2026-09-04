import 'package:flutter/material.dart';

import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

import 'package:provider/provider.dart';
import '../../../shared/providers/auth_provider.dart';

class LogoutTile extends StatelessWidget {
  const LogoutTile({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: const Color(0xFF1A1A2E),
            title: const Text("Log Out", style: TextStyle(color: Colors.white)),
            content: const Text("Are you sure you want to log out of BuildMe?", style: TextStyle(color: Colors.white70)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.read<AuthProvider>().signOut();
                },
                child: const Text("Log Out", style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
        );
      },
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(.12),
              borderRadius: AppRadius.lg,
            ),
            child: const Icon(
              Icons.logout_rounded,
              color: Colors.redAccent,
            ),
          ),

          const SizedBox(width: AppSpacing.lg),

          Expanded(
            child: Text(
              "Log Out",
              style: AppTextStyles.onDark(
                AppTextStyles.titleMedium,
              ).copyWith(
                color: Colors.redAccent,
              ),
            ),
          ),

          const Icon(
            Icons.chevron_right_rounded,
            color: Colors.white54,
          ),
        ],
      ),
    );
  }
}