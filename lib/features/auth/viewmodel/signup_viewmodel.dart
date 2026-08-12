import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/repository/auth_repository.dart';

final signupProvider =
StateNotifierProvider<SignupViewModel, bool>((ref) {
  return SignupViewModel(AuthRepository());
});

// signup_viewmodel.dart

class SignupViewModel extends StateNotifier<bool> {
  final AuthRepository repo;

  SignupViewModel(this.repo) : super(false);

  Future<bool> signup(Map<String, dynamic> body) async {
    try {
      state = true; // Show loading

      final result = await repo.signup(body);

      if (result != null) {
        // ✅ Signup succeeded
        return true;
      } else {
        // ❌ Signup failed (result is null)
        return false;
      }
    } catch (e) {
      print("Signup error: $e");
      return false;
    } finally {
      state = false; // Hide loading
    }
  }
}


// import 'package:flutter_riverpod/legacy.dart';
// import 'package:sem_group_new/features/auth/repository/auth_repository.dart';
//
// final signupProvider =
// StateNotifierProvider<SignupViewModel, bool>((ref) {
//   return SignupViewModel(AuthRepository());
// });
//
// class SignupViewModel extends StateNotifier<bool> {
//   final AuthRepository repo;
//
//   SignupViewModel(this.repo) : super(false);
//
//   Future<void> signup(Map<String, dynamic> body) async {
//     try {
//       state = true;
//       await repo.signup(body);
//     } finally {
//       state = false;
//     }
//   }
// }
