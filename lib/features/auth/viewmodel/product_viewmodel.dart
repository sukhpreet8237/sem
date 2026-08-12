// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import 'package:sem_group_new/features/auth/model/Product_model.dart';
// import 'package:sem_group_new/features/auth/repository/Product_Repository.dart';
//
// final productProvider =
// StateNotifierProvider<ProductViewModel, List<Product>>(
//       (ref) => ProductViewModel(),
// );
//
// class ProductViewModel extends StateNotifier<List<Product>> {
//   ProductViewModel() : super([]);
//
//   final repo = ProductRepository();
//
//   Future<void> loadProducts(String warehouseId) async {
//     state = await repo.getProducts(warehouseId);
//   }
//
//   Future<void> addProductAndAttach({
//     required String warehouseId,
//     required Map<String, dynamic> productBody,
//   }) async {
//     final productId = await repo.addProduct(productBody);
//     await repo.addProductToWarehouse(
//       warehouseId: warehouseId,
//       productId: productId,
//     );
//     await loadProducts(warehouseId); // refresh list
//   }
// }


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/model/product_status_model.dart';
import '../model/product_model.dart';
import '../repository/product_repository.dart';

// final productProvider =
// StateNotifierProvider<ProductViewModel, List<Product>>(
//       (ref) => ProductViewModel(),
// );


final productProvider =
StateNotifierProvider.autoDispose<ProductViewModel, List<Product>>((ref) {
  return ProductViewModel();
});


class ProductViewModel extends StateNotifier<List<Product>> {
  ProductViewModel() : super([]);

  final repo = ProductRepository();

  Future<void> loadProducts(String warehouseId) async {
    state = await repo.getProducts(warehouseId);
  }

  Future<void> addProductAndAttach({
    required String warehouseId,
    required Map<String, dynamic> productBody,
  }) async {
    final productId = await repo.addProduct(productBody);
    await repo.addProductToWarehouse(
      warehouseId: warehouseId,
      productId: productId,

    );
    await loadProducts(warehouseId);
  }


  Future<void> markLost({

    required String productId,

    required ProductStatusRequest request,

  }) async {

    await repo.markLost(

      productId: productId,

      request: request,

    );

  }

  Future<void> markDead({

    required String productId,

    required ProductStatusRequest request,

  }) async {

    await repo.markDead(

      productId: productId,

      request: request,

    );

  }

  Future<void> sendRepair({

    required String productId,

    required ProductStatusRequest request,

  }) async {

    await repo.sendRepair(

      productId: productId,

      request: request,

    );

  }

  Future<void> productRepair({
    required String productId,
    required ProductStatusRequest request,
  }) async {
    await repo.returnProduct(
      productId: productId,
      request: request,
    );
  }


  Future<bool> updateProduct({
    required String warehouseId,
    required String productId,
    required String name,
    required int noOfItem,
    required String category,
    required String unit,
  }) async {
    try {
      await repo.updateProduct(
        productId: productId,
        name: name,
        noOfItem: noOfItem,
        category: category,
        unit: unit,
      );

      await loadProducts(warehouseId);

      return true;
    } catch (e) {
      return false;
    }
  }
}
