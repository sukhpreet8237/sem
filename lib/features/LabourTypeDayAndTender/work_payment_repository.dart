// lib/features/work_payment/work_payment_repository.dart

import 'package:dio/dio.dart';
import 'work_payment_model.dart';

class WorkPaymentRepository {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://api.semgroup.in",
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  Options _authOptions(String token) {
    return Options(
      headers: {
        "Authorization": "Bearer $token",
      },
      contentType: Headers.formUrlEncodedContentType,
    );
  }


  /// GET WORK PAYMENTS
  Future<WorkPaymentResponse> getWorkPayments({
    required String exhibitionId,
    required String userId,
  }) async {

    print("API EXHIBITION => $exhibitionId");
    print("API USER => $userId");
    try {
      final response = await _dio.get(
        "/exhibition/$exhibitionId/user/$userId",
      );

      print("GET WORK PAYMENT => ${response.data}");

      final model =
      WorkPaymentResponse.fromJson(
        response.data,
      );

      print(
        "PAYMENTS COUNT => ${model.payments.length}",
      );

      return model;
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?["message"] ??
            "Failed to fetch work payments",
      );
    }
  }

  /// CREATE WORK PAYMENT
  // Future<void> createWorkPayment({
  //   required Map<String, dynamic> body,
  // }) async {
  //   try {
  //     final response = await _dio.post(
  //       "/createWorkPayment",
  //       data: body,
  //       options: Options(
  //         contentType: Headers.formUrlEncodedContentType,
  //       ),
  //     );
  //     print(body);
  //     print(response.data);
  //   } on DioException catch (e) {
  //     print("ERROR => ${e.response?.data}");
  //     rethrow;
  //   }
  // }

  Future<void> createWorkPayment({
    required String token,
    required Map<String, dynamic> body,
  }) async {
    try {
      await _dio.post(
        "/createWorkPayment",
        data: body,
        options: _authOptions(token),
      );
    } on DioException {
      rethrow;
    }
  }


  Future<void> updateWorkPayment({
    required String token,
    required String workId,
    required Map<String, dynamic> body,
  }) async {
    try {
      await _dio.put(
        "/updateWorkPayment/$workId",
        data: body,
        options: _authOptions(token),
      );
    } on DioException {
      rethrow;
    }
  }

  Future<void> deleteWorkPayment({
    required String token,
    required String workId,
  }) async {
    try {
      await _dio.delete(
        "/deleteWorkPayment/$workId",
        options: _authOptions(token),
      );
    } on DioException {
      rethrow;
    }
  }

}