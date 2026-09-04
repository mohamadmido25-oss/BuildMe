import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import 'package:image_picker/image_picker.dart';
import '../../../shared/providers/asia_provider.dart';
import '../../../shared/providers/task_provider.dart';
import '../../../shared/providers/health_provider.dart';

class InputBar extends StatefulWidget {
  const InputBar({super.key});

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  final TextEditingController _controller = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      final taskProvider = context.read<TaskProvider>();
      final healthProvider = context.read<HealthProvider>();
      context.read<AsiaProvider>().sendChatMessage(text, taskProvider, healthProvider);
      _controller.clear();
    }
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null && mounted) {
      final bytes = await image.readAsBytes();
      if (!mounted) return;
      final healthProvider = context.read<HealthProvider>();
      context.read<AsiaProvider>().analyzeInBodyImage(bytes, healthProvider);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .05),
        borderRadius: AppRadius.xl,
        border: Border.all(
          color: Colors.white.withValues(alpha: .08),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: _pickImage,
            child: Container(
              width: 40,
              height: 40,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add_a_photo_rounded,
                color: Colors.white70,
                size: 20,
              ),
            ),
          ),
          Expanded(
            child: TextField(
              controller: _controller,
              style: const TextStyle(
                color: Colors.white,
              ),
              onSubmitted: (_) => _sendMessage(),
              decoration: InputDecoration(
                hintText: "Ask Asia anything...",
                hintStyle: TextStyle(
                  color: Colors.white.withValues(alpha: .45),
                ),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),

          GestureDetector(
            onTap: () {
              // TODO: Implement Voice
            },
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.mic_rounded,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.sm),

          GestureDetector(
            onTap: _sendMessage,
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}