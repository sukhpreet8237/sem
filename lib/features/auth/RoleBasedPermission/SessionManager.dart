// // ============================================================
// // 📁 lib/core/session_manager.dart
// // Call SessionManager.setUser() right after login succeeds.
// // ============================================================
//
// class SessionManager {
//   SessionManager._();
//
//   static String _role = "";
//   static String _fullName = "";
//   static String _userId = "";
//   static String _token = "";
//
//   static void setUser({
//     required String role,
//     required String fullName,
//     required String userId,
//     required String token,
//   }) {
//     _role = role.toLowerCase().trim();
//     _fullName = fullName;
//     _userId = userId;
//     _token = token;
//
//   }
//
//   static String get role     => _role;
//   static String get fullName => _fullName;
//   static String get userId   => _userId;
//   static String get token => _token;
//
//   static void clear() {
//     _role = "";
//     _fullName = "";
//     _userId = "";
//     _token = "";
//   }
// }


import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  SessionManager._();

  static String _role = "";
  static String _fullName = "";
  static String _userId = "";
  static String _token = "";

  static Future<void> setUser({
    required String role,
    required String fullName,
    required String userId,
    required String token,
  }) async {
    _role = role.toLowerCase().trim();
    _fullName = fullName;
    _userId = userId;
    _token = token;

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("role", _role);
    await prefs.setString("fullName", _fullName);
    await prefs.setString("userId", _userId);
    await prefs.setString("token", _token);
  }

  static String get role => _role;
  static String get fullName => _fullName;
  static String get userId => _userId;
  static String get token => _token;

  static Future<void> clear() async {
    _role = "";
    _fullName = "";
    _userId = "";
    _token = "";

    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("role");
    await prefs.remove("fullName");
    await prefs.remove("userId");
    await prefs.remove("token");
  }
}