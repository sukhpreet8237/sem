import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/network/api_client.dart';

import '../model/outgoing_challan_summary_model.dart';
import '../repository/outgoing_challan_summary_repository.dart';


// ============================================================
// PARAMS
// ============================================================

class OutgoingChallanSummaryParams {
  final int year;
  final int month;

  const OutgoingChallanSummaryParams({
    required this.year,
    required this.month,
  });

  // Important for FutureProvider.family caching
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OutgoingChallanSummaryParams &&
            other.year == year &&
            other.month == month;
  }

  @override
  int get hashCode => Object.hash(
    year,
    month,
  );
}


// ============================================================
// REPOSITORY PROVIDER
// ============================================================

final outgoingChallanSummaryRepositoryProvider =
Provider<OutgoingChallanSummaryRepository>(
      (ref) {
    return OutgoingChallanSummaryRepository(
      apiClient: ApiClient(),
    );
  },
);


// ============================================================
// MONTHLY SUMMARY PROVIDER
// ============================================================

final outgoingChallanSummaryProvider =
FutureProvider.family<
    OutgoingChallanSummaryModel,
    OutgoingChallanSummaryParams>(
      (ref, params) async {
    final repository = ref.read(
      outgoingChallanSummaryRepositoryProvider,
    );

    return repository.getMonthlySummary(
      year: params.year,
      month: params.month,
    );
  },
);