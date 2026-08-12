// import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
// import 'package:sem_group_new/network/api_client.dart';
// import 'package:sem_group_new/network/api_endpoints.dart';
//
// class WarehouseRepository {
//   final ApiClient _api = ApiClient();
//
//   Future<void> addWarehouse({
//     required String warehouseNo,
//     required String name,
//     required String location,
//   }) async {
//     await _api.post(ApiEndpoints.warehouse, {
//       "warehouseNo": int.parse(warehouseNo), // ✅ FIX
//       "name": name,
//       "location": location,
//     });
//   }
//
//   Future<List<Warehouse>> getWarehouses() async {
//     final response = await _api.get(ApiEndpoints.warehouse);
//     return (response as List).map((e) => Warehouse.fromJson(e)).toList();
//
//   }
//
// }



import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';


class WarehouseRepository {
  final ApiClient _api = ApiClient();

  // Future<List<Warehouse>> getWarehouses() async {
  //   final response = await _api.get(ApiEndpoints.warehouse);
  //   return (response as List)
  //       .map((e) => Warehouse.fromJson(e))
  //       .toList();
  // }

  Future<List<Warehouse>> getWarehouses() async {
    final response = await http.get(
      Uri.parse("${ApiClient.baseUrl}${ApiEndpoints.warehouse}"),
      headers: {"Accept": "application/json"},

    );
    final decoded = jsonDecode(response.body);
    print("response${decoded}");
    print("Base Url: ${ApiClient.baseUrl}");
    return (decoded as List).map((e) => Warehouse.fromJson(e)).toList();
  }


  // Future<void> addWarehouse({
  //   required int warehouseNo,
  //   required String name,
  //   required String country,
  //   required String state,
  //   required String city,
  //   required String address,
  // }) async {
  //   await _api.post(
  //     ApiEndpoints.warehouse,
  //     {
  //       "warehouseNo": warehouseNo,
  //       "name": name,
  //       "country": country,
  //       "state": state,
  //       "city": city,
  //       "address": address,
  //     },
  //   );
  // }

Future<void> addWarehouse({
  required int warehouseNo,
  required String name,
  required String country,
  required String state,
  required String city,
  required String address,
}) async {
  final response = await _api.post(
    ApiEndpoints.warehouse,
    {
      "warehouseNo": warehouseNo,
      "name": name,
      "country": country,
      "state": state,
      "city": city,
      "address": address,
    },
    requireAuth: true,
  );
  if (response == null) throw Exception("No response from server");
}


  Future<void> deleteWarehouse(String warehouseId) async {
    final response = await _api.delete(
      "${ApiEndpoints.warehouse}/$warehouseId",
      requireAuth: true,
    );

    if (response == null) {
      throw Exception("Failed to delete warehouse");
    }
  }

  Future<void> updateWarehouse({
    required String warehouseId,
    required int warehouseNo,
    required String name,
    required String country,
    required String state,
    required String city,
    required String address,
  }) async {
    final response = await _api.put(
      "${ApiEndpoints.warehouse}/$warehouseId",
      {
        "warehouseNo": warehouseNo,
        "name": name,
        "country": country,
        "state": state,
        "city": city,
        "address": address,
      },
      requireAuth: true,
    );

    if (response == null) {
      throw Exception("Unable to update warehouse");
    }
  }

}
