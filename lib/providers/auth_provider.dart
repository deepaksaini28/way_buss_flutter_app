import 'package:flutter/material.dart';
import '../models/user.dart';

class AuthProvider extends ChangeNotifier {
  User? user;
  UserRole selectedRole = UserRole.student;
  bool isLoading = false;
  String? errorMessage;

  void setRole(UserRole role) {
    selectedRole = role;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 200));

    user = User(
      id: email,
      email: email,
      name: email.split('@').first,
      role: selectedRole,
      token: '',
    );

    isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> register(String email, String password, String name) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 200));

    user = User(
      id: email,
      email: email,
      name: name,
      role: selectedRole,
      token: '',
    );

    isLoading = false;
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    user = null;
    notifyListeners();
  }
}
