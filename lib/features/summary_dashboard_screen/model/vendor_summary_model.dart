class VendorSummaryModel {
  final VendorSummaryInfo vendor;
  final List<VendorExhibition> byExhibition;
  final VendorSummaryTotals totals;
  final String note;

  VendorSummaryModel({
    required this.vendor,
    required this.byExhibition,
    required this.totals,
    required this.note,
  });

  factory VendorSummaryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return VendorSummaryModel(
      vendor: VendorSummaryInfo.fromJson(
        json["vendor"] ?? {},
      ),

      byExhibition: (json["byExhibition"] as List? ?? [])
          .map(
            (e) => VendorExhibition.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),

      totals: VendorSummaryTotals.fromJson(
        json["totals"] ?? {},
      ),

      note: json["note"]?.toString() ?? "",
    );
  }
}

class VendorSummaryInfo {
  final String id;
  final String name;
  final String category;
  final String phone;
  final String email;

  VendorSummaryInfo({
    required this.id,
    required this.name,
    required this.category,
    required this.phone,
    required this.email,
  });

  factory VendorSummaryInfo.fromJson(
      Map<String, dynamic> json,
      ) {
    return VendorSummaryInfo(
      id: json["id"]?.toString() ?? "",
      name: json["name"]?.toString() ?? "",
      category: json["category"]?.toString() ?? "",
      phone: json["phone"]?.toString() ?? "",
      email: json["email"]?.toString() ?? "",
    );
  }
}

class VendorExhibition {
  final String exhibitionId;
  final String exhibitionName;

  final num totalAmount;
  final num paidAmount;
  final num pendingAmount;

  final List<VendorPurpose> purposes;

  VendorExhibition({
    required this.exhibitionId,
    required this.exhibitionName,
    required this.totalAmount,
    required this.paidAmount,
    required this.pendingAmount,
    required this.purposes,
  });

  factory VendorExhibition.fromJson(
      Map<String, dynamic> json,
      ) {
    return VendorExhibition(
      exhibitionId:
      json["exhibition_id"]?.toString() ?? "",

      exhibitionName:
      json["exhibition_name"]?.toString() ?? "",

      totalAmount:
      json["total_amount"] ?? 0,

      paidAmount:
      json["paid_amount"] ?? 0,

      pendingAmount:
      json["pending_amount"] ?? 0,

      purposes: (json["purposes"] as List? ?? [])
          .map(
            (e) => VendorPurpose.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),
    );
  }
}

class VendorPurpose {
  final String purpose;
  final num amount;

  VendorPurpose({
    required this.purpose,
    required this.amount,
  });

  factory VendorPurpose.fromJson(
      Map<String, dynamic> json,
      ) {
    return VendorPurpose(
      purpose:
      json["purpose"]?.toString() ?? "",

      amount:
      json["amount"] ?? 0,
    );
  }
}

class VendorSummaryTotals {
  final num totalAmount;
  final num paidAmount;
  final num pendingAmount;

  VendorSummaryTotals({
    required this.totalAmount,
    required this.paidAmount,
    required this.pendingAmount,
  });

  factory VendorSummaryTotals.fromJson(
      Map<String, dynamic> json,
      ) {
    return VendorSummaryTotals(
      totalAmount:
      json["total_amount"] ?? 0,

      paidAmount:
      json["paid_amount"] ?? 0,

      pendingAmount:
      json["pending_amount"] ?? 0,
    );
  }
}