import 'package:sem_group_new/features/summary_dashboard_screen/model/supervisor_summary_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';



class SupervisorSummaryRepository {
  final ApiClient apiClient;

  SupervisorSummaryRepository({
    required this.apiClient,
  });

  Future<SupervisorSummaryModel> getSupervisorSummary(
      String supervisorId,
      ) async {
    final response = await apiClient.get(
      ApiEndpoints.supervisorSummary(supervisorId),
      requireAuth: true,
    );

    if (response == null) {
      throw Exception(
        "Failed to load supervisor summary",
      );
    }

    if (response["success"] != true) {
      throw Exception(
        response["message"] ??
            "Failed to load supervisor summary",
      );
    }

    final data = response["data"];

    if (data == null) {
      throw Exception(
        "Supervisor summary data not found",
      );
    }

    return SupervisorSummaryModel.fromJson(
      Map<String, dynamic>.from(data),
    );
  }
}