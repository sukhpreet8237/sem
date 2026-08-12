class LabourStall {
  final String id;

  final String stallNo;
  final String stallName;
  final String stallSize;

  final String stallType;

  final String? personId;
  final String personName;

  final double wageDays;
  final double pms;
  final double rate;

  final String remarks;

  final double agreementAmount;
  final double paidAmount;
  final double remainingAmount;

  LabourStall({
    required this.id,
    required this.stallNo,
    required this.stallName,
    required this.stallSize,
    required this.stallType,
    this.personId,
    required this.personName,
    required this.wageDays,
    required this.pms,
    required this.rate,
    required this.remarks,
    required this.agreementAmount,
    required this.paidAmount,
    required this.remainingAmount,
  });

  factory LabourStall.fromJson(Map<String, dynamic> json) {
    return LabourStall(
      id: json['_id']?.toString() ?? '',

      stallNo: json['stall_no']?.toString() ?? '',
      stallName: json['stall_name']?.toString() ?? '',
      stallSize: json['stall_size']?.toString() ?? '',

      stallType: json['stallType']?.toString() ?? '',

      personId: json['person']?.toString(),
      personName: json['person_name']?.toString() ?? '',

      wageDays: _toDouble(json['wageDays']),
      pms: _toDouble(json['pms']),
      rate: _toDouble(json['rate']),

      remarks: json['remarks']?.toString() ?? '',

      agreementAmount:
      _toDouble(json['agreement_amount']),

      paidAmount:
      _toDouble(json['paid_amount']),

      remainingAmount:
      _toDouble(json['remaining_amount']),
    );
  }

  static double _toDouble(dynamic value) {
    if (value == null) return 0;

    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(
      value.toString(),
    ) ??
        0;
  }
}