
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

import '../model/incoming_challan_summary_model.dart';

class IncomingChallanSummaryRepository {
  final ApiClient apiClient;

  IncomingChallanSummaryRepository({
    required this.apiClient,
  });

  Future<IncomingChallanSummaryModel> getMonthlySummary({
    required int year,
    required int month,
  }) async {
    // ==========================================================
    // ENDPOINT
    // ==========================================================

    final endpoint =
    ApiEndpoints.incomingChallanMonthlySummary(
      year: year,
      month: month,
    );

    // ==========================================================
    // API CALL
    // ==========================================================

    final response = await apiClient.get(
      endpoint,
      requireAuth: true,
    );

    // ==========================================================
    // NULL RESPONSE CHECK
    // ==========================================================

    if (response == null) {
      throw Exception(
        "Failed to load incoming challan summary",
      );
    }

    // ==========================================================
    // API SUCCESS CHECK
    // ==========================================================

    if (response['success'] != true) {
      throw Exception(
        response['message'] ??
            "Failed to load incoming challan summary",
      );
    }

    // ==========================================================
    // CONVERT JSON -> MODEL
    // ==========================================================

    return IncomingChallanSummaryModel.fromJson(
      Map<String, dynamic>.from(response),
    );
  }
}