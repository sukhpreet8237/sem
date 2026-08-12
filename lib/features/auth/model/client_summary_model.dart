class ClientSummary {
  final ClientSummaryInfo client;
  final GrandTotals grandTotals;

  const ClientSummary({
    required this.client,
    required this.grandTotals,
  });

  factory ClientSummary.fromJson(Map<String, dynamic> json) {
    final data = json["data"];

    return ClientSummary(
      client: ClientSummaryInfo.fromJson(data["client"]),
      grandTotals: GrandTotals.fromJson(data["grand_totals"]),
    );
  }
}

class ClientSummaryInfo {
  final String id;
  final String name;
  final String company;
  final String phone;
  final String address;

  const ClientSummaryInfo({
    required this.id,
    required this.name,
    required this.company,
    required this.phone,
    required this.address,
  });

  factory ClientSummaryInfo.fromJson(Map<String, dynamic> json) {
    return ClientSummaryInfo(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      company: json["company"] ?? "",
      phone: json["phone"] ?? "",
      address: json["address"] ?? "",
    );
  }
}

class GrandTotals {
  final int totalExhibitions;
  final int totalStalls;

  final double totalDealAmount;
  final double totalPaid;
  final double totalRemaining;

  const GrandTotals({
    required this.totalExhibitions,
    required this.totalStalls,
    required this.totalDealAmount,
    required this.totalPaid,
    required this.totalRemaining,
  });

  factory GrandTotals.fromJson(Map<String, dynamic> json) {
    return GrandTotals(
      totalExhibitions: json["total_exhibitions"] ?? 0,
      totalStalls: json["total_stalls"] ?? 0,
      totalDealAmount: (json["total_deal_amount"] ?? 0).toDouble(),
      totalPaid: (json["total_paid"] ?? 0).toDouble(),
      totalRemaining: (json["total_remaining"] ?? 0).toDouble(),
    );
  }
}