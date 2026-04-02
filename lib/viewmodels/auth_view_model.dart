import 'package:flutter/material.dart';
import '../data/models/user_profile.dart';

class AuthViewModel extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  UserProfile? currentUser;

  Future<bool> signIn({
    required Future<UserProfile> Function() loginAction,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      currentUser = await loginAction();
      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  void logout() {
    currentUser = null;
    notifyListeners();
  }
}