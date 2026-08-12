import 'package:sem_group_new/features/auth/model/client_exhibition_model.dart';

class ExhibitionClient {
  final String clientId;
  final String clientName;
  final String companyName;
  final String phoneNumber;
  final String address;

  final List<Stall> stalls;

  final Totals totals;

  const ExhibitionClient({
    required this.clientId,
    required this.clientName,
    required this.companyName,
    required this.phoneNumber,
    required this.address,
    required this.stalls,
    required this.totals,
  });

  factory ExhibitionClient.fromJson(Map<String, dynamic> json) {
    return ExhibitionClient(
      clientId: json["client"]["_id"] ?? "",
      clientName: json["client"]["clientName"] ?? "",
      companyName: json["client"]["companyName"] ?? "",
      phoneNumber: json["client"]["phone"] ?? "",
      address: json["client"]["address"] ?? "",

      stalls: (json["stalls"] as List? ?? [])
          .map((e) => Stall.fromJson(e))
          .toList(),

      totals: Totals.fromJson(json["totals"] ?? {}),
    );
  }
}


class Totals {
  final double totalDealAmount;
  final double totalPaid;
  final double totalRemaining;

  const Totals({
    required this.totalDealAmount,
    required this.totalPaid,
    required this.totalRemaining,
  });

  factory Totals.fromJson(Map<String, dynamic> json) {
    return Totals(
      totalDealAmount:
      (json["total_deal_amount"] ?? 0).toDouble(),

      totalPaid:
      (json["total_paid"] ?? 0).toDouble(),

      totalRemaining:
      (json["total_remaining"] ?? 0).toDouble(),
    );
  }
}