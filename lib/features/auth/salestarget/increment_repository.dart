// ─── lib/features/auth/Employee/increment_repository.dart ───

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:sem_group_new/features/auth/Employee/employee_model.dart';

enum IncrementErrorType { network, timeout, server, unknown }

class IncrementException implements Exception {
  final String message;
  final IncrementErrorType type;
  const IncrementException(this.message,
      {this.type = IncrementErrorType.unknown});
  @override
  String toString() => message;
}

class IncrementRepository {
  final Dio _dio;

  IncrementRepository({Dio? dio})
      : _dio = dio ??
      Dio(BaseOptions(
        baseUrl: 'https://api.semgroup.in',
        connectTimeout: const Duration(seconds: 12),
        receiveTimeout: const Duration(seconds: 12),
        contentType: 'application/x-www-form-urlencoded',
      ));

  /// PUT /update-increment
  /// Returns the full updated Employee object
  Future<Employee> updateIncrement({
    required String employeeId,
    required int increment,
  }) async {
    try {
      final res = await _dio.put(
        '/update-increment',
        data: {
          'employeeId': employeeId,
          'increment': increment,
        },
        options: Options(
          contentType: 'application/x-www-form-urlencoded',
        ),
      );

      if (res.statusCode == 200 && res.data['success'] == true) {
        return Employee.fromJson(res.data['data'] as Map<String, dynamic>);
      }
      throw IncrementException(
        res.data['message'] ?? 'Failed to update increment',
        type: IncrementErrorType.server,
      );
    } on SocketException {
      throw const IncrementException('No internet connection.',
          type: IncrementErrorType.network);
    } on DioException catch (e) {
      _throwDio(e);
    } catch (e) {
      if (e is IncrementException) rethrow;
      throw IncrementException('Unexpected error: $e');
    }
    throw const IncrementException('Unknown error');
  }

  Never _throwDio(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      throw const IncrementException('Connection timed out.',
          type: IncrementErrorType.timeout);
    }
    if (e.type == DioExceptionType.connectionError) {
      throw const IncrementException('No internet connection.',
          type: IncrementErrorType.network);
    }
    final msg = e.response?.data?['message'];
    throw IncrementException(msg ?? 'Server error.',
        type: IncrementErrorType.server);
  }
}