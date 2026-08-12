class ActivityPagination {
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  const ActivityPagination({
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  factory ActivityPagination.fromJson(Map<String, dynamic> json) {
    return ActivityPagination(
      total: json["total"] ?? 0,
      page: json["page"] ?? 1,
      limit: json["limit"] ?? 20,
      totalPages: json["totalPages"] ?? 1,
    );
  }
}