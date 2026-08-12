class TaxableHistory {
  final String id;

  final double taxableAmount;

  final double rate;

  final double gst;

  final DateTime date;

  TaxableHistory({
    required this.id,
    required this.taxableAmount,
    required this.rate,
    required this.gst,
    required this.date,
  });

  factory TaxableHistory.fromJson(
      Map<String, dynamic> json) {
    return TaxableHistory(
      id: json["_id"] ?? "",
      taxableAmount:
      (json["taxableAmount"] ?? 0)
          .toDouble(),
      rate:
      (json["rate"] ?? 0).toDouble(),
      gst:
      (json["gst"] ?? 0).toDouble(),
      date: DateTime.parse(
        json["date"],
      ).toLocal(),
    );
  }
}

class PaymentHistory {
  final String id;

  final double paidAmount;

  final DateTime paidDate;

  PaymentHistory({
    required this.id,
    required this.paidAmount,
    required this.paidDate,
  });

  factory PaymentHistory.fromJson(
      Map<String, dynamic> json) {
    return PaymentHistory(
      id: json["_id"] ?? "",
      paidAmount:
      (json["paidAmount"] ?? 0)
          .toDouble(),
      paidDate: DateTime.parse(
        json["paidDate"],
      ).toLocal(),
    );
  }
}