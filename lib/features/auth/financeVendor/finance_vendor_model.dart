class FinanceVendor {
  final String id;

  final String vendorId;
  final String vendorName;
  final String category;
  final String phoneNo;

  final double taxableAmount;
  final double gstBalance;
  final double paidAmount;
  final double remainingBalance;

  final int totalTaxableEntries;
  final int totalPayments;

  FinanceVendor({
    required this.id,
    required this.vendorId,
    required this.vendorName,
    required this.category,
    required this.phoneNo,
    required this.taxableAmount,
    required this.gstBalance,
    required this.paidAmount,
    required this.remainingBalance,
    required this.totalTaxableEntries,
    required this.totalPayments,
  });

  factory FinanceVendor.fromJson(
      Map<String, dynamic> json) {
    final vendor = json["vendor"] ?? {};

    return FinanceVendor(
      id: json["_id"] ?? "",

      vendorId: vendor["_id"] ?? "",
      vendorName:
      vendor["vendorName"] ?? "",

      category:
      vendor["category"] ?? "",

      phoneNo:
      vendor["phoneNo"] ?? "",

      taxableAmount:
      (json["taxableAmount"] ?? 0)
          .toDouble(),

      gstBalance:
      (json["gstBalance"] ?? 0)
          .toDouble(),

      paidAmount:
      (json["paidAmount"] ?? 0)
          .toDouble(),

      remainingBalance:
      (json["remainingBalance"] ?? 0)
          .toDouble(),

      totalTaxableEntries:
      json["totalTaxableEntries"] ??
          0,

      totalPayments:
      json["totalPayments"] ?? 0,
    );
  }
}