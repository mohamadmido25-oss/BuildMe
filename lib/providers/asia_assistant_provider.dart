import 'package:flutter/material.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class AsiaAssistantProvider with ChangeNotifier {
  final List<ChatMessage> _messages = [
    ChatMessage(
      text: 'أهلاً بك! أنا آسيا، رفيقتك الذكية في BuildMe. جاهزة لمساعدتك في تنظيم يومك، الالتزام بعاداتك، وكسر التسويف. تحب نبدأ بإيه؟',
      isUser: false,
      timestamp: DateTime.now(),
    ),
  ];

  bool _isLoading = false;

  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    _messages.add(ChatMessage(
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    ));
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 900));
    _messages.add(ChatMessage(
      text: 'معاك خطوة بخطوة! المهم نبدأ بأبسط حاجة ممكنة دلوقتي، الاستمرارية هي السر.',
      isUser: false,
      timestamp: DateTime.now(),
    ));

    _isLoading = false;
    notifyListeners();
  }
}
