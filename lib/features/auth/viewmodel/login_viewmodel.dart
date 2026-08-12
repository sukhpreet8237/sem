import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/model/auth_state_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../../../utils/app_toast.dart';
import '../RoleBasedPermission/SessionManager.dart';
import '../repository/auth_repository.dart';

final loginProvider =
StateNotifierProvider<LoginViewModel, AuthState>(
      (ref) => LoginViewModel(AuthRepository()),
);

class LoginViewModel
    extends StateNotifier<AuthState> {
  final AuthRepository repo;

  LoginViewModel(this.repo) : super(const AuthState());

  void togglePassword() {
    state = state.copyWith(
      obscurePassword: !state.obscurePassword,
    );
  }

  void toggleRemember(bool value) {
    state = state.copyWith(rememberMe: value);
  }

  Future<bool> login(
      String email,
      String password,
      ) async {
    try {
      state = state.copyWith(loading: true);

      final response = await repo.login(
        email: email,
        password: password,
      );
      debugPrint("LOGIN RESPONSE............. => $response");

      /// NULL RESPONSE
      if (response == null) {
        AppToast.error(
          "Server not responding. Please try again.",
        );
        return false;
      }

      /// SUCCESS
      if (response['success'] == true) {
        final user = response['user'] as Map<String, dynamic>;

        SessionManager.setUser(
          role: user['role'] ?? 'employee',
          fullName: user['full_name'] ?? '',
          userId: user['_id'] ?? '',
          token: response['token'] ?? '',
        );

        // SessionManager.setUser(
        //   role: user['role'] ?? 'employee',
        //   fullName: user['full_name'] ?? '',
        //   userId: user['_id'] ?? '',
        // );

        /// ✅ REMEMBER ME STORAGE
        final prefs = await SharedPreferences.getInstance();

        if (state.rememberMe) {
          await prefs.setString("email", email);
          await prefs.setString("password", password);
          await prefs.setBool("remember", true);

          /// OPTIONAL TOKEN SAVE
          await prefs.setString(
            "token",
            response["token"] ?? "",
          );
        } else {
          await prefs.remove("email");
          await prefs.remove("password");
          await prefs.remove("token");
          await prefs.setBool("remember", false);
        }

        AppToast.success(
          response['message'] ?? "Login successful",
        );

        return true;
      }

      /// API FAILURE MESSAGE
      AppToast.error(
        response['message'] ??
            "Invalid email or password",
      );

      return false;
    } catch (e) {
      debugPrint("LOGIN ERROR => $e");

      AppToast.error(
        "Unable to login right now",
      );

      return false;
    } finally {
      state = state.copyWith(loading: false);
    }
  }


  Future<Map<String, dynamic>> getRememberedUser() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      "remember": prefs.getBool("remember") ?? false,
      "email": prefs.getString("email") ?? "",
      "password": prefs.getString("password") ?? "",
    };
  }
}


















// // ============================================================
// // 📁 lib/features/auth/viewmodel/login_viewmodel.dart
// //
// // CHANGE: After login success, save role via SessionManager.
// // ============================================================
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
// import '../repository/auth_repository.dart';
//
// final loginProvider = StateNotifierProvider<LoginViewModel, bool>(
//       (ref) => LoginViewModel(AuthRepository()),
// );
//
// class LoginViewModel extends StateNotifier<bool> {
//   final AuthRepository repo;
//   LoginViewModel(this.repo) : super(false);
//
//   Future<bool> login(String email, String password) async {
//     try {
//       state = true;
//
//       final Map<String, dynamic>? response =
//       await repo.login(email: email, password: password);
//
//       // ✅ API returns: { "success": true, "user": { "role": "admin", ... } }
//       if (response != null && response['success'] == true) {
//         final user = response['user'] as Map<String, dynamic>;
//
//         // ✅ Save to session — THIS IS THE KEY ADDITION
//         SessionManager.setUser(
//           role:     user['role']      ?? 'employe',
//           fullName: user['full_name'] ?? '',
//           userId:   user['_id']       ?? '',
//         );
//         return true;
//       }
//       return false;
//     } catch (e) {
//       print("Login error: $e");
//       return false;
//     } finally {
//       state = false;
//     }
//   }
// }