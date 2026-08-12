import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';
import '../model/warehouse_summary_model.dart';

final warehouseSummaryRepositoryProvider =
Provider((ref) => WarehouseSummaryRepository());

class WarehouseSummaryRepository {
  final ApiClient _apiClient = ApiClient();

  Future<WarehouseSummaryModel> getWarehouseSummary(
      String warehouseId) async {
    final response = await _apiClient.get(
      ApiEndpoints.warehouseSummary(warehouseId),
      requireAuth: true,
    );

    if (response == null) {
      throw Exception("Failed to load warehouse summary");
    }

    return WarehouseSummaryModel.fromJson(response["data"]);
  }
}