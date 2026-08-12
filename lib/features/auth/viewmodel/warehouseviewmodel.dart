// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import '../model/warehouse_model.dart';
// import '../repository/warehouse_repository.dart';
//
// final warehouseProvider =
// StateNotifierProvider<WarehouseViewModel, List<Warehouse>>(
//       (ref) => WarehouseViewModel(WarehouseRepository()),
// );
//
// class WarehouseViewModel extends StateNotifier<List<Warehouse>> {
//   final WarehouseRepository repo;
//
//   WarehouseViewModel(this.repo) : super([]) {
//     fetchWarehouses();
//   }
//
//   List<Warehouse> _all = [];
//
//   Future<void> fetchWarehouses() async {
//     final data = await repo.getWarehouses();
//     _all = data;
//     state = data;
//   }
//
//   Future<void> addWarehouse({
//     required String warehouseNo,
//     required String name,
//     required String location,
//   }) async {
//     await repo.addWarehouse(
//       warehouseNo: warehouseNo,
//       name: name,
//       location: location,
//     );
//     await fetchWarehouses();
//   }
//
//   void search(String query) {
//     if (query.isEmpty) {
//       state = _all;
//     } else {
//       state = _all
//           .where((w) =>
//       w.name.toLowerCase().contains(query.toLowerCase()) ||
//           w.location.toLowerCase().contains(query.toLowerCase()))
//           .toList();
//     }
//   }
// }


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../model/warehouse_model.dart';
import '../repository/warehouse_repository.dart';

final warehouseProvider =
StateNotifierProvider<WarehouseViewModel, List<Warehouse>>(
      (ref) => WarehouseViewModel(WarehouseRepository()),
);

class WarehouseViewModel extends StateNotifier<List<Warehouse>> {
  final WarehouseRepository repo;

  WarehouseViewModel(this.repo) : super([]) {
    fetchWarehouses();
  }

  List<Warehouse> _all = [];

  Future<void> fetchWarehouses() async {
    final data = await repo.getWarehouses();
    _all = data;
    state = data;
  }

  // Future<void> addWarehouse({
  //   required int warehouseNo,
  //   required String name,
  //   required String country,
  //   required String state,
  //   required String city,
  //   required String address,
  // }) async {
  //   await repo.addWarehouse(
  //     warehouseNo: warehouseNo,
  //     name: name,
  //     country: country,
  //     state: state,
  //     city: city,
  //     address: address,
  //   );
  //   await fetchWarehouses();
  // }


  Future<bool> addWarehouse({
    required int warehouseNo,
    required String name,
    required String country,
    required String state,
    required String city,
    required String address,
  }) async {
    try {
      await repo.addWarehouse(
        warehouseNo: warehouseNo,
        name: name,
        country: country,
        state: state,
        city: city,
        address: address,
      );
      await fetchWarehouses(); // ✅ auto-refresh list
      return true;
    } catch (e) {
      return false;
    }
  }


  void search(String query) {
    if (query.isEmpty) {
      state = _all;
    } else {
      state = _all
          .where((w) =>
      w.name.toLowerCase().contains(query.toLowerCase()) ||
          w.city.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  Future<bool> deleteWarehouse(String warehouseId) async {
    try {
      await repo.deleteWarehouse(warehouseId);

      // Refresh list
      await fetchWarehouses();

      return true;
    } catch (e) {
      return false;
    }
  }


  Future<bool> updateWarehouse({
    required String warehouseId,
    required int warehouseNo,
    required String name,
    required String country,
    required String state,
    required String city,
    required String address,
  }) async {
    try {
      await repo.updateWarehouse(
        warehouseId: warehouseId,
        warehouseNo: warehouseNo,
        name: name,
        country: country,
        state: state,
        city: city,
        address: address,
      );

      await fetchWarehouses();

      return true;
    } catch (e) {
      return false;
    }
  }
}
