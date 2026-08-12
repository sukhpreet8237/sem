import 'dart:io';

import 'package:dio/dio.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_response.dart';


enum ActivityErrorType {
  network,
  timeout,
  server,
  unknown,
}

class ActivityException implements Exception {
  final String message;
  final ActivityErrorType type;

  const ActivityException(
      this.message, {
        this.type = ActivityErrorType.unknown,
      });

  @override
  String toString() => message;
}

class ActivityRepository {
  final Dio dio;

  ActivityRepository(this.dio);

  Future<ActivityResponse> getActivities({
    required String token,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await dio.get(
        "/activity",
        queryParameters: {
          "page": page,
          "limit": limit,
        },
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: "Bearer $token",
          },
        ),
      );

      return ActivityResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (_) {
      throw const ActivityException(
        "Something went wrong.",
      );
    }
  }

  ActivityException _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const ActivityException(
          "Connection timeout.",
          type: ActivityErrorType.timeout,
        );

      case DioExceptionType.connectionError:
        return const ActivityException(
          "No Internet Connection.",
          type: ActivityErrorType.network,
        );

      case DioExceptionType.badResponse:
        return ActivityException(
          e.response?.data["message"] ?? "Server Error",
          type: ActivityErrorType.server,
        );

      default:
        return ActivityException(
          e.message ?? "Unknown Error",
          type: ActivityErrorType.unknown,
        );
    }
  }
}