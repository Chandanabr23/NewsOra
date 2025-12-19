import 'package:flutter/material.dart';
import '../core/services/auth_service.dart';
import '../core/services/local_storage_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();
  final LocalStorageService _storage = LocalStorageService();

  Stream<User?> get stream => _service.authState;

  Future<void> register(String email, String pass) async {
    await _service.register(email, pass);
    await _storage.saveEmail(email);
  }

  Future<void> login(String email, String pass) async {
    await _service.login(email, pass);
    await _storage.saveEmail(email);
  }

  Future<void> logout() async {
    await _service.logout();
    await _storage.clearAll();
  }
}
