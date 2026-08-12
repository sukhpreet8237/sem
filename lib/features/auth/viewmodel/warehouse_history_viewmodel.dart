import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/warehouse_history_model.dart';
import 'package:sem_group_new/features/auth/repository/warehouse_history_repository.dart';

final warehouseHistoryProvider =
FutureProvider.family<List<WarehouseHistory>, String>(
      (ref, warehouseId) async {

    return WarehouseHistoryRepository()
        .getHistory(warehouseId);

  },
);