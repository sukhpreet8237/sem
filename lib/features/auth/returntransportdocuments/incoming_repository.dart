import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

class IncomingRepository {
  final ApiClient _api = ApiClient();

  Future<List<dynamic>> getPendingItems(
      String warehouseId,
      String exhibitionId,
      ) async {
    final res = await _api.get(ApiEndpoints.getPendingItems(warehouseId, exhibitionId),);
    return res?['data']['items'];
  }

  Future<Map<String, dynamic>?> createIncoming(
      Map<String, dynamic> body,
      ) async {
    return await _api.postJson(ApiEndpoints.createIncomingDocument, body,requireAuth: true);
  }
}




