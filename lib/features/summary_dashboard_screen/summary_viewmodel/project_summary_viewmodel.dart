import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/network/api_client.dart';

import '../model/project_summary_model.dart';
import '../repository/project_summary_repository.dart';



// ============================================================
// PROJECT SUMMARY PARAMS
// ============================================================

class ProjectSummaryParams {
  final int year;
  final int month;

  const ProjectSummaryParams({
    required this.year,
    required this.month,
  });

  // Important because FutureProvider.family uses this object
  // as the provider parameter/key.
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ProjectSummaryParams &&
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
// PROJECT SUMMARY REPOSITORY PROVIDER
// ============================================================

final projectSummaryRepositoryProvider =
Provider<ProjectSummaryRepository>(
      (ref) {
    return ProjectSummaryRepository(
      apiClient: ApiClient(),
    );
  },
);


// ============================================================
// PROJECT MONTHLY SUMMARY PROVIDER
// ============================================================

final projectSummaryProvider =
FutureProvider.family<
    ProjectSummaryModel,
    ProjectSummaryParams>(
      (ref, params) async {
    final repository = ref.read(
      projectSummaryRepositoryProvider,
    );

    return repository.getMonthlySummary(
      year: params.year,
      month: params.month,
    );
  },
);