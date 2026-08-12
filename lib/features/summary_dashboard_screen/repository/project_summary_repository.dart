import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

import '../model/project_summary_model.dart';

class ProjectSummaryRepository {
  final ApiClient apiClient;

  ProjectSummaryRepository({
    required this.apiClient,
  });

  // ============================================================
  // GET PROJECT MONTHLY SUMMARY
  // ============================================================

  Future<ProjectSummaryModel> getMonthlySummary({
    required int year,
    required int month,
  }) async {
    try {
      // ========================================================
      // CREATE ENDPOINT
      // ========================================================

      final endpoint = ApiEndpoints.projectMonthlySummary(
        year: year,
        month: month,
      );

      // ========================================================
      // API CALL
      // ========================================================

      final response = await apiClient.get(
        endpoint,
        requireAuth: true,
      );

      // ========================================================
      // NULL CHECK
      // ========================================================

      if (response == null) {
        throw Exception(
          "Failed to load project summary",
        );
      }

      // ========================================================
      // SUCCESS CHECK
      // ========================================================

      if (response['success'] != true) {
        throw Exception(
          response['message'] ??
              "Failed to load project summary",
        );
      }

      // ========================================================
      // JSON -> MODEL
      // ========================================================

      return ProjectSummaryModel.fromJson(
        Map<String, dynamic>.from(response),
      );
    } catch (e) {
      rethrow;
    }
  }
}