import 'package:sem_group_new/features/auth/overallreporting/activity_user_model.dart';

class ActivityModel {
  final String id;
  final ActivityUser user;
  final String userName;
  final String action;
  final String module;
  final String recordId;
  final String description;

  final Map<String, dynamic>? oldData;
  final Map<String, dynamic>? newData;

  final String ipAddress;
  final String userAgent;
  final DateTime createdAt;

  const ActivityModel({
    required this.id,
    required this.user,
    required this.userName,
    required this.action,
    required this.module,
    required this.recordId,
    required this.description,
    required this.oldData,
    required this.newData,
    required this.ipAddress,
    required this.userAgent,
    required this.createdAt,
  });

  factory ActivityModel.fromJson(Map<String, dynamic> json) {
    return ActivityModel(
      id: json["_id"] ?? "",
      user: ActivityUser.fromJson(json["user"] ?? {}),
      userName: json["userName"] ?? "",
      action: json["action"] ?? "",
      module: json["module"] ?? "",
      recordId: json["recordId"] ?? "",
      description: json["description"] ?? "",
      oldData: json["oldData"] != null
          ? Map<String, dynamic>.from(json["oldData"])
          : null,
      newData: json["newData"] != null
          ? Map<String, dynamic>.from(json["newData"])
          : null,
      ipAddress: json["ipAddress"] ?? "",
      userAgent: json["userAgent"] ?? "",
      createdAt: DateTime.parse(json["createdAt"]).toLocal(),
    );
  }
}