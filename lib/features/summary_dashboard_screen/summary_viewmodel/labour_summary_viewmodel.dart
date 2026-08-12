import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_provider.dart';

import '../model/labour_summary_model.dart';
import '../repository/labour_summary_repository.dart';

// Import your existing Dio provider.
// import 'package:sem_group_new/.../dio_provider.dart';

final labourSummaryRepositoryProvider =
Provider<LabourSummaryRepository>(
      (ref) {
    final dio = ref.read(dioProvider);

    return LabourSummaryRepository(dio);
  },
);

final labourSummaryProvider =
FutureProvider.family<
    LabourSummaryModel,
    String
>(
      (ref, labourId) async {
    final repository = ref.read(
      labourSummaryRepositoryProvider,
    );

    return repository.getLabourSummary(
      labourId,
    );
  },
);