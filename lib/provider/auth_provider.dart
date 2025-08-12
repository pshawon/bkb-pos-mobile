import 'package:bank_pos/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:bank_pos/service/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;
  UserModel? _user;
  UserModel? get user => _user;

  Future<bool> login(String userId, String password) async {
    final user = await _authService.login(userId, password);
    if(user != null){
      _isAuthenticated = true;
      _user = user;
      notifyListeners();
      return true;
    } else {
      return false;
    }
  }

  Future<bool> logout() async {
    final success = await _authService.logout();
    if (success){
      _isAuthenticated = false;
      _user = null;
    }
    notifyListeners();
    return success;
  }
}
