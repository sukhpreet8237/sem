class ClientSummaryModel {
  final ClientSummaryInfo client;
  final List<ClientExhibitionSummary> exhibitions;
  final ClientProfitTotals totals;
  final String note;

  ClientSummaryModel({
    required this.client,
    required this.exhibitions,
    required this.totals,
    required this.note,
  });

  factory ClientSummaryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ClientSummaryModel(
      client: ClientSummaryInfo.fromJson(
        json['client'] ?? {},
      ),

      exhibitions:
      (json['exhibitions'] as List? ?? [])
          .map(
            (e) => ClientExhibitionSummary.fromJson(
          e as Map<String, dynamic>,
        ),
      )
          .toList(),

      totals: ClientProfitTotals.fromJson(
        json['totals'] ?? {},
      ),

      note: json['note'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'client': client.toJson(),
      'exhibitions':
      exhibitions.map((e) => e.toJson()).toList(),
      'totals': totals.toJson(),
      'note': note,
    };
  }
}

// ============================================================
// CLIENT INFORMATION
// ============================================================

class ClientSummaryInfo {
  final String id;
  final String name;
  final String company;
  final String phone;

  ClientSummaryInfo({
    required this.id,
    required this.name,
    required this.company,
    required this.phone,
  });

  factory ClientSummaryInfo.fromJson(
      Map<String, dynamic> json,
      ) {
    return ClientSummaryInfo(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      company: json['company'] ?? '',
      phone: json['phone']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'company': company,
      'phone': phone,
    };
  }
}

// ============================================================
// CLIENT EXHIBITION SUMMARY
// ============================================================

class ClientExhibitionSummary {
  final String exhibitionId;
  final String exhibitionName;

  final num revenueBilled;
  final num revenueCollected;

  final num exhibitionExpenseAgreed;
  final num exhibitionExpenseRecorded;

  final num profitActual;
  final num profitActualPercent;

  final num profitProjected;
  final num profitProjectedPercent;

  ClientExhibitionSummary({
    required this.exhibitionId,
    required this.exhibitionName,
    required this.revenueBilled,
    required this.revenueCollected,
    required this.exhibitionExpenseAgreed,
    required this.exhibitionExpenseRecorded,
    required this.profitActual,
    required this.profitActualPercent,
    required this.profitProjected,
    required this.profitProjectedPercent,
  });

  factory ClientExhibitionSummary.fromJson(
      Map<String, dynamic> json,
      ) {
    return ClientExhibitionSummary(
      exhibitionId:
      json['exhibition_id']?.toString() ?? '',

      exhibitionName:
      json['exhibition_name']?.toString() ?? '',

      revenueBilled:
      json['revenue_billed'] ?? 0,

      revenueCollected:
      json['revenue_collected'] ?? 0,

      exhibitionExpenseAgreed:
      json['exhibition_expense_agreed'] ?? 0,

      exhibitionExpenseRecorded:
      json['exhibition_expense_recorded'] ?? 0,

      profitActual:
      json['profit_actual'] ?? 0,

      profitActualPercent:
      json['profit_actual_percent'] ?? 0,

      profitProjected:
      json['profit_projected'] ?? 0,

      profitProjectedPercent:
      json['profit_projected_percent'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exhibition_id': exhibitionId,
      'exhibition_name': exhibitionName,
      'revenue_billed': revenueBilled,
      'revenue_collected': revenueCollected,
      'exhibition_expense_agreed':
      exhibitionExpenseAgreed,
      'exhibition_expense_recorded':
      exhibitionExpenseRecorded,
      'profit_actual': profitActual,
      'profit_actual_percent':
      profitActualPercent,
      'profit_projected': profitProjected,
      'profit_projected_percent':
      profitProjectedPercent,
    };
  }
}

// ============================================================
// CLIENT TOTAL PROFIT SUMMARY
// ============================================================

class ClientProfitTotals {
  final num revenueBilled;
  final num revenueCollected;

  final num exhibitionExpenseAgreed;
  final num exhibitionExpenseRecorded;

  final num profitActual;
  final num profitProjected;

  final num profitActualPercent;
  final num profitProjectedPercent;

  ClientProfitTotals({
    required this.revenueBilled,
    required this.revenueCollected,
    required this.exhibitionExpenseAgreed,
    required this.exhibitionExpenseRecorded,
    required this.profitActual,
    required this.profitProjected,
    required this.profitActualPercent,
    required this.profitProjectedPercent,
  });

  factory ClientProfitTotals.fromJson(
      Map<String, dynamic> json,
      ) {
    return ClientProfitTotals(
      revenueBilled:
      json['revenue_billed'] ?? 0,

      revenueCollected:
      json['revenue_collected'] ?? 0,

      exhibitionExpenseAgreed:
      json['exhibition_expense_agreed'] ?? 0,

      exhibitionExpenseRecorded:
      json['exhibition_expense_recorded'] ?? 0,

      profitActual:
      json['profit_actual'] ?? 0,

      profitProjected:
      json['profit_projected'] ?? 0,

      profitActualPercent:
      json['profit_actual_percent'] ?? 0,

      profitProjectedPercent:
      json['profit_projected_percent'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'revenue_billed': revenueBilled,
      'revenue_collected': revenueCollected,
      'exhibition_expense_agreed':
      exhibitionExpenseAgreed,
      'exhibition_expense_recorded':
      exhibitionExpenseRecorded,
      'profit_actual': profitActual,
      'profit_projected': profitProjected,
      'profit_actual_percent':
      profitActualPercent,
      'profit_projected_percent':
      profitProjectedPercent,
    };
  }
}