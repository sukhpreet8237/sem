import 'package:sem_group_new/features/summary_dashboard_screen/model/transporter_summary_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';


class TransporterSummaryRepository {
  final ApiClient apiClient;

  TransporterSummaryRepository({
    required this.apiClient,
  });

  Future<TransporterSummaryModel> getTransporterSummary(
      String transporterId,
      ) async {
    final response = await apiClient.get(
      ApiEndpoints.transporterSummary(transporterId),
      requireAuth: true,
    );

    if (response == null) {
      throw Exception(
        "Failed to load transporter summary",
      );
    }

    if (response["success"] != true) {
      throw Exception(
        response["message"] ??
            "Failed to load transporter summary",
      );
    }

    final data = response["data"];

    if (data == null) {
      throw Exception(
        "Transporter summary data not found",
      );
    }

    return TransporterSummaryModel.fromJson(
      Map<String, dynamic>.from(data),
    );
  }
}