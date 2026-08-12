
class OutgoingChallanSummaryModel {
  final bool success;
  final OutgoingChallanFilter filter;
  final OutgoingChallanTotals summary;
  final List<OutgoingMonthlyChallan> challans;

  const OutgoingChallanSummaryModel({
    required this.success,
    required this.filter,
    required this.summary,
    required this.challans,
  });

  factory OutgoingChallanSummaryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return OutgoingChallanSummaryModel(
      success: json['success'] ?? false,

      filter: OutgoingChallanFilter.fromJson(
        Map<String, dynamic>.from(
          json['filter'] ?? {},
        ),
      ),

      summary: OutgoingChallanTotals.fromJson(
        Map<String, dynamic>.from(
          json['summary'] ?? {},
        ),
      ),

      challans: (json['challans'] as List? ?? [])
          .map(
            (e) => OutgoingMonthlyChallan.fromJson(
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

class OutgoingChallanFilter {
  final int year;
  final int month;
  final String monthName;

  const OutgoingChallanFilter({
    required this.year,
    required this.month,
    required this.monthName,
  });

  factory OutgoingChallanFilter.fromJson(
      Map<String, dynamic> json,
      ) {
    return OutgoingChallanFilter(
      year: (json['year'] as num?)?.toInt() ?? 0,

      month: (json['month'] as num?)?.toInt() ?? 0,

      monthName:
      json['month_name']?.toString() ?? '',
    );
  }
}


// ============================================================
// TOTALS
// ============================================================

class OutgoingChallanTotals {
  final num totalChallans;
  final num totalItems;
  final num totalQuantity;
  final num totalReceived;

  const OutgoingChallanTotals({
    required this.totalChallans,
    required this.totalItems,
    required this.totalQuantity,
    required this.totalReceived,
  });

  factory OutgoingChallanTotals.fromJson(
      Map<String, dynamic> json,
      ) {
    return OutgoingChallanTotals(
      totalChallans:
      json['total_challans'] ?? 0,

      totalItems:
      json['total_items'] ?? 0,

      totalQuantity:
      json['total_quantity'] ?? 0,

      totalReceived:
      json['total_received'] ?? 0,
    );
  }
}


// ============================================================
// INDIVIDUAL OUTGOING CHALLAN
// ============================================================

class OutgoingMonthlyChallan {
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

  const OutgoingMonthlyChallan({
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
  });

  factory OutgoingMonthlyChallan.fromJson(
      Map<String, dynamic> json,
      ) {
    return OutgoingMonthlyChallan(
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
    );
  }
}