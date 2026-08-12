


// ============================================================
// SUPERVISOR SUMMARY REPOSITORY PROVIDER
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/supervisor_summary_model.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/repository/supervisor_summary_repository.dart';
import 'package:sem_group_new/network/api_client.dart';

final supervisorSummaryRepositoryProvider =
Provider<SupervisorSummaryRepository>((ref) {
  return SupervisorSummaryRepository(
    apiClient: ApiClient(),
  );
});


// ============================================================
// SUPERVISOR SUMMARY PROVIDER
// ============================================================

final supervisorSummaryProvider =
FutureProvider.family<SupervisorSummaryModel, String>(
      (ref, supervisorId) async {
    final repository = ref.read(
      supervisorSummaryRepositoryProvider,
    );

    return repository.getSupervisorSummary(
      supervisorId,
    );
  },
);