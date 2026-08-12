//
// import 'package:semgroup/network/api_client.dart';
//
// class AuthRepository {
//   final ApiClient _api = ApiClient();
//
//   Future<void> signup(Map<String, dynamic> body) async {
//     await _api.post("/signup", body);
//   }
//
//   Future<void> verifyOtp(String otp) async {
//     await _api.post("/verify-otp", {"otp": otp});
//   }
// }

import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

class AuthRepository {
  final ApiClient _api = ApiClient();

  Future<Map<String, dynamic>?> signup(Map<String, dynamic> body) async {
    return await _api.post(ApiEndpoints.signup, body);
  }

  Future<Map<String, dynamic>?> verifyOtp({
    required String otp,
    required String gmail, // ← added
  }) async {
    return await _api.post(ApiEndpoints.verifyOtp, {
      "otp": otp,
      "gmail": gmail, // ← sent as param
    });
  }

  // Future<Map<String, dynamic>?> verifyOtp(String otp) async {
  //   return await _api.post(ApiEndpoints.verifyOtp, {
  //     "otp": otp,
  //   });
  // }

  Future<Map<String, dynamic>?> login({
    required String email,
    required String password,
  }) async {
    final response = await _api.post(
      ApiEndpoints.login,
      {
        "gmail": email,
        "password": password,
      },
    );

    return response;
  }

  Future<Map<String, dynamic>?> forgotPassword({
    required String gmail,
    required String newPass,
  }) async {
    return await _api.post(
      ApiEndpoints.forgotPassword,
      {
        "gmail": gmail,
        "newPass": newPass,
      },
    );
  }

  Future<Map<String, dynamic>?> verifyForgotPassword({
    required String gmail,
    required String otp,
  }) async {
    return await _api.post(
      ApiEndpoints.verifyForgotPassword,
      {
        "gmail": gmail,
        "otp": otp,
      },
    );
  }

  Future<bool> deleteAccount(
      String password,
      ) async {

    final response = await ApiClient().deleteWithBody("/delete-account",
      {
        "password": password,
      },
    );
    print(response);
    return response != null;

  }

  Future<bool> logout() async {
    final response = await ApiClient().post("/logout",
      {},
    );

    return response != null && response["success"] == true;
  }

}