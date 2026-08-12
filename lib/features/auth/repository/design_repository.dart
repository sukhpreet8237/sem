import '../../../network/api_client.dart';
import '../../../network/api_endpoints.dart';
import '../model/design_model.dart';

class DesignRepository {
  final api = ApiClient();

  Future<List<Design>> getClientDesigns(String clientId) async {
    final res = await api.get(ApiEndpoints.clientDesigns(clientId));
    return (res?['data'] as List)
        .map((e) => Design.fromJson(e))
        .toList();
  }

  Future<Design> getDesignDetail(String designId) async {
    final res = await api.get(ApiEndpoints.getDesignById(designId));
    return Design.fromJson(res?['data']);
  }
  Future<void> addDesign({
    required String clientId,
    required int optionNo,
    required String remarks,
  }) async {
    await api.post(
      ApiEndpoints.createDesign(clientId),
      {
        "option_no": optionNo,
        "remarks": remarks,
      },
    );
  }

  Future<void> updateDesign({
    required String designId,
    required int optionNo,
    required String remarks,
  }) async {
    await api.put(
      ApiEndpoints.updateDesign(designId),
      {
        "option_no": optionNo,
        "remarks": remarks,
      },
    );
  }


  Future<void> deleteDesign(String designId) async {
    await api.delete(ApiEndpoints.deleteDesign(designId));
  }

  Future<void> markFinal(String designId) async {
    await api.patch(ApiEndpoints.finalDesign(designId));
  }
}




