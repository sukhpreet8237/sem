// lib/features/work_payment/work_payment_model.dart

class WorkPayment {
  final String id;
  final String personName;
  final String workType;

  final String? labourType;
  final int? wageDays;

  final String? stallName;
  final String? stallNo;
  final int? size;

  final int rate;
  final int totalAmount;
  final String remarks;
  final String personId;

  WorkPayment({
    required this.id,
    required this.personName,
    required this.workType,
    this.labourType,
    this.wageDays,
    this.stallName,
    this.stallNo,
    this.size,
    required this.rate,
    required this.totalAmount,
    required this.remarks,
    required this.personId,
  });

  factory WorkPayment.fromJson(
      Map<String, dynamic> json,
      ) {
    return WorkPayment(
      id: json["_id"] ?? "",

      personName:
      json["personName"] ?? "",

      workType:
      json["workType"] ?? "",

      labourType:
      json["labourType"],

      wageDays:
      json["wageDays"],

      stallName:
      json["stallName"],

      stallNo:
      json["stallNo"],

      size:
      json["size"],

      rate:
      json["rate"] ?? 0,

      totalAmount:
      json["totalAmount"] ?? 0,

      remarks:
      json["remarks"] ?? "",
      personId: json["person"]?["_id"] ?? "",
    );
  }
}

class WorkPaymentResponse {
  final List<WorkPayment> payments;

  WorkPaymentResponse({
    required this.payments,
  });

  factory WorkPaymentResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return WorkPaymentResponse(
      payments: (json["data"] as List)
          .map(
            (e) => WorkPayment.fromJson(e),
      )
          .toList(),
    );
  }
}