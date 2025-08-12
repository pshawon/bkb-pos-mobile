import 'package:flutter/material.dart';
import 'package:bank_pos/models/user_model.dart';
import 'package:bank_pos/service/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _user;
  UserModel? get user => _user;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<bool> login(String userId, String password) async {
    _setLoading(true);

    final user = await _authService.login(userId, password);
    _setLoading(false);

    if (user != null) {
      _user = user;
      notifyListeners();
      return true;
    } else {
      _setError('Login failed. Please check your credentials.');
      return false;
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? value) {
    _error = value;
    notifyListeners();
  }

  void clearError() {
    _setError(null);
  }
}
