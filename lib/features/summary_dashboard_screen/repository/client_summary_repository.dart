import 'package:sem_group_new/features/summary_dashboard_screen/model/client_summary_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';


class ClientSummaryRepository {
  final ApiClient apiClient;

  ClientSummaryRepository({
    required this.apiClient,
  });

  Future<ClientSummaryModel> getClientSummary(
      String clientId,
      ) async {
    final response = await apiClient.get(
      ApiEndpoints.clientProfitSummary(clientId),
      requireAuth: true,
    );

    if (response == null) {
      throw Exception(
        "Unable to load client summary",
      );
    }

    if (response["success"] != true) {
      throw Exception(
        response["message"] ??
            "Failed to load client summary",
      );
    }

    final data = response["data"];

    if (data == null ||
        data is! Map<String, dynamic>) {
      throw Exception(
        "Invalid client summary response",
      );
    }

    return ClientSummaryModel.fromJson(
      data,
    );
  }
}