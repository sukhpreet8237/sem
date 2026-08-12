import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/overallreporting/reporting_repository.dart';

import 'activity_state.dart';

class ActivityNotifier extends StateNotifier<ActivityState> {
  final ActivityRepository repository;

  ActivityNotifier(this.repository) : super(const ActivityState());

  /// Load first page
  Future<void> loadActivities({
    required String token,
  }) async {
    try {
      // Show loader
      state = state.copyWith(
        isLoading: true,
        error: null,
      );

      final response = await repository.getActivities(
        token: token,
        page: 1,
      );

      state = state.copyWith(
        isLoading: false,
        activities: response.activities,
        page: response.pagination.page,
        totalPages: response.pagination.totalPages,
      );
    } on ActivityException catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Pull to refresh
  Future<void> refreshActivities({
    required String token,
  }) async {
    try {
      state = state.copyWith(
        isRefreshing: true,
        error: null,
      );

      final response = await repository.getActivities(
        token: token,
        page: 1,
      );

      state = state.copyWith(
        isRefreshing: false,
        activities: response.activities,
        page: response.pagination.page,
        totalPages: response.pagination.totalPages,
      );
    } on ActivityException catch (e) {
      state = state.copyWith(
        isRefreshing: false,
        error: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        isRefreshing: false,
        error: e.toString(),
      );
    }
  }

  /// Infinite Scroll
  Future<void> loadMore({
    required String token,
  }) async {
    // Prevent multiple API calls
    if (state.isLoadingMore) return;

    // Already reached last page
    if (state.page >= state.totalPages) return;

    try {
      state = state.copyWith(
        isLoadingMore: true,
      );

      final nextPage = state.page + 1;

      final response = await repository.getActivities(
        token: token,
        page: nextPage,
      );

      state = state.copyWith(
        isLoadingMore: false,
        page: response.pagination.page,
        totalPages: response.pagination.totalPages,
        activities: [
          ...state.activities,
          ...response.activities,
        ],
      );
    } on ActivityException catch (e) {
      state = state.copyWith(
        isLoadingMore: false,
        error: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingMore: false,
        error: e.toString(),
      );
    }
  }

  /// Clear Error
  void clearError() {
    state = state.copyWith(
      error: null,
    );
  }
}