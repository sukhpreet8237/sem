class IncomingChallanSummaryModel {
  final bool success;
  final IncomingChallanFilter filter;
  final IncomingChallanTotals summary;
  final List<IncomingMonthlyChallan> challans;

  const IncomingChallanSummaryModel({
    required this.success,
    required this.filter,
    required this.summary,
    required this.challans,
  });

  factory IncomingChallanSummaryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return IncomingChallanSummaryModel(
      success: json['success'] ?? false,

      filter: IncomingChallanFilter.fromJson(
        json['filter'] ?? {},
      ),

      summary: IncomingChallanTotals.fromJson(
        json['summary'] ?? {},
      ),

      challans: (json['challans'] as List? ?? [])
          .map(
            (e) => IncomingMonthlyChallan.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),
    );
  }
}


// ============================================================
// FILTER
// ============================================================

class IncomingChallanFilter {
  final int year;
  final int month;
  final String monthName;

  const IncomingChallanFilter({
    required this.year,
    required this.month,
    required this.monthName,
  });

  factory IncomingChallanFilter.fromJson(
      Map<String, dynamic> json,
      ) {
    return IncomingChallanFilter(
      year: (json['year'] as num?)?.toInt() ?? 0,

      month: (json['month'] as num?)?.toInt() ?? 0,

      monthName:
      json['month_name']?.toString() ?? '',
    );
  }
}


// ============================================================
// MONTHLY TOTALS
// ============================================================

class IncomingChallanTotals {
  final num totalChallans;
  final num totalItems;
  final num totalQuantity;
  final num totalReceived;
  final num totalLost;
  final num totalDead;

  const IncomingChallanTotals({
    required this.totalChallans,
    required this.totalItems,
    required this.totalQuantity,
    required this.totalReceived,
    required this.totalLost,
    required this.totalDead,
  });

  factory IncomingChallanTotals.fromJson(
      Map<String, dynamic> json,
      ) {
    return IncomingChallanTotals(
      totalChallans:
      json['total_challans'] ?? 0,

      totalItems:
      json['total_items'] ?? 0,

      totalQuantity:
      json['total_quantity'] ?? 0,

      totalReceived:
      json['total_received'] ?? 0,

      totalLost:
      json['total_lost'] ?? 0,

      totalDead:
      json['total_dead'] ?? 0,
    );
  }
}


// ============================================================
// INDIVIDUAL CHALLAN
// ============================================================

class IncomingMonthlyChallan {
  final String documentNumber;
  final String date;

  final String exhibitionId;
  final String exhibitionName;

  final String fromWarehouseName;

  final String vehicleNo;
  final String transporterName;

  final num itemCount;
  final num totalQuantity;
  final num totalReceived;
  final num totalLost;
  final num totalDead;

  const IncomingMonthlyChallan({
    required this.documentNumber,
    required this.date,
    required this.exhibitionId,
    required this.exhibitionName,
    required this.fromWarehouseName,
    required this.vehicleNo,
    required this.transporterName,
    required this.itemCount,
    required this.totalQuantity,
    required this.totalReceived,
    required this.totalLost,
    required this.totalDead,
  });

  factory IncomingMonthlyChallan.fromJson(
      Map<String, dynamic> json,
      ) {
    return IncomingMonthlyChallan(
      documentNumber:
      json['document_number']?.toString() ?? '',

      date:
      json['date']?.toString() ?? '',

      exhibitionId:
      json['exhibition_id']?.toString() ?? '',

      exhibitionName:
      json['exhibition_name']?.toString() ?? '',

      fromWarehouseName:
      json['from_warehouse_name']?.toString() ?? '',

      vehicleNo:
      json['vehicle_no']?.toString() ?? '',

      transporterName:
      json['transporter_name']?.toString() ?? '',

      itemCount:
      json['item_count'] ?? 0,

      totalQuantity:
      json['total_quantity'] ?? 0,

      totalReceived:
      json['total_received'] ?? 0,

      totalLost:
      json['total_lost'] ?? 0,

      totalDead:
      json['total_dead'] ?? 0,
    );
  }
}