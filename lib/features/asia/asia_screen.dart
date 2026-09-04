import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../shared/widgets/app_scaffold.dart';
import '../../core/constants/app_spacing.dart';
import '../../shared/providers/asia_provider.dart';
import '../../shared/providers/task_provider.dart';
import '../../shared/providers/health_provider.dart';

import 'widgets/asia_header.dart';
import 'widgets/asia_avatar.dart';
import 'widgets/asia_card.dart';
import 'widgets/chat_bubble.dart';
import 'widgets/input_bar.dart';
import 'widgets/quick_prompt.dart';

class AsiaScreen extends StatefulWidget {
  const AsiaScreen({super.key});

  @override
  State<AsiaScreen> createState() => _AsiaScreenState();
}

class _AsiaScreenState extends State<AsiaScreen> {
  final ScrollController _scrollController = ScrollController();

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Column(
        children: [
          const AsiaHeader(),

          const SizedBox(height: AppSpacing.xl),

          Expanded(
            child: Consumer2<AsiaProvider, TaskProvider>(
              builder: (context, asiaProvider, taskProvider, child) {
                // التمرير للأسفل عند وصول رسالة جديدة
                _scrollToBottom();

                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  itemCount: asiaProvider.messages.length + (asiaProvider.isTyping ? 1 : 0),
                  itemBuilder: (context, index) {
                    // لو آخر عنصر وهو جاري الكتابة
                    if (index == asiaProvider.messages.length) {
                      return const ChatBubble(
                        message: "جاري التفكير...",
                        isUser: false,
                      );
                    }

                    final msg = asiaProvider.messages[index];
                    return ChatBubble(
                      message: msg.text,
                      isUser: msg.isUser,
                    );
                  },
                );
              },
            ),
          ),

          const _QuickActions(),

          const InputBar(),

          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        child: Row(
          children: [
            _actionChip(
              context,
              label: "Plan my day 📅",
              onTap: () {
                final ap = context.read<AsiaProvider>();
                final tp = context.read<TaskProvider>();
                final hp = context.read<HealthProvider>();
                ap.generateDailyPlan(tp, hp);
              },
            ),
            const SizedBox(width: AppSpacing.sm),
            _actionChip(
              context,
              label: "How is my health? 🏥",
              onTap: () {
                final ap = context.read<AsiaProvider>();
                final tp = context.read<TaskProvider>();
                final hp = context.read<HealthProvider>();
                ap.sendChatMessage("حللي حالتي الصحية النهاردة بناءً على الميه والـ InBody", tp, hp);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionChip(BuildContext context, {required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white10),
        ),
        child: Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ),
    );
  }
}