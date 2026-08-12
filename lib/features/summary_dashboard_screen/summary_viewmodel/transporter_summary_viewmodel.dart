import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/transporter_summary_model.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/repository/transporter_summary_repository.dart';
import 'package:sem_group_new/network/api_client.dart';




// ============================================================
// REPOSITORY PROVIDER
// ============================================================

final transporterSummaryRepositoryProvider =
Provider<TransporterSummaryRepository>((ref) {
  return TransporterSummaryRepository(
    apiClient: ApiClient(),
  );
});


// ============================================================
// TRANSPORTER SUMMARY PROVIDER
// ============================================================

final transporterSummaryProvider = FutureProvider.family<
    TransporterSummaryModel,
    String>(
      (ref, transporterId) async {
    final repository = ref.read(
      transporterSummaryRepositoryProvider,
    );

    return repository.getTransporterSummary(
      transporterId,
    );
  },
);