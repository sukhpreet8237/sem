class ActivityUser {
  final String id;
  final String fullName;
  final String gmail;
  final String role;

  const ActivityUser({
    required this.id,
    required this.fullName,
    required this.gmail,
    required this.role,
  });

  factory ActivityUser.fromJson(Map<String, dynamic> json) {
    return ActivityUser(
      id: json["_id"] ?? "",
      fullName: json["full_name"] ?? "",
      gmail: json["gmail"] ?? "",
      role: json["role"] ?? "",
    );
  }
}