// ─── lib/features/auth/Employee/leave_repository.dart ───

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:sem_group_new/features/auth/Employee/Leavemodel.dart';

enum LeaveErrorType { network, timeout, server, unknown }

class LeaveException implements Exception {
  final String message;
  final LeaveErrorType type;
  const LeaveException(this.message,
      {this.type = LeaveErrorType.unknown});
  @override
  String toString() => message;
}

class LeaveRepository {
  final Dio _dio;

  LeaveRepository({Dio? dio})
      : _dio = dio ??
      Dio(BaseOptions(
        baseUrl: 'https://api.semgroup.in',
        connectTimeout: const Duration(seconds: 12),
        receiveTimeout: const Duration(seconds: 12),
        contentType: 'application/x-www-form-urlencoded',
      ));

  // ── POST /enterleave/leave ────────────────────────────────────────
  Future<LeaveRecord> enterLeave({
    required String employeeId,
    required int month,
    required int year,
    required String date,   // "YYYY-MM-DD"
    required String reason,
  }) async {
    try {
      final response = await _dio.post(
        '/enterleave/leave',
        data: {
          'employeeId': employeeId,
          'month': month,
          'year': year,
          'date': date,
          'reason': reason,
        },
        options: Options(
          contentType: 'application/x-www-form-urlencoded',
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (response.data['success'] == true) {
          return LeaveRecord.fromJson(
              response.data['data'] as Map<String, dynamic>);
        }
        throw LeaveException(
          response.data['message'] ?? 'Failed to enter leave',
          type: LeaveErrorType.server,
        );
      }
      throw LeaveException('Unexpected response: ${response.statusCode}',
          type: LeaveErrorType.server);
    } on SocketException {
      throw const LeaveException('No internet connection.',
          type: LeaveErrorType.network);
    } on DioException catch (e) {
      _throwDio(e);
    } catch (e) {
      if (e is LeaveException) rethrow;
      throw LeaveException('Unexpected error: $e');
    }
    throw const LeaveException('Unknown error');
  }

  // ── GET /leavesinmounth/by-month ──────────────────────────────────
  Future<LeaveRecord?> getLeavesByMonth({
    required String employeeId,
    required int month,
    required int year,
  }) async {
    try {
      final response = await _dio.get(
        '/leavesinmounth/by-month',
        queryParameters: {
          'employeeId': employeeId,
          'month': month,
          'year': year,
        },
      );

      if (response.statusCode == 200) {
        if (response.data['success'] == true) {
          final data = response.data['data'];
          if (data == null) return null;
          return LeaveRecord.fromJson(data as Map<String, dynamic>);
        }
        return null;
      }
      throw LeaveException('Failed to fetch leave records',
          type: LeaveErrorType.server);
    } on SocketException {
      throw const LeaveException('No internet connection.',
          type: LeaveErrorType.network);
    } on DioException catch (e) {
      // 404 means no record for that month — return null gracefully
      if (e.response?.statusCode == 404) return null;
      _throwDio(e);
    } catch (e) {
      if (e is LeaveException) rethrow;
      throw LeaveException('Unexpected error: $e');
    }
    return null;
  }

  Never _throwDio(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      throw const LeaveException('Connection timed out.',
          type: LeaveErrorType.timeout);
    }
    if (e.type == DioExceptionType.connectionError) {
      throw const LeaveException('No internet connection.',
          type: LeaveErrorType.network);
    }
    final msg = e.response?.data?['message'];
    throw LeaveException(msg ?? 'Server error.',
        type: LeaveErrorType.server);
  }
}