
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/storage_service.dart';

class AuthProvider with ChangeNotifier {
  final StorageService _storageService = StorageService();
  User? _currentUser;
  bool _isLoggedIn = false;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;

  Future<bool> signUp(User user) async {
    _setLoading(true);
    try {
      await _storageService.saveUser(user);
      _setLoading(false);
      return true;
    } catch (e) {
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signIn(String email, String password) async {
    _setLoading(true);
    final user = await _storageService.getUser();
    if (user != null && user.email == email && user.password == password) {
      _currentUser = user;
      _isLoggedIn = true;
      _setLoading(false);
      notifyListeners();
      return true;
    }
    _setLoading(false);
    return false;
  }

  Future<void> signOut() async {
    _currentUser = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  Future<void> updateUser(User user) async {
    await _storageService.saveUser(user);
    _currentUser = user;
    notifyListeners();
  }

  Future<bool> updateEmail(String newEmail, String password) async {
    if (_currentUser != null && _currentUser!.password == password) {
      _currentUser!.email = newEmail;
      await _storageService.saveUser(_currentUser!);
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> updatePassword(String currentPassword, String newPassword) async {
    if (_currentUser != null && _currentUser!.password == currentPassword) {
      _currentUser!.password = newPassword;
      await _storageService.saveUser(_currentUser!);
      notifyListeners();
      return true;
    }
    return false;
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
