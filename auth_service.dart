import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import 'database_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final _db = DatabaseService();

  // ── Password hashing (replaces werkzeug.security) ────────────────────────

  static String _hashPassword(String password) {
    const salt = 'brt_peshawar_2024_salt';
    final bytes = utf8.encode(password + salt);
    return sha256.convert(bytes).toString();
  }

  static bool _checkPassword(String plain, String hash) =>
      _hashPassword(plain) == hash;

  // ── Session (replaces Flask session) ─────────────────────────────────────

  Future<void> _saveSession(int userId, String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('user_id', userId);
    await prefs.setString('username', username);
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_id');
    await prefs.remove('username');
  }

  Future<String?> getSessionUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey('user_id');
  }

  // ── Auth operations ───────────────────────────────────────────────────────

  /// Returns null on success, or an error message string.
  Future<String?> signup({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final u = username.trim();
    final e = email.trim();

    if (u.isEmpty || e.isEmpty || password.isEmpty) {
      return 'All fields are required';
    }
    if (password != confirmPassword) {
      return 'Passwords do not match';
    }
    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    final existing = await _db.getUserByUsernameOrEmail(u, e);
    if (existing != null) {
      return 'Username or email already exists';
    }

    final user = User(
      username: u,
      email: e,
      passwordHash: _hashPassword(password),
    );

    try {
      await _db.insertUser(user);
      return null; // success
    } catch (_) {
      return 'Error creating account. Please try again.';
    }
  }

  /// Returns null on success, or an error message string.
  Future<String?> login({
    required String username,
    required String password,
  }) async {
    final u = username.trim();
    if (u.isEmpty || password.isEmpty) {
      return 'Please enter username and password';
    }

    final user = await _db.getUserByUsername(u);
    if (user == null || !_checkPassword(password, user.passwordHash)) {
      return 'Invalid username or password';
    }

    await _saveSession(user.id!, user.username);
    return null; // success
  }

  Future<void> logout() => clearSession();
}
