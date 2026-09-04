import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  bool _isLoading = false;
  int _currentTabIndex = 0;

  bool get isLoading => _isLoading;
  int get currentTabIndex => _currentTabIndex;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setTab(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }
}