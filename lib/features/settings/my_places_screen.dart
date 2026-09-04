import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/services/location_service.dart';
import '../../shared/providers/user_provider.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/glass_card.dart';

class MyPlacesScreen extends StatefulWidget {
  const MyPlacesScreen({super.key});

  @override
  State<MyPlacesScreen> createState() => _MyPlacesScreenState();
}

class _MyPlacesScreenState extends State<MyPlacesScreen> {
  bool _isSetting = false;

  Future<void> _setPlace(String tag) async {
    setState(() => _isSetting = true);
    try {
      final position = await LocationService.getCurrentLocation();
      if (position != null) {
        if (!mounted) return;
        await context.read<UserProvider>().updatePlace(
              tag,
              position.latitude,
              position.longitude,
            );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$tag location set successfully! 📍")),
        );
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Could not get current location. Enable GPS.")),
        );
      }
    } finally {
      if (mounted) setState(() => _isSetting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            "My Places",
            style: AppTextStyles.onDark(AppTextStyles.headlineLarge),
          ),
          const SizedBox(height: 6),
          Text(
            "Define your primary locations for auto-check-in",
            style: AppTextStyles.subtitleDark(AppTextStyles.bodyMedium),
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (_isSetting)
            const Center(child: Padding(
              padding: EdgeInsets.all(20.0),
              child: CircularProgressIndicator(color: AppColors.primary),
            )),
          Expanded(
            child: ListView(
              children: [
                _placeTile("Home", Icons.home_rounded, Colors.blue),
                const SizedBox(height: AppSpacing.lg),
                _placeTile("Work", Icons.work_rounded, Colors.orange),
                const SizedBox(height: AppSpacing.lg),
                _placeTile("Gym", Icons.fitness_center_rounded, Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeTile(String tag, IconData icon, Color color) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        final places = userProvider.user?.places ?? {};
        final isSet = places.containsKey(tag);

        return GlassCard(
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: AppRadius.lg,
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tag, style: AppTextStyles.onDark(AppTextStyles.titleMedium)),
                    const SizedBox(height: 4),
                    Text(
                      isSet ? "Location Saved ✅" : "Not Set Yet",
                      style: TextStyle(
                        color: isSet ? Colors.greenAccent : Colors.white38,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () => _setPlace(tag),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary.withOpacity(0.2),
                  foregroundColor: AppColors.primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: AppRadius.md),
                ),
                child: const Text("Set"),
              ),
            ],
          ),
        );
      },
    );
  }
}
