
import 'package:sem_group_new/features/auth/model/add_exhibition_request_in_client.dart';
import 'package:sem_group_new/features/auth/model/client_exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/client_summary_model.dart';
import 'package:sem_group_new/features/auth/model/update_payment_request_model.dart';
import 'package:sem_group_new/features/auth/model/update_stall-request_model.dart';
import 'package:sem_group_new/shared/widgets/add_stall_request.dart';
import 'package:sem_group_new/utils/app_toast.dart';

import '../../../network/api_client.dart';
import '../../../network/api_endpoints.dart';
import '../model/client_model.dart';

class ClientRepository {
  final api = ApiClient();

  Future<List<Client>> getClients() async {
    final res = await api.get(ApiEndpoints.getClients);
    return (res?['data'] as List)
        .map((e) => Client.fromJson(e))
        .toList();
  }

  Future<Client> getClientDetail(String id) async {
    final res = await api.get(ApiEndpoints.clientById(id));
    return Client.fromJson(res?['data']);
  }

  Future<String> addClient(Map<String, dynamic> body) async {
    final res = await api.post(ApiEndpoints.addClient, body,requireAuth: true,);
    getClients();
    return res?['data']['_id'];

  }

  Future<void> updateClient(String id, Map<String, dynamic> body) async {
    await api.put(ApiEndpoints.updateClient(id), body,requireAuth: true,);
    AppToast.success("Client updated successfully");
    getClients();
  }


  Future<void> deleteClient(String id) async {
    await api.delete(ApiEndpoints.deleteClient(id),requireAuth: true,);
  }

  Future<List<ClientExhibition>> getClientExhibitions(
      String clientId,
      ) async {

    final res = await api.get(
      ApiEndpoints.clientExhibitions(clientId),
    );

    return (res?["data"] as List)
        .map((e) => ClientExhibition.fromJson(e))
        .toList();
  }


  Future<void> addExhibition({
    required String clientId,
    required String exhibitionId,
    required AddExhibitionRequest request,
  }) async {

    await api.post(
      ApiEndpoints.addExhibitionToClient(
        clientId,
        exhibitionId,
      ),
      request.toJson(),
    );
  }


  Future<ClientSummary> getClientSummary(
      String clientId,
      ) async {

    final res = await api.get(
      ApiEndpoints.clientSummary(clientId),
    );

    return ClientSummary.fromJson(res);
  }


  Future<void> addStall({

    required String clientId,

    required String exhibitionId,

    required AddStallRequest request,

  })async{

    await api.post(

      ApiEndpoints.addStall(
        clientId,
        exhibitionId,
      ),

      request.toJson(),
    );
  }


  Future<void> updateStall({

    required String clientId,

    required String exhibitionId,

    required String stallId,

    required UpdateStallRequest request,

  })async{

    await api.patch(
      ApiEndpoints.updateStall(
        clientId,
        exhibitionId,
        stallId,
      ),
      body: request.toJson(),
    );

  }

  Future<void> updatePayment({

    required String clientId,

    required String exhibitionId,

    required String stallId,

    required UpdatePaymentRequest request,

  })async{

    await api.patch(
      ApiEndpoints.updateStallPayment(
        clientId,
        exhibitionId,
        stallId,
      ),
      body: request.toJson(),
    );

  }

}
