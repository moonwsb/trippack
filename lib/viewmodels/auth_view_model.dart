import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

/// Login/Register/Forgot Password akışının state'ini yönetir.
/// UI sadece bu ViewModel'i çağırır.
class AuthViewModel extends ChangeNotifier {
  final AuthService _service;

  AuthViewModel({AuthService? service}) : _service = service ?? AuthService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {//loading controll
    _isLoading = value;
    notifyListeners();
  }

  bool isValidEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  Future<String?> login(String email, String password) async {
    if (!isValidEmail(email)) return 'Please enter a valid email address';
    if (password.length < 6) return 'Password must be at least 6 characters';

    _setLoading(true);
    try {
      await _service.signIn(email, password);
      return null;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') return 'No account found for this email';
      if (e.code == 'wrong-password') return 'Incorrect password';
      return e.message ?? 'Login failed';
    } finally {
      _setLoading(false);
    }
  }

  Future<String?> register(String email, String password) async {
    if (!isValidEmail(email)) return 'Please enter a valid email address';
    if (password.length < 6) return 'Password must be at least 6 characters';

    _setLoading(true);
    try {
      await _service.register(email, password);
      return null;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') return 'This email is already registered';
      return e.message ?? 'Registration failed';
    } finally {
      _setLoading(false);
    }
  }

  Future<String?> forgotPassword(String email) async {
    if (!isValidEmail(email)) return 'Please enter a valid email address';

    _setLoading(true);
    try {
      await _service.resetPassword(email);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Password reset failed';
    } finally {
      _setLoading(false);
    }
  }
}
