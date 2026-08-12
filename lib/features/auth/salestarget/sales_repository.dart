// ─── lib/features/auth/Employee/sales_repository.dart ───



import 'dart:io';
import 'package:dio/dio.dart';
import 'package:sem_group_new/features/auth/salestarget/sales_model.dart';
import 'package:sem_group_new/features/auth/salestarget/sales_provider.dart';

enum SalesErrorType { network, timeout, server, unknown }

class SalesException implements Exception {
  final String message;
  final SalesErrorType type;
  const SalesException(this.message, {this.type = SalesErrorType.unknown});
  @override
  String toString() => message;
}

class SalesRepository {
  final Dio _dio;

  SalesRepository({Dio? dio})
      : _dio = dio ??
      Dio(BaseOptions(
        baseUrl: 'https://api.semgroup.in',
        connectTimeout: const Duration(seconds: 12),
        receiveTimeout: const Duration(seconds: 12),
        contentType: 'application/x-www-form-urlencoded',
      ));

  // ── PUT /sales/upsert ─────────────────────────────────────────────
  Future<SalesReport> upsertTarget({
    required String employeeId,
    required int month,
    required int year,
    required int target,
    String remarks = '',
  }) async {
    try {
      final res = await _dio.put(
        '/sales/upsert',
        data: {
          'employee': employeeId,
          'month': month,
          'year': year,
          'target': target,
          'remarks': remarks,
        },
        options: Options(contentType: 'application/x-www-form-urlencoded'),
      );
      if ((res.statusCode == 200 || res.statusCode == 201) &&
          res.data['success'] == true) {
        return SalesReport.fromJson(res.data['data'] as Map<String, dynamic>);

      }
      throw SalesException(res.data['message'] ?? 'Failed to set target',
          type: SalesErrorType.server);
    } on SocketException {
      throw const SalesException('No internet connection.',
          type: SalesErrorType.network);
    } on DioException catch (e) {
      _throwDio(e);
    } catch (e) {
      if (e is SalesException) rethrow;
      throw SalesException('Unexpected error: $e');
    }
    throw const SalesException('Unknown error');
  }

  // ── PATCH /add-achieved ───────────────────────────────────────────
  Future<({SalesReport report, AchievedSummary summary})> addAchieved({
    required String employeeId,
    required int month,
    required int year,
    required int achieved,
  }) async {
    try {
      final res = await _dio.patch(
        '/add-achieved',
        data: {
          'employee': employeeId,
          'month': month,
          'year': year,
          'achieved': achieved,
        },
        options: Options(contentType: 'application/x-www-form-urlencoded'),
      );
      if (res.statusCode == 200 && res.data['success'] == true) {
        final data = res.data['data'] as Map<String, dynamic>;
        return (
        report: SalesReport.fromJson(
            data['report'] as Map<String, dynamic>),
        summary: AchievedSummary.fromJson(
            data['summary'] as Map<String, dynamic>),
        );
      }
      throw SalesException(res.data['message'] ?? 'Failed to add achieved',
          type: SalesErrorType.server);
    } on SocketException {
      throw const SalesException('No internet connection.',
          type: SalesErrorType.network);
    } on DioException catch (e) {
      _throwDio(e);
    } catch (e) {
      if (e is SalesException) rethrow;
      throw SalesException('Unexpected error: $e');
    }
    throw const SalesException('Unknown error');
  }

  // ── GET /monthly-report/:employeeId/:year ────────────────────────
  Future<YearlyReport> getYearlyReport({
    required String employeeId,
    required int year,
  }) async {
    try {
      final res =
      await _dio.get('/monthly-report/$employeeId/$year');
      if (res.statusCode == 200 && res.data['success'] == true) {
        return YearlyReport.fromJson(
            res.data['data'] as Map<String, dynamic>);
      }
      throw const SalesException('Failed to fetch report',
          type: SalesErrorType.server);
    } on SocketException {
      throw const SalesException('No internet connection.',
          type: SalesErrorType.network);
    } on DioException catch (e) {
      _throwDio(e);
    } catch (e) {
      if (e is SalesException) rethrow;
      throw SalesException('Unexpected error: $e');
    }
    throw const SalesException('Unknown error');
  }

  Never _throwDio(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      throw const SalesException('Connection timed out.',
          type: SalesErrorType.timeout);
    }
    if (e.type == DioExceptionType.connectionError) {
      throw const SalesException('No internet connection.',
          type: SalesErrorType.network);
    }
    final msg = e.response?.data?['message'];
    throw SalesException(msg ?? 'Server error.',
        type: SalesErrorType.server);
  }
}