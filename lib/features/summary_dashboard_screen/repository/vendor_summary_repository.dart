
import 'package:sem_group_new/features/summary_dashboard_screen/model/vendor_summary_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

class VendorSummaryRepository {
  final ApiClient apiClient;

  VendorSummaryRepository({
    required this.apiClient,
  });

  Future<VendorSummaryModel> getVendorSummary(
      String vendorId,
      ) async {
    final response = await apiClient.get(
      ApiEndpoints.vendorSummary(vendorId),
      requireAuth: true,
    );

    // ============================================
    // NULL RESPONSE
    // ============================================

    if (response == null) {
      throw Exception(
        "Failed to load vendor summary",
      );
    }

    // ============================================
    // API SUCCESS CHECK
    // ============================================

    if (response["success"] != true) {
      throw Exception(
        response["message"] ??
            "Failed to load vendor summary",
      );
    }

    // ============================================
    // GET DATA OBJECT
    // ============================================

    final data = response["data"];

    if (data == null) {
      throw Exception(
        "Vendor summary data not found",
      );
    }

    // ============================================
    // JSON → MODEL
    // ============================================

    return VendorSummaryModel.fromJson(
      Map<String, dynamic>.from(data),
    );
  }
}