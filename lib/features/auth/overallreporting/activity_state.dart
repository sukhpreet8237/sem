import 'package:sem_group_new/features/auth/overallreporting/activity_model.dart';

class ActivityState {
  final List<ActivityModel> activities;

  final bool isLoading;

  final bool isLoadingMore;

  final bool isRefreshing;

  final String? error;

  final int page;

  final int totalPages;

  const ActivityState({
    this.activities = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.isRefreshing = false,
    this.error,
    this.page = 1,
    this.totalPages = 1,
  });

  ActivityState copyWith({
    List<ActivityModel>? activities,
    bool? isLoading,
    bool? isLoadingMore,
    bool? isRefreshing,
    String? error,
    int? page,
    int? totalPages,
  }) {
    return ActivityState(
      activities: activities ?? this.activities,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: error,
      page: page ?? this.page,
      totalPages: totalPages ?? this.totalPages,
    );
  }
}