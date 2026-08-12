import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/warehouse_summary_model.dart';
import '../repository/warehouse_summary_repository.dart';

final warehouseSummaryProvider =
FutureProvider.family<WarehouseSummaryModel, String>(
      (ref, warehouseId) async {
    return ref
        .read(warehouseSummaryRepositoryProvider)
        .getWarehouseSummary(warehouseId);
  },
);