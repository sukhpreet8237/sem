class LabourSummaryModel {
  final LabourSummaryInfo labour;
  final List<LabourExhibitionSummary> byExhibition;
  final LabourSummaryTotals totals;

  const LabourSummaryModel({
    required this.labour,
    required this.byExhibition,
    required this.totals,
  });

  factory LabourSummaryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return LabourSummaryModel(
      labour: LabourSummaryInfo.fromJson(
        Map<String, dynamic>.from(
          json["labour"] ?? {},
        ),
      ),

      byExhibition:
      (json["byExhibition"] as List? ?? [])
          .map(
            (e) => LabourExhibitionSummary.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),

      totals: LabourSummaryTotals.fromJson(
        Map<String, dynamic>.from(
          json["totals"] ?? {},
        ),
      ),
    );
  }
}

// ============================================================
// LABOUR INFO
// ============================================================

class LabourSummaryInfo {
  final String id;
  final String name;
  final String phoneNumber;
  final String address;
  final String labourType;

  const LabourSummaryInfo({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.address,
    required this.labourType,
  });

  factory LabourSummaryInfo.fromJson(
      Map<String, dynamic> json,
      ) {
    return LabourSummaryInfo(
      id: json["id"]?.toString() ?? "",
      name: json["name"]?.toString() ?? "",

      // API sends phone_number as number.
      phoneNumber:
      json["phone_number"]?.toString() ?? "",

      address:
      json["address"]?.toString() ?? "",

      labourType:
      json["labour_type"]?.toString() ?? "",
    );
  }
}

// ============================================================
// EXHIBITION SUMMARY
// ============================================================

class LabourExhibitionSummary {
  final String exhibitionId;
  final String exhibitionName;

  final num expenseAmount;
  final num dealAmount;
  final num pendingAmount;

  final List<LabourPurpose> expensePurposes;
  final List<LabourPurpose> purposes;

  final List<LabourSummaryStall> stalls;

  final num totalAgreementAmount;
  final num totalPaid;
  final num totalRemaining;

  const LabourExhibitionSummary({
    required this.exhibitionId,
    required this.exhibitionName,
    required this.expenseAmount,
    required this.dealAmount,
    required this.pendingAmount,
    required this.expensePurposes,
    required this.purposes,
    required this.stalls,
    required this.totalAgreementAmount,
    required this.totalPaid,
    required this.totalRemaining,
  });

  factory LabourExhibitionSummary.fromJson(
      Map<String, dynamic> json,
      ) {
    return LabourExhibitionSummary(
      exhibitionId:
      json["exhibition_id"]?.toString() ?? "",

      exhibitionName:
      json["exhibition_name"]?.toString() ?? "",

      expenseAmount:
      (json["expense_amount"] as num?) ?? 0,

      dealAmount:
      (json["deal_amount"] as num?) ?? 0,

      pendingAmount:
      (json["pending_amount"] as num?) ?? 0,

      expensePurposes:
      (json["expense_purposes"] as List? ?? [])
          .map(
            (e) => LabourPurpose.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),

      purposes:
      (json["purposes"] as List? ?? [])
          .map(
            (e) => LabourPurpose.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),

      stalls:
      (json["stalls"] as List? ?? [])
          .map(
            (e) => LabourSummaryStall.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),

      totalAgreementAmount:
      (json["total_agreement_amount"] as num?) ??
          0,

      totalPaid:
      (json["total_paid"] as num?) ?? 0,

      totalRemaining:
      (json["total_remaining"] as num?) ?? 0,
    );
  }
}

// ============================================================
// PURPOSE
// ============================================================

class LabourPurpose {
  final String purpose;
  final num amount;

  const LabourPurpose({
    required this.purpose,
    required this.amount,
  });

  factory LabourPurpose.fromJson(
      Map<String, dynamic> json,
      ) {
    return LabourPurpose(
      purpose:
      json["purpose"]?.toString() ?? "",

      amount:
      (json["amount"] as num?) ?? 0,
    );
  }
}

// ============================================================
// STALL
// ============================================================

class LabourSummaryStall {
  final String id;

  final String stallNo;
  final String stallName;
  final String stallSize;
  final String stallType;

  final String? person;
  final String personName;

  final num wageDays;
  final num pms;
  final num rate;

  final String remarks;

  final num agreementAmount;
  final num paidAmount;
  final num remainingAmount;

  final List<String> historyDates;

  const LabourSummaryStall({
    required this.id,
    required this.stallNo,
    required this.stallName,
    required this.stallSize,
    required this.stallType,
    required this.person,
    required this.personName,
    required this.wageDays,
    required this.pms,
    required this.rate,
    required this.remarks,
    required this.agreementAmount,
    required this.paidAmount,
    required this.remainingAmount,
    required this.historyDates,
  });

  factory LabourSummaryStall.fromJson(
      Map<String, dynamic> json,
      ) {
    return LabourSummaryStall(
      id:
      json["_id"]?.toString() ?? "",

      stallNo:
      json["stall_no"]?.toString() ?? "",

      stallName:
      json["stall_name"]?.toString() ?? "",

      stallSize:
      json["stall_size"]?.toString() ?? "",

      stallType:
      json["stallType"]?.toString() ?? "",

      person: json["person"]?.toString(),

      personName:
      json["person_name"]?.toString() ?? "",

      wageDays:
      (json["wageDays"] as num?) ?? 0,

      pms:
      (json["pms"] as num?) ?? 0,

      rate:
      (json["rate"] as num?) ?? 0,

      remarks:
      json["remarks"]?.toString() ?? "",

      agreementAmount:
      (json["agreement_amount"] as num?) ?? 0,

      paidAmount:
      (json["paid_amount"] as num?) ?? 0,

      remainingAmount:
      (json["remaining_amount"] as num?) ?? 0,

      historyDates:
      (json["history_dates"] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }
}

// ============================================================
// GRAND TOTALS
// ============================================================

class LabourSummaryTotals {
  final num expenseAmount;
  final num dealAmount;
  final num pendingAmount;

  final num totalAgreementAmount;
  final num totalPaid;
  final num totalRemaining;

  const LabourSummaryTotals({
    required this.expenseAmount,
    required this.dealAmount,
    required this.pendingAmount,
    required this.totalAgreementAmount,
    required this.totalPaid,
    required this.totalRemaining,
  });

  factory LabourSummaryTotals.fromJson(
      Map<String, dynamic> json,
      ) {
    return LabourSummaryTotals(
      expenseAmount:
      (json["expense_amount"] as num?) ?? 0,

      dealAmount:
      (json["deal_amount"] as num?) ?? 0,

      pendingAmount:
      (json["pending_amount"] as num?) ?? 0,

      totalAgreementAmount:
      (json["total_agreement_amount"] as num?) ??
          0,

      totalPaid:
      (json["total_paid"] as num?) ?? 0,

      totalRemaining:
      (json["total_remaining"] as num?) ?? 0,
    );
  }
}