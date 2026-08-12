import 'package:sem_group_new/features/auth/model/warehouse_history_model.dart';
import 'package:sem_group_new/network/api_client.dart';

class WarehouseHistoryRepository {

  final ApiClient api = ApiClient();

  Future<List<WarehouseHistory>> getHistory(
      String warehouseId,
      ) async {

    final response = await api.get(
      "/transfer-history/warehouse/$warehouseId",
    );

    if (response == null) {
      return [];
    }

    final List data = response["data"] ?? [];

    return data
        .map(
          (e) => WarehouseHistory.fromJson(e),
    )
        .toList();
  }

}