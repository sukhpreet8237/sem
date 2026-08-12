import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/model/vendor_model.dart';
import 'package:sem_group_new/features/vendormodule/vendor_detail_model.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';



class VendorRepository {
  final ApiClient _api = ApiClient();
  //
  // Future<List<Vendor>> getVendors() async {
  //   final res = await _api.get(ApiEndpoints.getVendors);
  //    return  (res?['data'] as List).map((e) => Vendor.fromJson(e)).toList();
  // }

  Future<List<Vendor>> getVendors() async {
    final response =
    await ApiClient().get(ApiEndpoints.getVendors);


    debugPrint("VENDOR RESPONSE: $response");

    if (response == null) return [];

    final List data = response['data'];

    debugPrint("TOTAL VENDORS: ${data.length}");

    return data
        .map((e) => Vendor.fromJson(e))
        .toList();
  }
  Future<void> addVendor(Map<String, dynamic> body) async {
    await _api.post(ApiEndpoints.addVendor, body,requireAuth: true,);

  }


  Future<VendorDetail> getVendorDetail(
      String vendorId,
      ) async {

    final response = await _api.get(
      ApiEndpoints.getVendorById(vendorId),
    );

    return VendorDetail.fromJson(
      response["data"],
    );
  }

  Future<void> updateVendor(String id, Map<String, dynamic> body) async {
    await _api.put(ApiEndpoints.updateVendor(id), body,requireAuth: true,);
  }

  Future<void> deleteVendor(String id) async {
    await _api.delete(ApiEndpoints.deleteVendor(id),requireAuth: true,
    );
  }
}

