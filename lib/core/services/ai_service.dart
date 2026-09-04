import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class AiService {
  static const String _apiKey = 'AQ.Ab8RN6JTDq-sAUPbHT31nXKqsy3sT4VA-DyCXVvICybJKSDOSA';
  static const String _modelName = 'gemini-3.6-flash';

  static final GenerativeModel _model = GenerativeModel(
    model: _modelName,
    apiKey: _apiKey,
  );

  static ChatSession startChat({List<Content>? history}) {
    return _model.startChat(history: history);
  }

  static Future<String?> sendMessage(ChatSession session, String message) async {
    try {
      final response = await session.sendMessage(Content.text(message));
      return response.text;
    } catch (e) {
      debugPrint("AiService sendMessage error: $e");
      return 'خطأ في الاتصال: $e';
    }
  }

  static Future<String?> generateResponse(String prompt) async {
    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text;
    } catch (e) {
      debugPrint("AiService generateResponse error: $e");
      return 'خطأ في الاتصال: $e';
    }
  }

  static Future<String?> analyzeImage(Uint8List imageBytes, String prompt) async {
    try {
      final content = [
        Content.multi([
          TextPart(prompt),
          DataPart('image/jpeg', imageBytes),
        ])
      ];
      final response = await _model.generateContent(content);
      return response.text;
    } catch (e) {
      debugPrint("AiService analyzeImage error: $e");
      return 'خطأ في تحليل الصورة: $e';
    }
  }
}
