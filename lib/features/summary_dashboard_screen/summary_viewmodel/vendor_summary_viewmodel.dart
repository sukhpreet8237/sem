import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/vendor_summary_model.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/repository/vendor_summary_repository.dart';
import 'package:sem_group_new/network/api_client.dart';



// ============================================================
// VENDOR SUMMARY REPOSITORY PROVIDER
// ============================================================

final vendorSummaryRepositoryProvider =
Provider<VendorSummaryRepository>((ref) {

  return VendorSummaryRepository(
    apiClient: ApiClient(),
  );
});


// ============================================================
// VENDOR SUMMARY PROVIDER
// ============================================================

final vendorSummaryProvider =
FutureProvider.family<VendorSummaryModel, String>(
      (ref, vendorId) async {

    final repository = ref.read(
      vendorSummaryRepositoryProvider,
    );

    return repository.getVendorSummary(
      vendorId,
    );
  },
);