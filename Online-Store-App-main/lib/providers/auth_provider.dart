import 'package:flutter/material.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoggedIn = false;
  final List<User> _registeredUsers = [];

  User? get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  // Check if email is registered
  bool isEmailRegistered(String email) {
    return _registeredUsers.any((user) => user.email == email);
  }

  // Login with email and password
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    
    final existingUser = _registeredUsers.firstWhere(
      (user) => user.email == email,
      orElse: () => User(id: '', name: '', email: ''),
    );

    // Check if user exists and password matches
    if (existingUser.id.isNotEmpty && existingUser.password == password) {
      _user = existingUser;
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  // Sign up new user with password
  Future<bool> signup(String name, String email, String password, String phone, int age, String address) async {
    await Future.delayed(const Duration(seconds: 1));

    if (isEmailRegistered(email)) {
      return false; // Email already exists
    }

    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      phone: phone,
      address: address,
      age: age,
      password: password, // Store password
    );

    _registeredUsers.add(newUser);
    _user = newUser;
    _isLoggedIn = true;
    notifyListeners();
    
    return true;
  }

  void logout() {
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateProfile(User updatedUser) {
    _user = updatedUser;
    final index = _registeredUsers.indexWhere((user) => user.id == updatedUser.id);
    if (index != -1) {
      _registeredUsers[index] = updatedUser;
    }
    notifyListeners();
  }
}