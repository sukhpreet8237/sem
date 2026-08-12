import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

import '../model/outgoing_challan_summary_model.dart';

class OutgoingChallanSummaryRepository {
  final ApiClient apiClient;

  OutgoingChallanSummaryRepository({
    required this.apiClient,
  });

  // ============================================================
  // GET MONTHLY OUTGOING CHALLAN SUMMARY
  // ============================================================

  Future<OutgoingChallanSummaryModel> getMonthlySummary({
    required int year,
    required int month,
  }) async {
    try {
      // ========================================================
      // CREATE ENDPOINT
      // ========================================================

      final endpoint =
      ApiEndpoints.outgoingChallanMonthlySummary(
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
          "Failed to load outgoing challan summary",
        );
      }

      // ========================================================
      // SUCCESS CHECK
      // ========================================================

      if (response['success'] != true) {
        throw Exception(
          response['message'] ??
              "Failed to load outgoing challan summary",
        );
      }

      // ========================================================
      // JSON -> MODEL
      // ========================================================

      return OutgoingChallanSummaryModel.fromJson(
        Map<String, dynamic>.from(response),
      );
    } catch (e) {
      rethrow;
    }
  }
}