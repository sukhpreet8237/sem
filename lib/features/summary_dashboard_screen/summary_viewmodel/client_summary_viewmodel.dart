
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/client_summary_model.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/repository/client_summary_repository.dart';
import 'package:sem_group_new/network/api_client.dart';



// IMPORTANT:
// Import your EXISTING ApiClient/provider file here.
// Use the same import/provider pattern that is already working
// in your vendor/transporter/supervisor summary ViewModels.


// ============================================================
// CLIENT SUMMARY REPOSITORY PROVIDER
// ============================================================

final clientSummaryRepositoryProvider =
Provider<ClientSummaryRepository>((ref) {
  return ClientSummaryRepository(
    apiClient: ApiClient(),
  );
});


// ============================================================
// CLIENT SUMMARY PROVIDER
// ============================================================

final clientSummaryProvider =
FutureProvider.family<ClientSummaryModel, String>(
      (ref, clientId) async {
    final repository = ref.read(
      clientSummaryRepositoryProvider,
    );

    return repository.getClientSummary(
      clientId,
    );
  },
);