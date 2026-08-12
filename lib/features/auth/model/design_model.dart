class Design {
  final String id;
  final int optionNo;
  final String remarks;
  final bool isFinal;
  final DateTime createdAt;

  Design({
    required this.id,
    required this.optionNo,
    required this.remarks,
    required this.isFinal,
    required this.createdAt,
  });

  factory Design.fromJson(Map<String, dynamic> json) {
    return Design(
      id: json['_id'],
      optionNo: json['option_no'],
      remarks: json['remarks'],
      isFinal: json['isfinal'],
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
    );
  }
}

