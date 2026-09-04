import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/services/auth_service.dart';
import 'task_provider.dart';
import 'health_provider.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;
  TaskProvider? _taskProvider;
  HealthProvider? _healthProvider;

  AuthProvider() {
    _authService.authStateChanges.listen((User? user) {
      _user = user;
      if (user != null) {
        _triggerSync();
      }
      notifyListeners();
    });
  }

  void updateProviders(TaskProvider tp, HealthProvider hp) {
    _taskProvider = tp;
    _healthProvider = hp;
  }

  void _triggerSync() {
    _taskProvider?.syncFromCloud();
    _healthProvider?.syncFromCloud();
  }

  User? get user => _user;
  bool get isAuthenticated => _user != null;

  Future<void> signIn(String email, String password) async {
    await _authService.signIn(email, password);
  }

  Future<void> signUp(String email, String password) async {
    await _authService.signUp(email, password);
  }

  Future<void> signInWithGoogle() async {
    await _authService.signInWithGoogle();
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }
}
