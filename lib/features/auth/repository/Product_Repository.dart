// import '../../../network/api_client.dart';
// import '../../../network/api_endpoints.dart';
// import '../model/product_model.dart';
//
// class ProductRepository {
//   final ApiClient _api = ApiClient();
//
//   /// GET PRODUCTS BY WAREHOUSE
//   Future<List<Product>> getProducts(String warehouseId) async {
//     final res =
//     await _api.get(ApiEndpoints.warehouseProducts(warehouseId));
//
//     final List list = res?['products'];
//     return list.map((e) => Product.fromJson(e)).toList();
//   }
//
//   /// ADD PRODUCT (FORM DATA)
//   Future<String> addProduct(Map<String, dynamic> body) async {
//     final res = await _api.post(
//       ApiEndpoints.addProduct,
//       body,
//     );
//
//     return res?['data']['_id'];
//   }
//
//   /// ATTACH PRODUCT TO WAREHOUSE
//   Future<void> addProductToWarehouse({
//     required String warehouseId,
//     required String productId,
//   }) async {
//     await _api.put(
//       ApiEndpoints.addProductToWarehouse(warehouseId),
//       {'productId': productId},
//     );
//   }
//  }













import 'package:http/http.dart' as api;
import 'package:sem_group_new/features/auth/model/product_status_model.dart';

import '../../../network/api_client.dart';
import '../../../network/api_endpoints.dart';
import '../model/product_model.dart';

class ProductRepository {
  final ApiClient _api = ApiClient();

  /// GET PRODUCTS BY WAREHOUSE
  Future<List<Product>> getProducts(String warehouseId) async {
    final res = await _api.get(ApiEndpoints.warehouseProducts(warehouseId));

    print("========== PRODUCT API ==========");
    print(res);

    // ✅ FIX: read warehouseName from root level of the response
    final String warehouseName = res?['warehouseName'] ?? '';

    final List list = res?['products'] ?? [];

    // ✅ FIX: pass warehouseName into each product while parsing
    return list.map((e) => Product.fromJson(e, warehouseName: warehouseName)).toList();
  }

  /// ADD PRODUCT (FORM DATA)
  Future<String> addProduct(Map<String, dynamic> body) async {
    final res = await _api.post(
      ApiEndpoints.addProduct,
      body,
      requireAuth: true,
    );

    return res?['data']['_id'];
  }

  /// ATTACH PRODUCT TO WAREHOUSE
  Future<void> addProductToWarehouse({
    required String warehouseId,
    required String productId,
  }) async {
    await _api.put(
      ApiEndpoints.addProductToWarehouse(warehouseId),
      {'productId': productId},
    );
  }


  Future<void> markLost({
    required String productId,
    required ProductStatusRequest request,
  }) async {

    await _api.patch(
      ApiEndpoints.productLost(productId),
      body: request.toJson(),requireAuth: true
    );
  }

  Future<void> markDead({
    required String productId,
    required ProductStatusRequest request,
  }) async {

    await _api.patch(
      ApiEndpoints.productDead(productId),
      body: request.toJson(),requireAuth: true
    );
  }

  Future<void> sendRepair({
    required String productId,
    required ProductStatusRequest request,
  }) async {

    await _api.patch(
      ApiEndpoints.productRepair(productId),
      body: request.toJson(),requireAuth: true
    );
  }

  Future<void> returnProduct({
    required String productId,
    required ProductStatusRequest request,
  }) async {
    await _api.patch(
      ApiEndpoints.productRepaired(productId),
      body: request.toJson(),requireAuth: true
    );
  }


  Future<void> updateProduct({
    required String productId,
    required String name,
    required int noOfItem,
    required String category,
    required String unit,

  }) async {

    final response = await _api.put(

      ApiEndpoints.updateProduct(productId),

      {

        "name": name,

        "no_of_item": noOfItem.toString(),

        "category": category,

        "unit": unit,


      },
      requireAuth: true,

    );

    if (response == null) {
      throw Exception("Unable to update product");
    }
  }


}