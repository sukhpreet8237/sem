import 'package:sem_group_new/features/auth/overallreporting/activity_model.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_pagination.dart';

class ActivityResponse {
  final bool success;
  final List<ActivityModel> activities;
  final ActivityPagination pagination;

  const ActivityResponse({
    required this.success,
    required this.activities,
    required this.pagination,
  });

  factory ActivityResponse.fromJson(Map<String, dynamic> json) {
    return ActivityResponse(
      success: json["success"] ?? false,
      activities: (json["data"] as List? ?? [])
          .map((e) => ActivityModel.fromJson(e))
          .toList(),
      pagination: ActivityPagination.fromJson(
        json["pagination"] ?? {},
      ),
    );
  }
}