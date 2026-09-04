import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/services/health_connector_service.dart';

class DeviceSelectorDialog extends StatelessWidget {
  const DeviceSelectorDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: AppRadius.xl),
      backgroundColor: const Color(0xFF1A1A2E),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Select Your Device",
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.lg),
            _deviceTile(
              context,
              name: "Mi Fitness (Xiaomi)",
              icon: Icons.watch_rounded,
              color: Colors.orange,
              onTap: () async {
                final supported = await HealthConnectorService.isAvailable();
                if (supported) {
                  final granted = await HealthConnectorService.requestPermissions();
                  if (granted) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Mi Fitness connected successfully!")),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Health Connect not available on this device.")),
                  );
                }
              },
            ),
            const SizedBox(height: AppSpacing.md),
            _deviceTile(
              context,
              name: "Samsung Health",
              icon: Icons.watch_outlined,
              color: Colors.blue,
              enabled: false,
            ),
            const SizedBox(height: AppSpacing.md),
            _deviceTile(
              context,
              name: "Google Fit",
              icon: Icons.fitness_center_rounded,
              color: Colors.green,
              enabled: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _deviceTile(
    BuildContext context, {
    required String name,
    required IconData icon,
    required Color color,
    bool enabled = true,
    VoidCallback? onTap,
  }) {
    return Opacity(
      opacity: enabled ? 1.0 : 0.4,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: AppRadius.lg,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: AppRadius.lg,
            border: Border.all(color: Colors.white10),
          ),
          child: Row(
            children: [
              Icon(icon, color: color, size: 30),
              const SizedBox(width: AppSpacing.lg),
              Text(name, style: const TextStyle(color: Colors.white, fontSize: 16)),
              const Spacer(),
              if (!enabled)
                const Text("Coming Soon", style: TextStyle(color: Colors.white38, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
