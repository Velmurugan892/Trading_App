import 'package:flutter/material.dart';
import '../models/user.dart';

class AuthService with ChangeNotifier {
  final List<User> _users = [
    User(email: 'test@example.com', password: 'password123')
  ]; // Initial user
  User? _currentUser;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  /// Login method
  Future<bool> login(String username, String password) async {
    // Simulate async behavior
    await Future.delayed(Duration(milliseconds: 200));

    final user = _users.firstWhere(
      (user) => user.email == username && user.password == password,
      orElse: () => User(email: '', password: ''),
    );

    if (user.email.isNotEmpty) {
      _currentUser = user;
      notifyListeners();
      return true; // Login successful
    }

    return false; // Login failed
  }

  /// Register method
  Future<bool> register(String username, String password) async {
    await Future.delayed(Duration(milliseconds: 200));

    if (_users.any((user) => user.email == username)) {
      return false; // Username already exists
    }

    final newUser = User(email: username, password: password);
    _users.add(newUser);
    _currentUser = newUser; // Auto-login
    notifyListeners();
    return true; // Registration successful
  }

  /// Logout method
  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
