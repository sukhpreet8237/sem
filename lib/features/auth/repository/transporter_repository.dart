  import 'dart:math';

import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

class TransporterRepository {
    final api = ApiClient();

    Future<List<TransporterModel>> getTransporters() async {
      final res = await api.get(ApiEndpoints.getTransporters);
      return (res?['data'] as List).map((e) => TransporterModel.fromJson(e)).toList();
    }

    Future<TransporterModel> getDetail(String id) async {
      final res = await api.get(ApiEndpoints.getSingleTransporter(id));
      return TransporterModel.fromJson(res?['data']);
    }

    Future<void> create(Map<String, dynamic> body) async {
      await api.post(ApiEndpoints.createTransporter, body,requireAuth: true);
    }

    Future<void> update(String id, Map<String, dynamic> body) async {
      await api.put(ApiEndpoints.updateTransporter(id), body,requireAuth: true);
    }

    Future<void> delete(String id) async {
      await api.delete(ApiEndpoints.deleteTransporter(id),requireAuth: true);
    }

    Future<List<TransporterDealModel>> getDeals(String transporterId,) async {

      final res = await api.get("/getbyperson?transporterId=$transporterId",);

      return (res?['data'] as List).map((e) => TransporterDealModel.fromJson(e),
      ).toList();
    }

  }


