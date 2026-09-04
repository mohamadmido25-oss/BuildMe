import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _user;

  UserProvider() {
    // مستخدم افتراضي للتجربة حالياً
    _user = const UserModel(
      id: '1',
      name: 'Mohamed',
      email: 'mido@buildme.ai',
      avatar: 'assets/images/avatar.png',
      level: 5,
      xp: 450,
    );
  }

  UserModel? get user => _user;

  bool get isLoggedIn => _user != null;

  void setUser(UserModel user) {
    _user = user;
    notifyListeners();
  }

  void logout() {
    _user = null;
    notifyListeners();
  }

  void addXp(int amount) {
    if (_user == null) return;
    
    int newXp = _user!.xp + amount;
    int newLevel = _user!.level;
    
    // Level up logic (every 1000 XP)
    if (newXp >= (newLevel * 1000)) {
      newLevel++;
    }
    
    _user = _user!.copyWith(xp: newXp, level: newLevel);
    notifyListeners();
    
    // Sync to cloud
    FirebaseFirestore.instance
        .collection('users')
        .doc(_user!.id)
        .set({'xp': newXp, 'level': newLevel}, SetOptions(merge: true));
  }

  Future<void> updatePlace(String tag, double lat, double lng) async {
    if (_user == null) return;

    final updatedPlaces = Map<String, Map<String, double>>.from(_user!.places);
    updatedPlaces[tag] = {'lat': lat, 'lng': lng};

    _user = _user!.copyWith(places: updatedPlaces);
    notifyListeners();

    // Sync to Firestore
    await FirebaseFirestore.instance
        .collection('users')
        .doc(_user!.id)
        .set({'places': updatedPlaces}, SetOptions(merge: true));
  }
}