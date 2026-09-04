import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../shared/providers/focus_provider.dart';
import '../../shared/providers/user_provider.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/gradient_button.dart';

class FocusScreen extends StatelessWidget {
  const FocusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Consumer2<FocusProvider, UserProvider>(
        builder: (context, focusProvider, userProvider, child) {
          final bool isIdle = focusProvider.state == FocusState.idle;
          final bool isWorking = focusProvider.state == FocusState.working;
          
          String asiaImage = "Asia_Neutral.png";
          if (isWorking) asiaImage = "Asia_Serious.png";
          if (focusProvider.state == FocusState.breaking) asiaImage = "Asia_Celebrating.png";

          return Column(
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                  ),
                  Text(
                    isWorking ? "Focus Session" : (isIdle ? "Ready to focus?" : "Break Time"),
                    style: AppTextStyles.onDark(AppTextStyles.titleLarge),
                  ),
                  const SizedBox(width: 48), // Spacer
                ],
              ),

              const Spacer(),

              // Asia Presence
              Center(
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primary.withOpacity(isWorking ? 0.8 : 0.3),
                      width: 4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(isWorking ? 0.4 : 0.1),
                        blurRadius: 50,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: Image.asset(
                      "assets/images/$asiaImage",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.xxl),

              // Timer
              Text(
                focusProvider.timerString,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),

              Text(
                isWorking ? "Keep going, you're doing great!" : (isIdle ? "Asia is waiting for you" : "Time to recharge"),
                style: AppTextStyles.subtitleDark(AppTextStyles.bodyMedium),
              ),

              const Spacer(),

              // Controls
              if (isIdle)
                GradientButton(
                  text: "Start Focusing",
                  onPressed: () => focusProvider.startFocus(userProvider),
                )
              else
                OutlinedButton(
                  onPressed: () => focusProvider.stopTimer(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.redAccent,
                    side: const BorderSide(color: Colors.redAccent),
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                  child: const Text("Stop Session", style: TextStyle(fontWeight: FontWeight.bold)),
                ),

              const SizedBox(height: AppSpacing.xl),
            ],
          );
        },
      ),
    );
  }
}
