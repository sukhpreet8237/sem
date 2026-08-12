import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_state.dart';
import 'package:sem_group_new/features/auth/overallreporting/reporting_repository.dart';

import 'activity_notifier.dart';
import 'activity_provider.dart';

/// If your project already has dioProvider,
/// import it instead of creating a new one.

final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      baseUrl: "https://api.semgroup.in",
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
});

final activityRepositoryProvider =
Provider<ActivityRepository>((ref) {
  final dio = ref.watch(dioProvider);

  return ActivityRepository(dio);
});

final activityProvider =
StateNotifierProvider<ActivityNotifier, ActivityState>((ref) {
  final repository = ref.watch(activityRepositoryProvider);

  return ActivityNotifier(repository);
});
