class SupervisorSummaryModel {
  final SupervisorSummaryInfo supervisor;
  final List<SupervisorExhibition> byExhibition;
  final SupervisorSummaryTotals totals;

  SupervisorSummaryModel({
    required this.supervisor,
    required this.byExhibition,
    required this.totals,
  });

  factory SupervisorSummaryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return SupervisorSummaryModel(
      supervisor: SupervisorSummaryInfo.fromJson(
        json["supervisor"] ?? {},
      ),

      byExhibition: (json["byExhibition"] as List? ?? [])
          .map(
            (e) => SupervisorExhibition.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),

      totals: SupervisorSummaryTotals.fromJson(
        json["totals"] ?? {},
      ),
    );
  }
}


class SupervisorSummaryInfo {
  final String id;
  final String name;
  final String mobileNumber;
  final String gmail;

  SupervisorSummaryInfo({
    required this.id,
    required this.name,
    required this.mobileNumber,
    required this.gmail,
  });

  factory SupervisorSummaryInfo.fromJson(
      Map<String, dynamic> json,
      ) {
    return SupervisorSummaryInfo(
      id: json["id"]?.toString() ?? "",
      name: json["name"]?.toString() ?? "",

      // API sends mobile_number as a number,
      // so convert it safely to String.
      mobileNumber:
      json["mobile_number"]?.toString() ?? "",

      gmail: json["gmail"]?.toString() ?? "",
    );
  }
}

class SupervisorExhibition {
  final String exhibitionId;
  final String exhibitionName;

  final num expenseAmount;
  final num dealAmount;
  final num pendingAmount;

  final List<SupervisorPurpose> purposes;
  final List<SupervisorExpensePurpose> expensePurposes;

  SupervisorExhibition({
    required this.exhibitionId,
    required this.exhibitionName,
    required this.expenseAmount,
    required this.dealAmount,
    required this.pendingAmount,
    required this.purposes,
    required this.expensePurposes,
  });

  factory SupervisorExhibition.fromJson(
      Map<String, dynamic> json,
      ) {
    return SupervisorExhibition(
      exhibitionId:
      json["exhibition_id"]?.toString() ?? "",

      exhibitionName:
      json["exhibition_name"]?.toString() ?? "",

      // NEW API FIELDS
      expenseAmount:
      (json["expense_amount"] as num?) ?? 0,

      dealAmount:
      (json["deal_amount"] as num?) ?? 0,

      pendingAmount:
      (json["pending_amount"] as num?) ?? 0,

      purposes: (json["purposes"] as List? ?? [])
          .map(
            (e) => SupervisorPurpose.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),

      expensePurposes:
      (json["expense_purposes"] as List? ?? [])
          .map(
            (e) =>
            SupervisorExpensePurpose.fromJson(
              Map<String, dynamic>.from(e),
            ),
      )
          .toList(),
    );
  }
}


class SupervisorPurpose {
  final String purpose;
  final num amount;

  SupervisorPurpose({
    required this.purpose,
    required this.amount,
  });

  factory SupervisorPurpose.fromJson(
      Map<String, dynamic> json,
      ) {
    return SupervisorPurpose(
      purpose: json["purpose"]?.toString() ?? "",
      amount: json["amount"] ?? 0,
    );
  }
}

class SupervisorExpensePurpose {
  final String purpose;
  final num amount;

  SupervisorExpensePurpose({
    required this.purpose,
    required this.amount,
  });

  factory SupervisorExpensePurpose.fromJson(
      Map<String, dynamic> json,
      ) {
    return SupervisorExpensePurpose(
      purpose: json["purpose"]?.toString() ?? "",
      amount: json["amount"] ?? 0,
    );
  }
}

class SupervisorSummaryTotals {
  final num expenseAmount;
  final num dealAmount;
  final num pendingAmount;

  SupervisorSummaryTotals({
    required this.expenseAmount,
    required this.dealAmount,
    required this.pendingAmount,
  });

  factory SupervisorSummaryTotals.fromJson(
      Map<String, dynamic> json,
      ) {
    return SupervisorSummaryTotals(
      expenseAmount:
      (json["expense_amount"] as num?) ?? 0,

      dealAmount:
      (json["deal_amount"] as num?) ?? 0,

      pendingAmount:
      (json["pending_amount"] as num?) ?? 0,
    );
  }
}