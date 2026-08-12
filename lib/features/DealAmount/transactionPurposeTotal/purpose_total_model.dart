// ─── lib/features/DealAmount/purpose_totals_model.dart ───

int _toInt(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is String) return int.tryParse(v) ?? 0;
  return 0;
}

class PurposeTotalItem {
  final String purpose;
  final int totalAmount;
  final int count;

  const PurposeTotalItem({
    required this.purpose,
    required this.totalAmount,
    required this.count,
  });

  factory PurposeTotalItem.fromJson(Map<String, dynamic> json) =>
      PurposeTotalItem(
        purpose: json['purpose'] ?? '',
        totalAmount: _toInt(json['total_amount']),
        count: _toInt(json['count']),
      );
}

class PurposeTotalsResponse {
  final String exhibitionId;
  final String labourId;
  final List<PurposeTotalItem> purposeTotals;
  final int grandTotal;

  const PurposeTotalsResponse({
    required this.exhibitionId,
    required this.labourId,
    required this.purposeTotals,
    required this.grandTotal,
  });

  factory PurposeTotalsResponse.fromJson(Map<String, dynamic> json) =>
      PurposeTotalsResponse(
        exhibitionId: json['exhibition'] ?? '',
        labourId: json['labour'] ?? '',
        purposeTotals: (json['purpose_totals'] as List<dynamic>? ?? [])
            .map((e) =>
            PurposeTotalItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        grandTotal: _toInt(json['grand_total']),
      );
}