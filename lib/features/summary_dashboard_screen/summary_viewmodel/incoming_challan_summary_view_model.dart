import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/network/api_client.dart';

import '../model/incoming_challan_summary_model.dart';
import '../repository/incoming_challan_summary_repository.dart';



// ============================================================
// PARAMETERS
// ============================================================

class IncomingChallanSummaryParams {
  final int year;
  final int month;

  const IncomingChallanSummaryParams({
    required this.year,
    required this.month,
  });

  // Important for Riverpod family caching.
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is IncomingChallanSummaryParams &&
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

final incomingChallanSummaryRepositoryProvider =
Provider<IncomingChallanSummaryRepository>(
      (ref) {
    return IncomingChallanSummaryRepository(
      apiClient: ApiClient(),
    );
  },
);


// ============================================================
// MONTHLY SUMMARY PROVIDER
// ============================================================

final incomingChallanSummaryProvider =
FutureProvider.family<
    IncomingChallanSummaryModel,
    IncomingChallanSummaryParams>(
      (ref, params) async {
    final repository = ref.read(
      incomingChallanSummaryRepositoryProvider,
    );

    return repository.getMonthlySummary(
      year: params.year,
      month: params.month,
    );
  },
);