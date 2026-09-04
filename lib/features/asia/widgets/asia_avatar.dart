import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/providers/asia_provider.dart';

class AsiaAvatar extends StatelessWidget {
  const AsiaAvatar({super.key});

  String _getEmotionPath(AsiaEmotion emotion) {
    switch (emotion) {
      case AsiaEmotion.happy: return "Asia_Happy.png";
      case AsiaEmotion.sad: return "Asia_Sad.png";
      case AsiaEmotion.angry: return "Asia_Angry.png";
      case AsiaEmotion.thinking: return "Asia_Thinking.png";
      case AsiaEmotion.excited: return "Asia_Excited.png";
      case AsiaEmotion.greeting: return "Asia_Greeting.png";
      case AsiaEmotion.laughing: return "Asia_Laughing.png";
      case AsiaEmotion.surprised: return "Asia_Surprised.png";
      case AsiaEmotion.confident: return "Asia_Confident.png";
      case AsiaEmotion.celebrating: return "Asia_Celebrating.png";
      case AsiaEmotion.motivating: return "Asia_Motivating.png";
      case AsiaEmotion.empathetic: return "Asia_Empathetic.png";
      case AsiaEmotion.worried: return "asia_worried.png";
      case AsiaEmotion.serious: return "Asia_Serious.png";
      case AsiaEmotion.curious: return "Asia_Curious.png";
      case AsiaEmotion.sleepy: return "Asia_Sleepy.png";
      case AsiaEmotion.tired: return "asia_tired.png";
      case AsiaEmotion.proud: return "Asia_Proud.png";
      case AsiaEmotion.calm: return "Asia_Calm.png";
      default: return "Asia_Neutral.png";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AsiaProvider>(
      builder: (context, asiaProvider, child) {
        final imageName = _getEmotionPath(asiaProvider.currentEmotion);

        return Center(
          child: Container(
            width: 170,
            height: 170,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary.withOpacity(.35),
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(.25),
                  blurRadius: 40,
                  spreadRadius: 6,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: Image.asset(
                  "assets/images/$imageName",
                  key: ValueKey(imageName),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}