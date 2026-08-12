import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import '../repository/auth_repository.dart';

final otpProvider =
StateNotifierProvider<OtpViewModel, bool>((ref) {
  return OtpViewModel(AuthRepository());
});

class OtpViewModel extends StateNotifier<bool> {
  final AuthRepository repo;

  OtpViewModel(this.repo) : super(false);

  Future<bool> verifyOtp({
    required String otp,
    required String gmail,
  }) async {

    try {

      state = true;

      final result = await repo.verifyOtp(
        otp: otp,
        gmail: gmail,
      );

      if (result != null) {

        await SessionManager.setUser(
          role: result["user"]["role"],
          fullName: result["user"]["full_name"],
          userId: result["user"]["_id"],
          token: result["token"],
        );

        return true;
      }

      return false;

    } catch (e) {

      print(e);

      return false;

    } finally {

      state = false;

    }
  }
}


// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import '../repository/auth_repository.dart';
//
// final otpProvider =
// StateNotifierProvider<OtpViewModel, bool>((ref) {
//   return OtpViewModel(AuthRepository());
// });
//
// class OtpViewModel extends StateNotifier<bool> {
//   final AuthRepository repo;
//
//   OtpViewModel(this.repo) : super(false);
//
//   Future<bool> verifyOtp(String otp) async {
//     try {
//       state = true;
//
//       final result = await repo.verifyOtp(otp);
//
//       if (result != null) {
//         // ✅ OTP verified successfully
//         return true;
//       } else {
//         // ❌ OTP verification failed
//         return false;
//       }
//     } catch (e) {
//       print("OTP verification error: $e");
//       return false;
//     } finally {
//       state = false;
//     }
//   }
// }