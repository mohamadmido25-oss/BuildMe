import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/services/notification_service.dart';
import 'user_provider.dart';

enum FocusState { idle, working, breaking }

class FocusProvider extends ChangeNotifier {
  FocusState _state = FocusState.idle;
  int _secondsRemaining = 25 * 60; // 25 minutes default
  Timer? _timer;
  
  // Settings
  final int workDuration = 25 * 60;
  final int breakDuration = 5 * 60;

  FocusState get state => _state;
  int get secondsRemaining => _secondsRemaining;
  String get timerString {
    final minutes = (_secondsRemaining / 60).floor().toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  void startFocus(UserProvider userProvider) {
    if (_timer != null) return;
    
    _state = FocusState.working;
    _secondsRemaining = workDuration;
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        
        // Voice triggers
        if (_secondsRemaining == 10 * 60) {
          NotificationService.speak("يا بطل، فاضل 10 دقايق، كمل تركيزك!");
        } else if (_secondsRemaining == 60) {
          NotificationService.speak("آخر دقيقة! هانت يا بطل.");
        }
        
        notifyListeners();
      } else {
        _timer?.cancel();
        _timer = null;
        _handleSessionComplete(userProvider);
      }
    });
    notifyListeners();
  }

  void _handleSessionComplete(UserProvider userProvider) {
    if (_state == FocusState.working) {
      NotificationService.showNotification(
        id: 500,
        title: "عاش يا بطل! 🎉",
        body: "خلصت جلسة التركيز بنجاح. خد بريك 5 دقايق.",
      );
      
      // Reward XP
      userProvider.addXp(50); 
      
      _state = FocusState.breaking;
      _secondsRemaining = breakDuration;
      startBreak();
    } else {
      _state = FocusState.idle;
      _secondsRemaining = workDuration;
    }
    notifyListeners();
  }

  void startBreak() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        notifyListeners();
      } else {
        _timer?.cancel();
        _timer = null;
        _state = FocusState.idle;
        _secondsRemaining = workDuration;
        NotificationService.showNotification(
          id: 501,
          title: "البريك خلص! ⏱️",
          body: "جاهز تبدأ جلسة تركيز جديدة؟",
        );
        notifyListeners();
      }
    });
  }

  void stopTimer() {
    _timer?.cancel();
    _timer = null;
    _state = FocusState.idle;
    _secondsRemaining = workDuration;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
